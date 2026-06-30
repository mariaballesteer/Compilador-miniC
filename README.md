# Compilador de miniC (Flex & Bison)

Proyecto final desarrollado para la asignatura **Compiladores** del Grado en Ingeniería Informática.

**Autores:** María Ballester Martínez y Ana Martínez García  
**Convocatoria:** Junio de 2023  

---

## Descripción del Proyecto

Este proyecto consiste en el diseño e implementación de un **compilador completo para el lenguaje miniC**, un subconjunto estructurado del lenguaje C. El compilador procesa el código fuente y realiza todas las etapas clásicas del desarrollo de lenguajes para asegurar su correcta traducción, validación y generación de código intermedio.

El núcleo del sistema está construido en **C** apoyándose en las herramientas analíticas **Flex** (para la tokenización léxica) y **Bison** (para el procesamiento gramatical y semántico).

---

## Fases del Compilador Implementadas

1. **Análisis Léxico (`miniC.l`):** Identificación de palabras reservadas, identificadores, constantes y operadores mediante expresiones regulares con Flex.
2. **Análisis Sintáctico (`miniC.y`):** Definición de la gramática libre de contexto del lenguaje miniC utilizando Bison para la construcción del árbol de derivación.
3. **Análisis Semántico:** Validación de tipos, verificación de la existencia de variables y control de flujo mediante una estructura dinámica de **Tabla de Símbolos** (`listaSimbolos.c`).
4. **Generación de Código (`listaCodigo.c`):** Traducción orientada por la sintaxis para generar una representación en código intermedio (tres direcciones / cuádruplas) lista para su posterior ensamblado o ejecución virtual.

---

## Ampliaciones Soportadas

Más allá de los requisitos base del lenguaje, el compilador incluye las siguientes características avanzadas:
- **Recuperación y Detección de Errores:** Implementación de reglas de pánico (`error`) en sentencias (`statement`) y bloques de programa (`program`). El sistema es capaz de recuperarse al detectar puntos y comas (`;`) o cierres de llaves (`}`), permitiendo continuar el análisis y reportar múltiples fallos sintácticos en una sola pasada.
- **Estructura de Control `do-while`:** Incorporación del token `DO` y soporte gramatical completo para bucles de iteración con evaluación post-condición.
- **Operadores Relacionales Avanzados:** Inclusión de soporte completo para comparaciones booleanas complejas utilizando los operadores `<`, `>`, `!`, `!=`, `==`, `>=` y `<=`.

---

## Estructura del repositorio

```bash
├── doc/
│   └── Memoria practicas compiladores.pdf
├── src/
│   ├── miniC.l    
│   ├── miniC.y          
│   ├── listaSimbolos.c     
│   ├── listaSimbolos.h
│   ├── listaCodigo.c      
│   ├── listaCodigo.h
│   ├── makefile
│   ├── prueba_lexico.txt
│   └── prueba_completa.txt
└── README.md
```

## Requisitos y Compilación

Para compilar el proyecto es necesario disponer de las herramientas de desarrollo de Linux de Flex, Bison y un compilador de C (`gcc`).