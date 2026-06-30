/* miniC.l */

%{
    
    #include "miniC.tab.h"
    #include <stdio.h>
    #include <math.h>
    #include "listaSimbolos.h"
    #include "listaCodigo.h"
    int contErrores = 0;

        
%}

/* Macros de expresiones regulares */
D   [0-9]
L   [a-zA-Z_]
ERROR [^a-zA-Z_0-9+\-*/=<>!;() \t\n\r]+
escape \\\"|\\\\|\\[ntr]
cadena ["]([^"\n]|{escape})*["]

%option yylineno
%x COMENTARIO

%%
"var"                   {return VAR;}
"const"                 {return CONST;}
"if"                    {return IF;}
"else"                  {return ELSE;}
"do"                    {return DO;}
"while"                 {return WHILE;}
"print"                 {return PRIN;}
"read"                  {return READ;}
{L}({L}|{D})*           {yylval.cadena=strdup(yytext);return ID;}
{cadena}                {yylval.cadena=strdup(yytext);return CAD;}
">"                     {return MAYOR;}
"<"                     {return MENOR;}
">="                    {return MAYORE;}
"<="                    {return MENORE;}
"!="                    {return DIST;}
"=="                    {return IGUAL;}
"="                     {return ASIG;}
"+"                     {return SUMA;}
"-"                     {return REST;}
"*"                     {return MULT;}
"/"                     {return DIVI;}
"%"                     {return MOD;}
{D}+                    {if(atoll(yytext) > pow(2, 31)) printf("Error, numero fuera de rango en la linea %d\n", yylineno); else {yylval.cadena=strdup(yytext); return ENTE;}}
";"                     {return PYCO;}
","                     {return COMA;}

[ \t\n\r]+              {}

\"[^"\n]*$              {printf("Error de comillas: hay unas comillas en la linea %d que no han sido cerradas posteriormente -> %s \n", yylineno, yytext);}

"("                     {return PAREI;}
")"                     {return PARED;}
"{"                     {return LLAVI;}
"}"                     {return LLAVD;}

"/*"                    { BEGIN(COMENTARIO); }
<COMENTARIO>(.|\n)      {}                       
<COMENTARIO>"*/"        { BEGIN(0); }
<COMENTARIO><<EOF>>     {printf("No se ha cerrado correctamente algún comentario.\n"); BEGIN(0); }

"//"(.*)\n              {}

{ERROR}                 {printf("Error del LEXICO en la linea %d; %s\n", yylineno, yytext); contErrores++; }

%%
