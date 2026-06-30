#include "listaCodigo.h"
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <assert.h>

char registros[10];

struct PosicionListaCRep {
  Operacion dato;
  struct PosicionListaCRep *sig;
};

struct ListaCRep {
  PosicionListaC cabecera;
  PosicionListaC ultimo;
  int n;
  char *res;
};

typedef struct PosicionListaCRep *NodoPtr;

ListaC creaLC() {
  ListaC nueva = malloc(sizeof(struct ListaCRep));
  nueva->cabecera = malloc(sizeof(struct PosicionListaCRep));
  nueva->cabecera->sig = NULL;
  nueva->ultimo = nueva->cabecera;
  nueva->n = 0;
  nueva->res = NULL;
  return nueva;
}

void liberaLC(ListaC codigo) {
  while (codigo->cabecera != NULL) {
    NodoPtr borrar = codigo->cabecera;
    codigo->cabecera = borrar->sig;
    free(borrar);
  }
  free(codigo);
}

void insertaLC(ListaC codigo, PosicionListaC p, Operacion o) {
  NodoPtr nuevo = malloc(sizeof(struct PosicionListaCRep));
  nuevo->dato = o;
  nuevo->sig = p->sig;
  p->sig = nuevo;
  if (codigo->ultimo == p) {
    codigo->ultimo = nuevo;
  }
  (codigo->n)++;
}

Operacion recuperaLC(ListaC codigo, PosicionListaC p) {
  assert(p != codigo->ultimo);
  return p->sig->dato;
}

PosicionListaC buscaLC(ListaC codigo, PosicionListaC p, char *clave, Campo campo) {
  NodoPtr aux = p;
  char *info;
  while (aux->sig != NULL) {
    switch (campo) {
      case OPERACION: 
        info = aux->sig->dato.op;
        break;
      case ARGUMENTO1:
        info = aux->sig->dato.arg1;
        break;
      case ARGUMENTO2:
        info = aux->sig->dato.arg2;
        break;
      case RESULTADO:
        info = aux->sig->dato.res;
        break;
    }
    if (info != NULL && !strcmp(info,clave)) break;
	  aux = aux->sig;
  }
  return aux;
}

void asignaLC(ListaC codigo, PosicionListaC p, Operacion o) {
  assert(p != codigo->ultimo);
  p->sig->dato = o;
}

int longitudLC(ListaC codigo) {
  return codigo->n;
}

PosicionListaC inicioLC(ListaC codigo) {
  return codigo->cabecera;
}

PosicionListaC finalLC(ListaC codigo) {
  return codigo->ultimo;
}

void concatenaLC(ListaC codigo1, ListaC codigo2) {
  NodoPtr aux = codigo2->cabecera;
  while (aux->sig != NULL) {
    insertaLC(codigo1,finalLC(codigo1),aux->sig->dato);
    aux = aux->sig;
  }
}

PosicionListaC siguienteLC(ListaC codigo, PosicionListaC p) {
  assert(p != codigo->ultimo);
  return p->sig;
}

void guardaResLC(ListaC codigo, char *res) {
  codigo->res = res;
}

/* Recupera el registro resultado de una lista de codigo */
char * recuperaResLC(ListaC codigo) {
  return codigo->res;
}

void imprimirCodigo(ListaC codigo) {
  printf("\t.text\n");
  printf("\t.globl main\n");
  printf("main:\n");
  PosicionListaC p = inicioLC(codigo);
  while (p != finalLC(codigo)) {
          Operacion oper = recuperaLC(codigo,p);                
          if( strcmp(oper.op,"etiq") != 0 ) {
                  printf("\t%s",oper.op);
                  if (oper.res) printf(" %s",oper.res);
                  if (oper.arg1) printf(",%s",oper.arg1);
                  if (oper.arg2) printf(",%s",oper.arg2);
          }
          else {
                  printf("%s:",oper.res);
          }
          printf("\n");
          p = siguienteLC(codigo,p);
  }
  printf("\tli $v0, 10\n");
  printf("\tsyscall\n");
}

char * obtenerReg() {
  bool flag = false;
  int i = 0;
  while (!flag) {
    if (registros[i] == 0){
      char s[32];
      registros[i] = 1;
      sprintf(s,"$t%d",i);
      return strdup(s);
    }
    i++;
  }
  printf("No se ha encontrado ningún registro libre.\n");
  return NULL;
}

char * concatena (char * c, char * arg) {
  char * m;
  asprintf(&m, "%s%s", c, arg);
  return m; 
}

void liberarReg (char * arg) {
  int i = atoi(&(arg[2]));
  registros[i] = 0;
}

void inicializaReg () {
  for(int i = 0; i < 10; i++) {
    registros[1] = 0;
  }
}
