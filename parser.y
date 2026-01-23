%{
#include <stdio.h>
#include <stdlib.h>

extern int yylex();
extern int yyparse();
extern FILE *yyin;
extern char *yytext;
extern int line_num;

void yyerror(const char *s);
int error_count = 0;
%}

%token KEYWORD_OUTPUT KEYWORD_INPUT
%token KEYWORD_INT KEYWORD_FLOAT KEYWORD_CHAR KEYWORD_STRING
%token KEYWORD_IF KEYWORD_ELSE
%token KEYWORD_WHILE KEYWORD_DO
%token KEYWORD_RETURN KEYWORD_BREAK
%token KEYWORD_PUBLIC KEYWORD_PRIVATE KEYWORD_PROTECTED
%token KEYWORD_LONG KEYWORD_LONG_LONG

%token OP_EQUAL OP_NOT_EQUAL OP_LESS_EQ OP_GREATER_EQ
%token OP_AND OP_OR OP_INC OP_DEC
%token OP_PLUS OP_MINUS OP_MULT OP_DIV OP_ASSIGN
%token OP_LESS OP_GREATER

%token PUNC_SEMICOLON PUNC_COMMA
%token PUNC_LBRACE PUNC_RBRACE
%token PUNC_LPAREN PUNC_RPAREN
%token PUNC_LBRACKET PUNC_RBRACKET

%token NUMBER_EXP NUMBER_FLOAT NUMBER_INT
%token IDENTIFIER
%token STRING_LITERAL CHAR_LITERAL

%left OP_OR
%left OP_AND
%left OP_EQUAL OP_NOT_EQUAL
%left OP_LESS OP_GREATER OP_LESS_EQ OP_GREATER_EQ
%left OP_PLUS OP_MINUS
%left OP_MULT OP_DIV
%right OP_ASSIGN

%nonassoc LOWER_THAN_ELSE
%nonassoc KEYWORD_ELSE

%%

program:
    stmt_list { 
        if (error_count == 0) {
            printf("\n=================================\n");
            printf("Syntax analysis successful\n");
            printf("=================================\n");
        }
    }
    | { 
        if (error_count == 0) {
            printf("\n=================================\n");
            printf("Syntax analysis successful\n");
            printf("=================================\n");
        }
    }
    ;

stmt_list:
    stmt_list stmt
    | stmt
    ;

stmt:
    declaration_stmt
    | assignment_stmt
    | conditional_stmt
    | loop_stmt
    | io_stmt
    | return_stmt
    | break_stmt
    | compound_stmt
    | error PUNC_SEMICOLON { 
        yyerrok; 
    }
    ;

declaration_stmt:
    data_type IDENTIFIER PUNC_SEMICOLON
    | data_type IDENTIFIER OP_ASSIGN expression PUNC_SEMICOLON
    | access_modifier data_type IDENTIFIER PUNC_SEMICOLON
    | access_modifier data_type IDENTIFIER OP_ASSIGN expression PUNC_SEMICOLON
    | data_type IDENTIFIER PUNC_LBRACKET NUMBER_INT PUNC_RBRACKET PUNC_SEMICOLON
    | data_type error PUNC_SEMICOLON {
        fprintf(stderr, "Line %d: ERROR -> Invalid declaration statement, expected IDENTIFIER after data type\n", line_num);
        error_count++;
        yyerrok;
    }
    ;

data_type:
    KEYWORD_INT
    | KEYWORD_FLOAT
    | KEYWORD_CHAR
    | KEYWORD_STRING
    | KEYWORD_LONG
    | KEYWORD_LONG_LONG
    ;

access_modifier:
    KEYWORD_PUBLIC
    | KEYWORD_PRIVATE
    | KEYWORD_PROTECTED
    ;

assignment_stmt:
    IDENTIFIER OP_ASSIGN expression PUNC_SEMICOLON
    | IDENTIFIER PUNC_LBRACKET expression PUNC_RBRACKET OP_ASSIGN expression PUNC_SEMICOLON
    | IDENTIFIER OP_INC PUNC_SEMICOLON
    | IDENTIFIER OP_DEC PUNC_SEMICOLON
    | IDENTIFIER OP_ASSIGN error PUNC_SEMICOLON {
        fprintf(stderr, "Line %d: ERROR -> Invalid expression in assignment\n", line_num);
        error_count++;
        yyerrok;
    }
    ;

