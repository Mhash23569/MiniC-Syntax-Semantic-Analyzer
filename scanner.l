%{
#include "y.tab.h"
#include <stdio.h>
#include <string.h>

int line_num = 1;
%}

%option noyywrap

DIGIT [0-9]
LETTER [a-zA-Z_]
ID {LETTER}({LETTER}|{DIGIT})*
INT_NUM {DIGIT}+
FLOAT_NUM {DIGIT}+\.{DIGIT}+
EXP_NUM ({INT_NUM}|{FLOAT_NUM})[Ee][+-]?{DIGIT}+

%%

"ConsoleParLikho"   { return KEYWORD_OUTPUT; }
"UserInput"         { return KEYWORD_INPUT; }
"PuraNum"           { return KEYWORD_INT; }
"PointWalaNum"      { return KEYWORD_FLOAT; }
"haraf"             { return KEYWORD_CHAR; }
"haroof"            { return KEYWORD_STRING; }
"AgarTo"            { return KEYWORD_IF; }
"Phir"              { return KEYWORD_ELSE; }
"ChaloTabTak"       { return KEYWORD_WHILE; }
"RepeatKaro"        { return KEYWORD_DO; }
"Wapsi"             { return KEYWORD_RETURN; }
"rukjao"            { return KEYWORD_BREAK; }
"awami"             { return KEYWORD_PUBLIC; }
"zaati"             { return KEYWORD_PRIVATE; }
"mehfooz"           { return KEYWORD_PROTECTED; }
"bara"              { return KEYWORD_LONG; }
"bohotbara"         { return KEYWORD_LONG_LONG; }

"=="                { return OP_EQUAL; }
"!="                { return OP_NOT_EQUAL; }
"<="                { return OP_LESS_EQ; }
">="                { return OP_GREATER_EQ; }
"&&"                { return OP_AND; }
"||"                { return OP_OR; }
"++"                { return OP_INC; }
"--"                { return OP_DEC; }
"+"                 { return OP_PLUS; }
"-"                 { return OP_MINUS; }
"*"                 { return OP_MULT; }
"/"                 { return OP_DIV; }
"="                 { return OP_ASSIGN; }
"<"                 { return OP_LESS; }
">"                 { return OP_GREATER; }

";"                 { return PUNC_SEMICOLON; }
","                 { return PUNC_COMMA; }
"{"                 { return PUNC_LBRACE; }
"}"                 { return PUNC_RBRACE; }
"("                 { return PUNC_LPAREN; }
")"                 { return PUNC_RPAREN; }
"["                 { return PUNC_LBRACKET; }
"]"                 { return PUNC_RBRACKET; }

{EXP_NUM}           { return NUMBER_EXP; }
{FLOAT_NUM}         { return NUMBER_FLOAT; }
{INT_NUM}           { return NUMBER_INT; }

{ID}                { return IDENTIFIER; }

\"([^"\n]|\\.)*\"   { return STRING_LITERAL; }
\'([^'\n]|\\.)\'    { return CHAR_LITERAL; }

"//"[^\n]*          { }
"/*"([^*]|\*+[^*/])*\*+"/" { }

[ \t\r]+            { }
\n                  { line_num++; }

{DIGIT}+{ID}        { 
    fprintf(stderr, "Line %d: ERROR -> Invalid identifier: Cannot start with digit (%s)\n", line_num, yytext);
    return IDENTIFIER;
}

.                   { 
    fprintf(stderr, "Line %d: ERROR -> Unrecognized symbol (%s)\n", line_num, yytext);
}

%%
