#!/bin/bash
# Удаление клиентских модов для серверной сборки
# Паттерны соответствуют именам файлов с любыми версиями

patterns=(
    '^\./Fastquit-.*\.jar$'
    '^\./EuphoriaPatcher-.*\.jar$'
    '^\./better-clouds-.*\.jar$'
    '^\./compact-chat-.*\.jar$'
    '^\./gnetum-.*\.jar$'
    '^\./sodium-neoforge-.*\.jar$'
)

for pattern in "${patterns[@]}"; do
    find . -maxdepth 1 -type f -regextype posix-extended -regex "$pattern" -print -delete
done

echo "Готово. Удалены все совпавшие файлы."