conditional_stmt:
    KEYWORD_IF PUNC_LPAREN expression PUNC_RPAREN stmt %prec LOWER_THAN_ELSE
    | KEYWORD_IF PUNC_LPAREN expression PUNC_RPAREN stmt KEYWORD_ELSE stmt
    | KEYWORD_IF error PUNC_RPAREN stmt {
        fprintf(stderr, "Line %d: ERROR -> Invalid condition in if statement\n", line_num);
        error_count++;
        yyerrok;
    }
    | KEYWORD_IF PUNC_LPAREN expression error stmt {
        fprintf(stderr, "Line %d: ERROR -> Missing closing parenthesis, expected ')' after condition\n", line_num);
        error_count++;
        yyerrok;
    }
    ;

loop_stmt:
    KEYWORD_WHILE PUNC_LPAREN expression PUNC_RPAREN stmt
    | KEYWORD_DO stmt KEYWORD_WHILE PUNC_LPAREN expression PUNC_RPAREN PUNC_SEMICOLON
    | KEYWORD_WHILE error PUNC_RPAREN stmt {
        fprintf(stderr, "Line %d: ERROR -> Invalid condition in while loop\n", line_num);
        error_count++;
        yyerrok;
    }
    ;

io_stmt:
    KEYWORD_OUTPUT PUNC_LPAREN output_list PUNC_RPAREN PUNC_SEMICOLON
    | KEYWORD_INPUT PUNC_LPAREN IDENTIFIER PUNC_RPAREN PUNC_SEMICOLON
    | KEYWORD_OUTPUT PUNC_LPAREN error PUNC_RPAREN PUNC_SEMICOLON {
        fprintf(stderr, "Line %d: ERROR -> Invalid output statement\n", line_num);
        error_count++;
        yyerrok;
    }
    | KEYWORD_OUTPUT PUNC_LPAREN output_list error {
        fprintf(stderr, "Line %d: ERROR -> Missing semicolon, expected ';' at end of output statement\n", line_num);
        error_count++;
        yyerrok;
    }
    ;

output_list:
    expression
    | output_list PUNC_COMMA expression
    ;

return_stmt:
    KEYWORD_RETURN PUNC_SEMICOLON
    | KEYWORD_RETURN expression PUNC_SEMICOLON
    ;

break_stmt:
    KEYWORD_BREAK PUNC_SEMICOLON
    ;

compound_stmt:
    PUNC_LBRACE stmt_list PUNC_RBRACE
    | PUNC_LBRACE PUNC_RBRACE
    ;

expression:
    IDENTIFIER
    | NUMBER_INT
    | NUMBER_FLOAT
    | NUMBER_EXP
    | STRING_LITERAL
    | CHAR_LITERAL
    | IDENTIFIER PUNC_LBRACKET expression PUNC_RBRACKET
    | IDENTIFIER OP_INC
    | IDENTIFIER OP_DEC
    | expression OP_PLUS expression
    | expression OP_MINUS expression
    | expression OP_MULT expression
    | expression OP_DIV expression
    | expression OP_EQUAL expression
    | expression OP_NOT_EQUAL expression
    | expression OP_LESS expression
    | expression OP_GREATER expression
    | expression OP_LESS_EQ expression
    | expression OP_GREATER_EQ expression
    | expression OP_AND expression
    | expression OP_OR expression
    | PUNC_LPAREN expression PUNC_RPAREN
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Line %d: ERROR -> %s near '%s'\n", line_num, s, yytext);
    error_count++;
}

int main(int argc, char **argv) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror("Error opening file");
            return 1;
        }
    }
    
    printf("Starting syntax analysis...\n");
    printf("=================================\n\n");
    
    yyparse();
    
    if (error_count > 0) {
        printf("\n=================================\n");
        printf("Syntax analysis failed with %d error(s)\n", error_count);
        printf("=================================\n");
        return 1;
    }
    
    return 0;
}
