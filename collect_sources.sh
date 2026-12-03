#!/usr/bin/env bash

set -euo pipefail

# Запускать из корневого каталога проекта.
OUTPUT="${1:-project_dump.txt}"

# Получаем абсолютный путь выходного файла,
# чтобы случайно не прочитать его при обходе.
OUTPUT_ABS="$(realpath -m "$OUTPUT")"

# Проверяем наличие структуры проекта.
if [[ ! -f "CMakeLists.txt" ]]; then
    echo "Ошибка: запустите скрипт из корня проекта."
    exit 1
fi

# Очищаем или создаём результирующий файл.
: > "$OUTPUT"

# Обходим только файлы, указанные в structure.txt.
find CMakeLists.txt client common server tests \
    -type f -print0 |
    sort -z |
    while IFS= read -r -d '' FILE; do

        FILE_ABS="$(realpath -m "$FILE")"

        # Не включаем результирующий файл в самого себя.
        [[ "$FILE_ABS" == "$OUTPUT_ABS" ]] && continue

        {
            echo
            #echo "============================================================"
            #echo "FILE: $FILE"
            #echo "============================================================"
            echo "==> $FILE <=="
            echo
#==> $FILE <==
            head -n 12000 "$FILE"

            echo
        } >> "$OUTPUT"

    done

echo "Готово! Результат сохранён в: $OUTPUT"
