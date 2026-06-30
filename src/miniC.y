%{
	#define _GNU_SOURCE
	#include <stdio.h>
	#include "miniC.tab.h"
	#include "listaSimbolos.h"
	#include "listaCodigo.h"
	void yyerror();
	void yyerror1();
	extern int yylex();
	int main();
	extern int yylineno;
	extern char *yytext;
	Lista tabSimb;
	Tipo tipo;
	int contCadenas;
	extern int contErrores;
	extern char registros[10];
	int contador_etiq = 1;
	char *nuevaEtiqueta();
%}

%code requires {
	#include "listaCodigo.h"
}

%union{
	char *cadena;
	ListaC codigo;
}

%token PAREI PARED PYCO ASIG LLAVI LLAVD COMA VAR CONST IF ELSE WHILE PRIN READ DO
%token <cadena> ID CAD ENTE
%left SUMA REST MAYOR MENOR DIST MAYORE MENORE IGUAL
%left MULT DIVI MOD
%left UMENOS
%type <codigo> expression declarations identifier_list identifier  statement statement_list print_item print_list read_list

%define parse.error verbose

%expect 1

%%

program :	{	tabSimb = creaLS(); 
				inicializaReg(); 
			} ID PAREI PARED LLAVI declarations statement_list LLAVD 
			{ if(contErrores==0) {
									imprimirTS(tabSimb);
									concatenaLC($6, $7);
									imprimirCodigo($6);
									liberaLC($6);
									liberaLC($7);
								} else {
									printf("Ha habido: %d errores.\n", contErrores);
								}						
			liberaLS(tabSimb); 
			}
	| error LLAVD	{yyerror();}
	;

declarations : declarations VAR { tipo = VARIABLE; } identifier_list PYCO	{ if (contErrores==0) {	
																									$$ = $1;
																									concatenaLC($$, $4);
																									liberaLC($4);
																								}	
																			}
	     | declarations CONST { tipo = CONSTANTE; } identifier_list PYCO	{ if (contErrores==0) {	
																									$$ = $1;
																									concatenaLC($$, $4);
																									liberaLC($4);
																									}
																			}
	     | /* lambda */		{ if (contErrores==0) $$ = creaLC(); }
	     ;

identifier_list : identifier	{ if (contErrores==0) $$ = $1; }
		| identifier_list COMA identifier	{ if (contErrores==0) {	
																	$$ = $1;
																	concatenaLC($$, $3);
																	liberaLC($3);
																}
											}
		;
	
identifier : ID				{ if (contErrores==0) {
	 												if (!perteneceTS(tabSimb,$1)) {
																					insertarTS(tabSimb,$1,tipo,0);
																					$$ = creaLC();
																				}
						  							else yyerror1(); }
							}
	   | ID ASIG expression		{if (contErrores==0) { 
														if (!perteneceTS(tabSimb,$1)) {
																						insertarTS(tabSimb,$1,tipo,0);
																						$$ = $3;
																						Operacion oper;
																						oper.op = "sw";
																						oper.res = recuperaResLC($3);
																						oper.arg1 = concatena("_",$1);
																						oper.arg2 = NULL;
																						insertaLC($$,finalLC($$),oper);
																						liberarReg(oper.res);
																					}
						  								else yyerror1(); }
								}
	   ;		

statement_list : statement_list statement	{ if (contErrores==0) {
																	$$ = $1;
																	concatenaLC($$, $2);
																	liberaLC($2);												
																}
											}
	       | /* lambda */	{ if (contErrores==0) $$ = creaLC(); }
	       ;

