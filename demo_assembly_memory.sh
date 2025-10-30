#!/bin/bash

echo "Demonstração de acesso à memória em assembly x86 e salvamento em arquivo com nome aleatório"
echo "========================================================================================="

echo
echo "O programa em assembly faz o seguinte:"
echo "1. Armazena dados na memória (um buffer)"
echo "2. Lê bytes aleatórios de /dev/urandom"
echo "3. Gera um nome de arquivo aleatório usando os bytes lidos"
echo "4. Salva os dados armazenados em um arquivo com nome aleatório"

echo
echo "Executando o programa assembly..."

# Executar o programa
./memory_access_updated

echo
echo "Arquivos criados com nomes aleatórios:"
ls -la random_*.txt

echo
echo "Conteúdo de um dos arquivos:"
FIRST_FILE=$(ls random_*.txt | head -n 1)
echo "Arquivo: $FIRST_FILE"
cat "$FIRST_FILE"

echo
echo "A demonstração foi concluída com sucesso!"