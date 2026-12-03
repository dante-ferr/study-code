#!/usr/bin/env bash
# Observa o exercicio atual e, quando "make test" passar, avanca para o
# proximo automaticamente (estilo `rustlings watch`).
#
# Importante: bash le um script interpretado aos poucos, direto do arquivo,
# enquanto executa. Se o CONTEUDO DESTE ARQUIVO mudar enquanto o processo
# esta rodando (por exemplo, alguem editando watch.sh), a leitura pode
# desincronizar e o processo passa a executar lixo — o que pode ate
# corromper o terminal. Por isso este script se auto-reinicia (via `exec`)
# sempre que detecta que o proprio arquivo mudou, em vez de continuar
# rodando com o conteudo antigo. NAO edite este arquivo enquanto ele esta
# rodando sem saber disso.
set -uo pipefail
SCRIPT_PATH=$(readlink -f "$0")
cd "$(dirname "$SCRIPT_PATH")"

self_hash() {
    md5sum "$SCRIPT_PATH" | cut -d' ' -f1
}
SELF_HASH=$(self_hash)

PROGRESS_FILE=.progress

# lista os exercicios (diretorios numerados que ja tem Makefile), em ordem
list_exercises() {
    for d in */; do d="${d%/}"; [[ -f "$d/Makefile" ]] && echo "$d"; done | sort
}

idx=0
[[ -f "$PROGRESS_FILE" ]] && idx=$(cat "$PROGRESS_FILE")

hash_of() {
    find "$1" -type f \( -name '*.l' -o -name '*.y' -o -name '*.c' -o -name '*.h' \) \
        -exec md5sum {} + 2>/dev/null | sort | md5sum
}

waiting_message_shown=0

while true; do
    if [[ "$(self_hash)" != "$SELF_HASH" ]]; then
        echo ""
        echo "watch.sh mudou no disco — reiniciando para evitar execucao inconsistente..."
        sleep 0.3
        exec "$SCRIPT_PATH"
    fi

    mapfile -t EXERCISES < <(list_exercises)

    if [[ ${#EXERCISES[@]} -eq 0 ]]; then
        sleep 2
        continue
    fi

    if (( idx >= ${#EXERCISES[@]} )); then
        if (( waiting_message_shown == 0 )); then
            printf '\033[3J\033[2J\033[H'
            echo "Todos os exercicios disponiveis foram concluidos! :)"
            echo "Aguardando o proximo exercicio aparecer (ou Ctrl+C para sair)..."
            waiting_message_shown=1
        fi
        sleep 2
        continue
    fi
    waiting_message_shown=0

    dir="${EXERCISES[$idx]}"
    last_hash=""

    while true; do
        if [[ "$(self_hash)" != "$SELF_HASH" ]]; then
            echo ""
            echo "watch.sh mudou no disco — reiniciando para evitar execucao inconsistente..."
            sleep 0.3
            exec "$SCRIPT_PATH"
        fi

        current_hash=$(hash_of "$dir")
        if [[ "$current_hash" != "$last_hash" ]]; then
            last_hash="$current_hash"
            printf '\033[3J\033[2J\033[H'
            echo "==> exercicio atual: $dir"
            echo ""
            if make -C "$dir" test; then
                echo ""
                echo "PASSOU: $dir"
                idx=$((idx + 1))
                echo "$idx" > "$PROGRESS_FILE"
                sleep 1.5
                break
            else
                echo ""
                echo "Ainda falhando em '$dir' — edite e salve, eu re-testo automaticamente."
            fi
        fi
        sleep 1
    done
done
