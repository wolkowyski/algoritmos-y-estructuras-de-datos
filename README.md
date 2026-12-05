# Algoritmos y Estructuras de Datos — UTN FRRe

[![Compilar](https://github.com/wolkowyski/algoritmos-y-estructuras-de-datos/actions/workflows/compilar.yml/badge.svg)](https://github.com/wolkowyski/algoritmos-y-estructuras-de-datos/actions/workflows/compilar.yml)
[![Pseudocódigo](https://img.shields.io/badge/pseudoc%C3%B3digo-391%20archivos-555)](01-guia-de-trabajos-practicos)
[![Licencia: CC BY 4.0](https://img.shields.io/badge/Licencia-CC%20BY%204.0-lightgrey.svg)](LICENSE.md)

Todo lo que hice y junté cursando **Algoritmos y Estructuras de Datos** (1er año de Ingeniería en Sistemas de Información, UTN Facultad Regional Resistencia, 2023–2026): la guía de trabajos prácticos resuelta, parciales, finales, desafíos, los laboratorios de Pascal y C, apuntes propios y el material de la cátedra.

Casi todo está escrito en el **pseudocódigo de la cátedra** (Acción / Ambiente / Proceso), tal como lo aprendimos en el ingreso y en primer año. Los laboratorios están en **Pascal** y **C**, y los esquemas principales también están pasados a C para poder compilarlos y probarlos.

![La búsqueda binaria del ejercicio 3.7 en pseudocódigo y su versión en C compilada y ejecutada](capturas/del-pseudocodigo-a-c.png)

## Contenido

| Carpeta | Qué hay |
|---|---|
| [`01-guia-de-trabajos-practicos`](01-guia-de-trabajos-practicos) | La [guía de TP de la cátedra](https://aed-frre.github.io/) resuelta completa: los 209 ejercicios de práctica y los 66 complementarios, con la consigna de cada uno |
| [`02-parciales`](02-parciales) | 1er, 2do y 3er parcial: resoluciones, modelos, práctica y las fotos de los enunciados |
| [`03-finales`](03-finales) | Resoluciones de modelos de final, práctica, el compilado de estudio del final de febrero 2026 y los enunciados |
| [`04-desafios-y-practica`](04-desafios-y-practica) | Desafíos de clase y del campus, versiones en PSeInt y la guía de listas resuelta en el Discord del curso |
| [`05-laboratorios`](05-laboratorios) | Laboratorio de Pascal (Tema 1) y laboratorio de C grupal (Tema 3, votación electrónica) |
| [`06-apuntes`](06-apuntes) | Apuntes de clase propios: ciclos, registros, subsecuencias, archivos, preguntas para el final teórico |
| [`07-algoritmos-en-c`](07-algoritmos-en-c) | Los esquemas principales (ordenamiento, búsquedas, corte de control y listas) pasados a C, listos para compilar con `gcc` |
| [`material-de-catedra`](material-de-catedra) | Presentaciones, apuntes y guías de los profesores, ordenados por unidad |
| [`extra`](extra) | Ejercicios resueltos de otros años, como material complementario |

```mermaid
flowchart LR
    T["Teoría y apuntes<br/>06-apuntes · material-de-catedra"] --> G["Guía de TP<br/>275 ejercicios en pseudocódigo"]
    G --> P["Parciales y finales<br/>02-parciales · 03-finales"]
    G --> C["Esquemas en C<br/>07-algoritmos-en-c"]
    G --> L["Laboratorios<br/>Pascal y C"]
    C --> V{{"pruebas/probar.sh<br/>gcc + Free Pascal"}}
    L --> V
```

El pseudocódigo no se puede ejecutar: se revisó a mano. Lo que sí se compila (los esquemas en C y los laboratorios) se prueba con resultados calculados a mano, en cada push.

## Temas de la materia

1. Acciones, estados y algoritmos · tipos de datos y operadores
2. Estructuras secuenciales, condicionales y repetitivas
3. Subacciones: funciones y procedimientos
4. Secuencias de datos elementales y subsecuencias (enlazadas y jerárquicas)
5. Registros y archivos secuenciales: corte de control, mezcla y actualización secuencial
6. Archivos indexados y actualización indexada
7. Arreglos y matrices: búsqueda (lineal, centinela, binaria), ordenamiento y procesos estadísticos
8. Listas simples, dobles y circulares
9. Recursividad y árboles binarios
10. Complejidad algorítmica

## Cómo leer el pseudocódigo

Cada archivo empieza con un encabezado que dice de qué guía, parcial o final es, y cuando la consigna no está escrita en el archivo, dónde está la foto del enunciado.

```pascal
Acción Ejemplo es
    Ambiente                      // declaraciones: tipos, variables, subacciones
        Alumno = Registro
            legajo: N(5)          // N(n) numérico de n dígitos, AN(n) alfanumérico
            nota: 1..10
        FinRegistro
        Arch: Archivo de Alumno ordenado por legajo
        Reg: Alumno
    Proceso                       // el algoritmo
        Abrir E/(Arch)
        Leer(Arch, Reg)           // lectura anticipada
        Mientras No FDA(Arch) hacer
            Escribir(Reg.legajo)
            Leer(Arch, Reg)
        FinMientras
        Cerrar(Arch)
FinAcción
```

Primitivas que aparecen seguido:

- **Secuencias:** `ARR` (arrancar), `AVZ` (avanzar), `CREAR`, `ESC` (escribir), `NFDS` (no fin de secuencia).
- **Archivos:** `Abrir E/` y `Abrir /S`, `Leer`, `Escribir` / `Grabar`, `FDA` (fin de archivo), `EXISTE` (después de una lectura directa en un indexado), `HV` (*high value*, el valor centinela que se usa en las mezclas).
- **Listas:** `Nuevo(p)`, `Disponer(p)`, `nil`, `*p.campo` (es lo mismo que `p^.campo`).

Los archivos `.pseudo` se muestran con resaltado de **Pascal** (configurado en [`.gitattributes`](.gitattributes)), porque el pseudocódigo de la cátedra está basado en Pascal y GitHub no tiene un lenguaje para él.

## Revisión

Antes de subirlo revisé todo: corregí errores de lógica, completé ejercicios que habían quedado a medio hacer y agregué comentarios, sin cambiar la forma de escribir que usábamos en la cursada. Después completé la guía contra la versión publicada de la cátedra, para que no quede ningún ejercicio sin resolver. También terminé las resoluciones de finales que habían quedado a medias y revisé a fondo los ejercicios de listas del Discord; en esos archivos cada arreglo está marcado con `// corregido`.

Al ponerles pruebas a los laboratorios aparecieron dos errores que la entrega tenía, y los corregí (también marcados con `// corregido`):

- **Pascal, Tema 1:** el programa leía la fecha corrida un carácter (armaba el día con la marca `N` del registro), así que los totales por mes de 2022 daban siempre 0, y con chequeo de rangos se cortaba con `Runtime error 201`. Además se sacaron unas líneas de depuración y ahora lee igual archivos con fin de línea de Windows. En el pseudocódigo del mismo tema el peso usaba solo el último dígito y septiembre no sumaba.
- **C, Tema 3:** si se escribía una letra en el menú o se terminaba la entrada, el menú se repetía para siempre; un nombre de más de 29 letras desbordaba el arreglo; y se podía votar o ver el ranking sin haber cargado candidatos.

## Programas y pruebas

[`pruebas/probar.sh`](pruebas/probar.sh) compila los programas propios y compara lo que imprimen con [resultados calculados a mano](pruebas/esperado). Hace falta `gcc` y Free Pascal (en Ubuntu: `sudo apt install gcc fp-compiler`):

```console
$ pruebas/probar.sh
Compilando C
Compilando Pascal
07-algoritmos-en-c
  ok    ordenamiento: los tres métodos ordenan igual, con repetidos
  ok    busqueda 35
  ...
05-laboratorios: C, votación
  ok    votación: el más votado
  ok    votación: una letra no rompe el menú
  ...
05-laboratorios: Pascal
  ok    tema-1: pesos en kg y totales de 2022 por mes
  ok    tema-1 con fin de línea CRLF
  ...

Todas las pruebas pasaron.
```

Son 23 pruebas. El C se compila con `-Wall -Wextra -Werror` y con AddressSanitizer y UBSan, así que un acceso fuera de un arreglo o una fuga de memoria (por ejemplo en [`listas.c`](07-algoritmos-en-c/listas.c)) hacen fallar la prueba; el Pascal, con chequeo de rangos (`-Cr`). GitHub Actions las corre en cada push y en cada PR.

## Límites

- El pseudocódigo de la cátedra no tiene intérprete: los 391 archivos `.pseudo` están revisados a mano, no ejecutados. Solo los programas en C y Pascal tienen pruebas automáticas.
- No se conserva el enunciado ni el archivo de datos del laboratorio de Pascal. [`SecuenciaStar.txt`](05-laboratorios/pascal/SecuenciaStar.txt) es un ejemplo armado a partir del formato que lee el programa, para poder probarlo.
- Los 46 `.pas` de [`extra/`](extra) son de otros años y no se prueban: 9 de ellos ni siquiera compilan con Free Pascal.
- El material de la cátedra y el de otros alumnos se incluye como referencia y no forma parte de la licencia (ver [`NOTICE.md`](NOTICE.md)).

## Material relacionado

- [Listas enlazadas, paso a paso](https://github.com/wolkowyski/listas-enlazadas-paso-a-paso): simulador interactivo de los algoritmos de listas de la unidad 8, con el pseudocódigo de la cátedra. **[▶ Demo](https://wolkowyski.github.io/listas-enlazadas-paso-a-paso/)**

## Créditos

- Laboratorio de C — grupo **Los Chimichurris**: Gustavo Fernández Calvi, Braian Leonel Wolkowyski y Luciano García.
- El material de [`material-de-catedra`](material-de-catedra) es de los docentes de la cátedra (Prof. Diego Bolatti y equipo) y se incluye solo como referencia de estudio. Los libros completos y los videos no se incluyen.
- En [`extra`](extra) hay resoluciones de otros años que circulaban entre alumnos; las de 2022 están firmadas por su autor.
- En las fotos de los enunciados se difuminó solo el campo del nombre (y el DNI o legajo cuando estaban escritos); el resto del enunciado se ve completo.

## Licencia

Lo propio se comparte bajo [CC BY 4.0](LICENSE.md). El material de la cátedra y el de otros alumnos queda excluido y pertenece a sus autores: el detalle está en [`NOTICE.md`](NOTICE.md).

---

Parte del portafolio de [Braian Wolkowyski](https://github.com/wolkowyski).