statement : ID ASIG expression PYCO 	{ if (contErrores==0){
																if (!perteneceTS(tabSimb,$1)) yyerror1();
						  										else if (esConstante(tabSimb,$1)) yyerror1(); 
						  										else {
																		$$ = $3;
																		Operacion oper;
																		oper.op = "sw";
																		oper.res = recuperaResLC($3);
																		oper.arg1 = concatena("_",$1);
																		oper.arg2 = NULL;
																		insertaLC($$,finalLC($$),oper);
																		liberarReg(oper.res);
																	}
															}
										}
	  | LLAVI statement_list LLAVD	{ if (contErrores==0) $$ = $2; }
	  | IF PAREI expression PARED statement ELSE statement	{ if (contErrores==0) {
																					char* etiq = nuevaEtiqueta();
																					char* etiq2 = nuevaEtiqueta();
																					$$ = $3;
																					Operacion oper;
																					oper.op = "beqz";
																					oper.res = recuperaResLC($3);
																					oper.arg1 = etiq;
																					oper.arg2 = NULL;
																					insertaLC($$,finalLC($$),oper);
																					liberarReg(oper.res);
																					concatenaLC($$, $5);
																					liberaLC($5);
																					oper.op = "b";
																					oper.res = etiq2;
																					oper.arg1 = NULL;
																					oper.arg2 = NULL;
																					insertaLC($$,finalLC($$),oper);
																					oper.op = "etiq";
																					oper.res = etiq;
																					oper.arg1 = NULL;
																					oper.arg2 = NULL;
																					insertaLC($$,finalLC($$),oper); 
																					concatenaLC($$, $7);
																					liberaLC($7);
																					oper.op = "etiq";
																					oper.res = etiq2;
																					oper.arg1 = NULL;
																					oper.arg2 = NULL;
																					insertaLC($$,finalLC($$),oper); 
																				}
	  														}
	  | IF PAREI expression PARED statement	{ if (contErrores==0) {
																	char* etiq = nuevaEtiqueta();
																	$$ = $3;
																	Operacion oper;
																	oper.op = "beqz";
																	oper.res = recuperaResLC($3);
																	oper.arg1 = etiq;
																	oper.arg2 = NULL;
																	insertaLC($$,finalLC($$),oper);
																	liberarReg(oper.res);
																	concatenaLC($$, $5);
																	liberaLC($5);
																	oper.op = "etiq";
																	oper.res = etiq;
																	oper.arg1 = NULL;
																	oper.arg2 = NULL;
																	insertaLC($$,finalLC($$),oper); 
																}
	  										}
	  | DO statement WHILE PAREI expression PARED PYCO	{ if (contErrores==0) {
																				char* etiq = nuevaEtiqueta();
																				char* etiq2 = nuevaEtiqueta();
																				$$ = creaLC();
																				Operacion oper;
																				oper.op = "etiq";
																				oper.res = etiq;
																				oper.arg1 = NULL;
																				oper.arg2 = NULL;
																				insertaLC($$,finalLC($$),oper);
																				concatenaLC($$, $2);
																				liberaLC($2);
																				concatenaLC($$, $5);
																				oper.op = "beqz";
																				oper.res = recuperaResLC($5);
																				oper.arg1 = etiq2;
																				oper.arg2 = NULL;
																				insertaLC($$,finalLC($$),oper);
																				liberarReg(oper.res);
																				oper.op = "b";
																				oper.res = etiq;
																				oper.arg1 = NULL;
																				oper.arg2 = NULL;
																				insertaLC($$,finalLC($$),oper);
																				oper.op = "etiq";
																				oper.res = etiq2;
																				oper.arg1 = NULL;
																				oper.arg2 = NULL;
																				insertaLC($$,finalLC($$),oper); 
																			}
	  													}
	  | WHILE PAREI expression PARED statement	{ if (contErrores==0) {
																		char* etiq = nuevaEtiqueta();
																		char* etiq2 = nuevaEtiqueta();
																		$$ = creaLC();
																		Operacion oper;
																		oper.op = "etiq";
																		oper.res = etiq;
																		oper.arg1 = NULL;
																		oper.arg2 = NULL;
																		insertaLC($$,finalLC($$),oper);
																		concatenaLC($$, $3);
																		oper.op = "beqz";
																		oper.res = recuperaResLC($3);
																		oper.arg1 = etiq2;
																		oper.arg2 = NULL;
																		insertaLC($$,finalLC($$),oper);
																		liberarReg(oper.res);
																		concatenaLC($$, $5);
																		liberaLC($5);
																		oper.op = "b";
																		oper.res = etiq;
																		oper.arg1 = NULL;
																		oper.arg2 = NULL;
																		insertaLC($$,finalLC($$),oper);
																		oper.op = "etiq";
																		oper.res = etiq2;
																		oper.arg1 = NULL;
																		oper.arg2 = NULL;
																		insertaLC($$,finalLC($$),oper); 
																	}
	  											}
	  | PRIN PAREI print_list PARED PYCO	{ if (contErrores==0) $$ = $3; }	
	  | READ PAREI read_list PARED PYCO		{ if (contErrores==0)  $$ = $3; }
	  | error PYCO	{yyerror();}
	  ;

