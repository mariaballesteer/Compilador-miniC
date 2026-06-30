# Makefile del proyecto

main : main.c lex.yy.c miniC.tab.c listaSimbolos.c listaCodigo.c
	gcc -g main.c lex.yy.c miniC.tab.c listaSimbolos.c listaCodigo.c -lfl -o main


miniC.tab.c miniC.tab.h : miniC.y
	bison -d -v miniC.y 
	
lex.yy.c : miniC.l
	flex miniC.l

clean :
	rm -f main lex.yy.c miniC.tab.c miniC.tab.h miniC.output

run : main entrada2.txt
	./main entrada2.txt > salida2.s

runlex : main entrada.txt
	./main entrada.txt > salida.txt
