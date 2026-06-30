#include <stdio.h>
#include <stdlib.h>
extern FILE *yyin;
extern int yylex();
extern char *yytext;
extern int yyleng;
extern int yyparse();

// función main para la comprobación del lexico.
/*int main(int argc, char *argv[]) {
    yyin = fopen(argv[1], "r"); //para leer el fichero que se pasa como parámetro
	int tok;
    while ( (tok = yylex()) != 0 ){ //asignación a variable usada en la comparación
        printf("Token: %d,%s,%d\n", tok, yytext, yyleng);
    }
}*/
 
FILE *fich;
int main(int argc, char *argv[]) {
	if (argc != 2) {
		printf("Uso correcto: %s fichero\n",argv[0]);    
		exit(1);
	}
	FILE *fich = fopen(argv[1],"r");
	if (fich == 0) {
		printf("No se puede abrir %s\n",argv[1]);
		exit(1);
	}
	yyin = fich;
	yyparse();
	fclose(fich);
}