print_list : print_item		{ if (contErrores==0)  $$ = $1; }
	   | print_list COMA print_item	{ if (contErrores==0) {	
															$$ = $1;
															concatenaLC($$,$3);
															liberaLC($3); 
															}
	   								}
	   ;

print_item : expression		{ if (contErrores==0) {
													$$ = $1;
													Operacion oper;
													oper.op = "li";
													oper.res = "$v0";
													oper.arg1 = "1";
													oper.arg2 = NULL;
													insertaLC($$,finalLC($$),oper);
													oper.op = "move";
													oper.res = "$a0";
													oper.arg1 = recuperaResLC($1);
													oper.arg2 = NULL;
													insertaLC($$,finalLC($$),oper);
													liberarReg(recuperaResLC($1));
													oper.op = "syscall";
													oper.res = NULL;
													oper.arg1 = NULL;
													oper.arg2 = NULL;
													insertaLC($$,finalLC($$),oper);
												}
							}
	   | CAD				{ if (contErrores==0) { 
													if (perteneceTS(tabSimb,$1)) {
														$$ = creaLC();
														Operacion oper;
														oper.op = "li";
														oper.res = "$v0";
														oper.arg1 = "4";
														oper.arg2 = NULL;
														insertaLC($$,finalLC($$),oper);
														oper.op = "la";
														oper.res = "$a0";
														Simbolo cadena = recuperaLS(tabSimb, buscaLS(tabSimb, $1));
														asprintf(&(oper.arg1),"$str%d",cadena.valor);
														oper.arg2 = NULL;
														insertaLC($$,finalLC($$),oper);
														oper.op = "syscall";
														oper.res = NULL;
														oper.arg1 = NULL;
														oper.arg2 = NULL;
														insertaLC($$,finalLC($$),oper);
													} else {
														insertarTS(tabSimb,$1,CADENA,contCadenas); 
														$$ = creaLC();
														Operacion oper;
														oper.op = "li";
														oper.res = "$v0";
														oper.arg1 = "4";
														oper.arg2 = NULL;
														insertaLC($$,finalLC($$),oper);
														oper.op = "la";
														oper.res = "$a0";
														asprintf(&(oper.arg1),"$str%d",contCadenas);
														oper.arg2 = NULL;
														insertaLC($$,finalLC($$),oper);
														oper.op = "syscall";
														oper.res = NULL;
														oper.arg1 = NULL;
														oper.arg2 = NULL;
														insertaLC($$,finalLC($$),oper);
														contCadenas++;
													}
												}
	   						}
	   ;

