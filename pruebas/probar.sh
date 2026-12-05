#!/usr/bin/env bash
# Compila los programas propios en C y Pascal y compara lo que imprimen con los
# resultados esperados de pruebas/esperado/, calculados a mano.
#
# Uso: pruebas/probar.sh            (necesita gcc y fpc; en Ubuntu: apt install gcc fp-compiler)
#
# C se compila con -Wall -Wextra -Werror y con AddressSanitizer y UBSan, así que un
# acceso fuera de un arreglo, una fuga de memoria o un desborde de enteros hacen
# fallar la prueba. Pascal se compila con chequeo de rangos (-Cr) y de desborde (-Co).
set -euo pipefail

RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
ESPERADO="$RAIZ/pruebas/esperado"
BUILD="$(mktemp -d)"
trap 'rm -rf "$BUILD"' EXIT
FALLAS=0

ok() { printf '  ok    %s\n' "$1"; }
falla() { printf '  FALLA %s\n' "$1"; FALLAS=$((FALLAS + 1)); }

# compara NOMBRE ESPERADO OBTENIDO
compara() {
    if diff -u "$2" "$3" > "$BUILD/diff.txt"; then
        ok "$1"
    else
        falla "$1"
        cat "$BUILD/diff.txt"
    fi
}

# contiene NOMBRE ARCHIVO TEXTO
contiene() {
    if grep -qF -- "$3" "$2"; then ok "$1"; else falla "$1 (no aparece: $3)"; fi
}

echo "Compilando C"
for f in "$RAIZ"/07-algoritmos-en-c/*.c "$RAIZ"/05-laboratorios/c-los-chimichurris/tema-3.c; do
    gcc -std=c99 -Wall -Wextra -Werror -g -fsanitize=address,undefined -fno-sanitize-recover=all \
        -o "$BUILD/$(basename "$f" .c)" "$f"
done

echo "Compilando Pascal"
for f in "$RAIZ"/05-laboratorios/pascal/*.pas; do
    fpc -Cr -Co -FE"$BUILD" "$f" > "$BUILD/fpc.log" || { cat "$BUILD/fpc.log"; exit 1; }
done

echo "07-algoritmos-en-c"
"$BUILD/ordenamiento" > "$BUILD/out.txt"
compara "ordenamiento: los tres métodos ordenan igual, con repetidos" "$ESPERADO/ordenamiento.txt" "$BUILD/out.txt"
for v in 35 7 100; do
    "$BUILD/busqueda" "$v" > "$BUILD/out.txt"
    compara "busqueda $v" "$ESPERADO/busqueda-$v.txt" "$BUILD/out.txt"
done
(cd "$RAIZ/07-algoritmos-en-c" && "$BUILD/corte_de_control" ventas.txt) > "$BUILD/out.txt"
compara "corte_de_control: totales por día, país y general" "$ESPERADO/corte_de_control.txt" "$BUILD/out.txt"
"$BUILD/corte_de_control" /dev/null > "$BUILD/out.txt"
contiene "corte_de_control con un archivo vacío" "$BUILD/out.txt" "El archivo está vacío"
if "$BUILD/corte_de_control" "$BUILD/no-existe.txt" > "$BUILD/out.txt"; then
    falla "corte_de_control sin archivo debería terminar con error"
else
    contiene "corte_de_control sin archivo" "$BUILD/out.txt" "No se pudo abrir"
fi
"$BUILD/listas" > "$BUILD/out.txt"
compara "listas: carga, búsqueda y eliminación sin fugas de memoria" "$ESPERADO/listas.txt" "$BUILD/out.txt"

echo "05-laboratorios: C, votación"
# Carga 5 candidatos, vota 2, prueba una letra y un número fuera de rango antes de
# votar 2 de nuevo, vota 4 y sale. Beto tiene 2 votos, Dani 1 y el total es 3.
printf '1\nAna Beto Caro Dani Eva\n2\n2\n2\nx\n9\n2\n2\n4\n3\n' |
    timeout 10 "$BUILD/tema-3" > "$BUILD/out.txt"
contiene "votación: el más votado" "$BUILD/out.txt" "El candidato con más votos fue: Beto con un total de: 2 votos"
contiene "votación: segundo en el ranking" "$BUILD/out.txt" "Dani - Votos: 1"
contiene "votación: total de votos" "$BUILD/out.txt" "Cantidad total de votos registrados: 3"
contiene "votación: una letra no rompe el menú" "$BUILD/out.txt" "Error, eso no es un número"
contiene "votación: candidato inexistente" "$BUILD/out.txt" "Error, el candidato número 9 no existe"
# Antes, si la entrada se terminaba o no era un número, el menú se repetía para siempre.
if printf '2\n' | timeout 10 "$BUILD/tema-3" > "$BUILD/out.txt"; then
    contiene "votación: sin candidatos no deja votar" "$BUILD/out.txt" "Primero cargue los candidatos"
    contiene "votación: termina cuando se acaba la entrada" "$BUILD/out.txt" "No se cargaron candidatos"
else
    falla "votación: no terminó al acabarse la entrada"
fi
printf '1\nA B C D E\n2\n' | timeout 10 "$BUILD/tema-3" > "$BUILD/out.txt" || true
contiene "votación: sin entrada no se registra el voto" "$BUILD/out.txt" "No se registró el voto"
printf '1\n%s B C D E\n3\n' "$(printf 'X%.0s' {1..60})" | timeout 10 "$BUILD/tema-3" > "$BUILD/out.txt"
contiene "votación: un nombre largo no desborda el arreglo" "$BUILD/out.txt" "Votación Finalizada"

echo "05-laboratorios: Pascal"
mkdir "$BUILD/corrida"
cp "$RAIZ/05-laboratorios/pascal/SecuenciaStar.txt" "$BUILD/corrida/"
(cd "$BUILD/corrida" && "$BUILD/tema-1" < /dev/null) > "$BUILD/out.txt"
compara "tema-1: pesos en kg y totales de 2022 por mes" "$ESPERADO/tema-1.txt" "$BUILD/out.txt"
# SustNT guarda solo las sustancias marcadas con N
contiene "tema-1: SustNT tiene Acetona" "$BUILD/corrida/SustNT" "Acetona"
contiene "tema-1: SustNT tiene Benceno" "$BUILD/corrida/SustNT" "Benceno"
if grep -q "Etanol" "$BUILD/corrida/SustNT"; then falla "tema-1: SustNT no debería tener Etanol"; else ok "tema-1: SustNT sin las no marcadas"; fi
# Con fin de línea de Windows (CRLF) tiene que dar lo mismo
mkdir "$BUILD/corrida-crlf"
sed 's/$/\r/' "$RAIZ/05-laboratorios/pascal/SecuenciaStar.txt" > "$BUILD/corrida-crlf/SecuenciaStar.txt"
(cd "$BUILD/corrida-crlf" && "$BUILD/tema-1" < /dev/null) > "$BUILD/out.txt"
compara "tema-1 con fin de línea CRLF" "$ESPERADO/tema-1.txt" "$BUILD/out.txt"
"$BUILD/practica-velocidad-cohete" > "$BUILD/out.txt"
contiene "práctica: velocidad del cohete (500 - 9,81 x 40)" "$BUILD/out.txt" "107.60 m/s"

echo
if [ "$FALLAS" -eq 0 ]; then
    echo "Todas las pruebas pasaron."
else
    echo "$FALLAS prueba(s) fallaron."
    exit 1
fi
