%{
#include <stdio.h>
#include <stdlib.h>

extern int line_num;
extern char* yytext;
int yylex();
void yyerror(const char *s);
%}

%token IDENTIFIER
%token NUMBER_INT NUMBER_FLOAT
%token STRING_LITERAL

%token KEYWORD_INT KEYWORD_FLOAT KEYWORD_CHAR KEYWORD_STRING
%token KEYWORD_IF KEYWORD_ELSE KEYWORD_WHILE
%token KEYWORD_OUTPUT KEYWORD_INPUT KEYWORD_RETURN

%token OP_ASSIGN OP_PLUS OP_MINUS
%token OP_LESS OP_GREATER OP_EQUAL

%token PUNC_SEMICOLON
%token PUNC_LBRACE PUNC_RBRACE
%token PUNC_LPAREN PUNC_RPAREN

%%

program:
    PUNC_LBRACE stmt_list PUNC_RBRACE
    {
        printf("Syntax analysis successful\n");
    }
;

stmt_list:
      stmt stmt_list
    | stmt
;

stmt:
      declaration_stmt
    | assignment_stmt
    | if_stmt
    | while_stmt
    | output_stmt
;

declaration_stmt:
    type IDENTIFIER PUNC_SEMICOLON
;

type:
      KEYWORD_INT
    | KEYWORD_FLOAT
    | KEYWORD_CHAR
    | KEYWORD_STRING
;

assignment_stmt:
    IDENTIFIER OP_ASSIGN expression PUNC_SEMICOLON
;

expression:
      expression OP_PLUS term
    | expression OP_MINUS term
    | term
;

term:
      IDENTIFIER
    | NUMBER_INT
    | NUMBER_FLOAT
;

if_stmt:
      KEYWORD_IF PUNC_LPAREN condition PUNC_RPAREN block
    | KEYWORD_IF PUNC_LPAREN condition PUNC_RPAREN block KEYWORD_ELSE block
;

while_stmt:
    KEYWORD_WHILE PUNC_LPAREN condition PUNC_RPAREN block
;

condition:
      IDENTIFIER OP_LESS IDENTIFIER
    | IDENTIFIER OP_GREATER IDENTIFIER
    | IDENTIFIER OP_EQUAL IDENTIFIER
;

block:
    PUNC_LBRACE stmt_list PUNC_RBRACE
;

output_stmt:
    KEYWORD_OUTPUT PUNC_LPAREN STRING_LITERAL PUNC_RPAREN PUNC_SEMICOLON
;

%%

void yyerror(const char *s)
{
    printf("Syntax Error at line %d → %s (Found: %s)\n",
           line_num, s, yytext);
}

int main()
{
    yyparse();
    return 0;
}