read_list : ID	{ if (contErrores==0){
										if (!perteneceTS(tabSimb,$1)) yyerror1();
										else if (esConstante(tabSimb,$1)) yyerror1(); 
										else {
												$$ = creaLC();
												Operacion oper;
												oper.op = "li";
												oper.res = "$v0";
												oper.arg1 = "5";
												oper.arg2 = NULL;
												insertaLC($$,finalLC($$),oper);
												oper.op = "syscall";
												oper.res = NULL;
												oper.arg1 = NULL;
												oper.arg2 = NULL;
												insertaLC($$,finalLC($$),oper);
												oper.op = "sw";
												oper.res = "$v0";
												oper.arg1 = concatena("_",$1);
												oper.arg2 = NULL;
												insertaLC($$,finalLC($$),oper);
											}
										}
				}
		| read_list COMA ID { if (contErrores==0){
													if (!perteneceTS(tabSimb,$3)) yyerror1();
													else if (esConstante(tabSimb,$3)) yyerror1(); 
													else {
															$$ = $1;
															Operacion oper;
															oper.op = "li";
															oper.res = "$v0";
															oper.arg1 = "5";
															oper.arg2 = NULL;
															insertaLC($$,finalLC($$),oper);
															oper.op = "syscall";
															oper.res = NULL;
															oper.arg1 = NULL;
															oper.arg2 = NULL;
															insertaLC($$,finalLC($$),oper);
															oper.op = "sw";
															oper.res = "$v0";
															oper.arg1 = concatena("_",$3);
															oper.arg2 = NULL;
															insertaLC($$,finalLC($$),oper);
														} 
												}
							}
	  ;


