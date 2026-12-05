# Laboratorios

## Pascal — Tema 1

- [`pascal/tema-1-pseudocodigo.pseudo`](pascal/tema-1-pseudocodigo.pseudo): el algoritmo en pseudocódigo.
- [`pascal/tema-1.pas`](pascal/tema-1.pas): el programa en Pascal. Lee una secuencia de registros de sustancias (`SecuenciaStar.txt`), pasa las cantidades de libras a kilogramos, emite los totales de 2022 por mes y graba en `SustNT` las sustancias marcadas con `N`.
- [`pascal/SecuenciaStar.txt`](pascal/SecuenciaStar.txt): un archivo de ejemplo para probarlo. El original no se conservó, así que está armado a partir del formato que lee el programa, un registro por línea:

  ```
  N05032022Acetona#........220#
  ```

  | Parte | Ejemplo | Qué es |
  |---|---|---|
  | 1 carácter | `N` | marca: con `N` la sustancia se graba en `SustNT` |
  | 8 dígitos | `05032022` | fecha `ddmmaaaa` |
  | hasta `#` | `Acetona#` | nombre de la sustancia |
  | 8 caracteres | `........` | el programa los saltea |
  | hasta `#` | `220#` | peso en libras |

- [`pascal/practica-velocidad-cohete.pas`](pascal/practica-velocidad-cohete.pas): primer programa de prueba.

```
fpc tema-1.pas
./tema-1        (en la carpeta de SecuenciaStar.txt)
```

Con el ejemplo, marzo de 2022 suma 220 + 1500 libras = 780,18 kg y abril 75 libras = 34,02 kg.

**Corregido:** el programa entregado leía la fecha corrida un carácter (armaba el día con la marca `N`) y lo compensaba con una lectura de más antes del nombre. El nombre salía bien, pero el día, el mes y el año no, así que los totales por mes daban siempre 0 (y compilado con `-Cr` se cortaba con `Runtime error 201`). Las líneas corregidas están marcadas con `// corregido`, igual que las del pseudocódigo.

## C — Tema 3: votación electrónica (grupal)

Grupo **Los Chimichurris**: Gustavo Fernández Calvi, Braian Leonel Wolkowyski y Luciano García (2023).

<img src="c-los-chimichurris/equipo.jpg" alt="Los Chimichurris" width="420">

Sistema de votación para elegir entre 5 candidatos a gerente: carga de candidatos, votación con validación de votos y resultados con el ganador.

- [`c-los-chimichurris/tema-3-pseudocodigo.pseudo`](c-los-chimichurris/tema-3-pseudocodigo.pseudo): el pseudocódigo.
- [`c-los-chimichurris/tema-3.c`](c-los-chimichurris/tema-3.c): el programa en C.
- [`c-los-chimichurris/informe-lab-c-tema-3.pdf`](c-los-chimichurris/informe-lab-c-tema-3.pdf): el informe que entregamos (enunciado, pseudocódigo y código). También está el [`.docx`](c-los-chimichurris/informe-lab-c-tema-3.docx) original.
- Videos del informe: [video grupal](https://youtu.be/7NXWcJI3-60) · [video extra](https://youtu.be/AJ3MDhPL1wU).

```
gcc tema-3.c -o votacion
```

**Corregido** (marcado con `// corregido`): si en el menú se escribía una letra, o si se terminaba la entrada, el programa repetía el menú para siempre, porque `scanf("%d")` no consume lo que no es un número. Ahora la línea se descarta y se avisa del error, y si la entrada se termina sale como con la opción 3. También: `%29s` para que un nombre largo no desborde el arreglo de 30 caracteres, no se puede votar ni ver el ranking sin cargar candidatos, la lista de candidatos muestra el número de cada uno, y volver a cargarlos reinicia el total de votos.