expression :  expression MAYOR expression { if (contErrores==0) {
																	$$ = $1; 
																	concatenaLC($$,$3); 
																	Operacion oper;
																	oper.op = "sgt";
																	oper.res = recuperaResLC($1);
																	oper.arg1 = recuperaResLC($1);
																	oper.arg2 = recuperaResLC($3);
																	insertaLC($$,finalLC($$),oper);
																	liberaLC($3);
																	liberarReg(oper.arg2);  
																}
											}

		  | expression MENOR expression { if (contErrores==0) {
																$$ = $1; 
																concatenaLC($$,$3); 
																Operacion oper;
																oper.op = "slt";
																oper.res = recuperaResLC($1);
																oper.arg1 = recuperaResLC($1);
																oper.arg2 = recuperaResLC($3);
																insertaLC($$,finalLC($$),oper);
																liberaLC($3);
																liberarReg(oper.arg2);  
															}
		  								}

		  | expression MAYORE expression { if (contErrores==0) {
																	$$ = $1; 
																	concatenaLC($$,$3); 
																	Operacion oper;
																	oper.op = "sge";
																	oper.res = recuperaResLC($1);
																	oper.arg1 = recuperaResLC($1);
																	oper.arg2 = recuperaResLC($3);
																	insertaLC($$,finalLC($$),oper);
																	liberaLC($3);
																	liberarReg(oper.arg2);  
																}
		  								}

		  | expression MENORE expression { if (contErrores==0) {
																	$$ = $1; 
																	concatenaLC($$,$3); 
																	Operacion oper;
																	oper.op = "sle";
																	oper.res = recuperaResLC($1);
																	oper.arg1 = recuperaResLC($1);
																	oper.arg2 = recuperaResLC($3);
																	insertaLC($$,finalLC($$),oper);
																	liberaLC($3);
																	liberarReg(oper.arg2);  
																}
		  								}

		  | expression IGUAL expression { if (contErrores==0) {
																$$ = $1; 
																concatenaLC($$,$3); 
																Operacion oper;
																oper.op = "seq";
																oper.res = recuperaResLC($1);
																oper.arg1 = recuperaResLC($1);
																oper.arg2 = recuperaResLC($3);
																insertaLC($$,finalLC($$),oper);
																liberaLC($3);
																liberarReg(oper.arg2);  
															}
										}

		  | expression DIST expression { if (contErrores==0) {
																$$ = $1; 
																concatenaLC($$,$3); 
																Operacion oper;
																oper.op = "sne";
																oper.res = recuperaResLC($1);
																oper.arg1 = recuperaResLC($1);
																oper.arg2 = recuperaResLC($3);
																insertaLC($$,finalLC($$),oper);
																liberaLC($3);
																liberarReg(oper.arg2);  
															}
										}

  		  | expression SUMA expression { if (contErrores==0) {
																$$ = $1; 
																concatenaLC($$,$3); 
																Operacion oper;
																oper.op = "add";
																oper.res = recuperaResLC($1);
																oper.arg1 = recuperaResLC($1);
																oper.arg2 = recuperaResLC($3);
																insertaLC($$,finalLC($$),oper);
																liberaLC($3);
																liberarReg(oper.arg2);  
															}
										}

          | expression REST expression 	{ if (contErrores==0) {
																$$ = $1; 
																concatenaLC($$,$3); 
																Operacion oper;
																oper.op = "sub";
																oper.res = recuperaResLC($1);
																oper.arg1 = recuperaResLC($1);
																oper.arg2 = recuperaResLC($3);
																insertaLC($$,finalLC($$),oper);
																liberaLC($3);
																liberarReg(oper.arg2);
															}
										}

          | expression MULT expression 	{ if (contErrores==0) {
																$$ = $1; 
																concatenaLC($$,$3); 
																Operacion oper;
																oper.op = "mul";
																oper.res = recuperaResLC($1);
																oper.arg1 = recuperaResLC($1);
																oper.arg2 = recuperaResLC($3);
																insertaLC($$,finalLC($$),oper);
																liberaLC($3);
																liberarReg(oper.arg2);
															}
										}

       	  | expression DIVI expression 	{ if (contErrores==0) {
																$$ = $1; 
																concatenaLC($$,$3); 
																Operacion oper;
																oper.op = "div";
																oper.res = recuperaResLC($1);
																oper.arg1 = recuperaResLC($1);
																oper.arg2 = recuperaResLC($3);
																insertaLC($$,finalLC($$),oper);
																liberaLC($3);
																liberarReg(oper.arg2);
															}
										}

          | expression MOD expression  	{ if (contErrores==0) {
																$$ = $1; 
																concatenaLC($$,$3); 
																Operacion oper;
																oper.op = "rem";
																oper.res = recuperaResLC($1);
																oper.arg1 = recuperaResLC($1);
																oper.arg2 = recuperaResLC($3);
																insertaLC($$,finalLC($$),oper);
																liberaLC($3);
																liberarReg(oper.arg2);
															}
										}

		  | REST expression %prec UMENOS { if (contErrores==0) {
																$$ = $2; 
																Operacion oper;
																oper.op = "neg";
																oper.res = recuperaResLC($2);
																oper.arg1 = recuperaResLC($2);
																oper.arg2 = NULL;
																insertaLC($$,finalLC($$),oper);
															}
														}

          | PAREI expression PARED { if (contErrores==0) $$ = $2; }

		  

		  | ID 	{ if (contErrores==0) {
										if (!perteneceTS(tabSimb,$1)) yyerror1(); 
										else  {
												$$ = creaLC();
												Operacion oper;
												oper.op = "lw";
												oper.res = obtenerReg();
												oper.arg1 = concatena("_",$1);
												oper.arg2 = NULL;
												insertaLC($$,finalLC($$),oper);
												guardaResLC($$,oper.res); 
											}
									}
				}
          
		  | ENTE { if (contErrores==0) {
											$$ = creaLC();
											Operacion oper;
											oper.op = "li";
											oper.res = obtenerReg();
											oper.arg1 = $1;
											oper.arg2 = NULL;
											insertaLC($$,finalLC($$),oper);
											guardaResLC($$,oper.res); 
										}
				}
          ;

  
%%

void yyerror(const char* msg){
	printf("Error SINTACTICO en el caracter %s. En linea: %d\n",msg,yylineno);
	contErrores++;
}

void yyerror1(const char* msg){
	printf("Error SEMANTICO en el caracter %s. En linea: %d\n",msg,yylineno);
	contErrores++;
}

char *nuevaEtiqueta() {
	char *aux;
	asprintf(&aux,"$l%d",contador_etiq++);
	return aux;
}