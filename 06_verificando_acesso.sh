#!/bin/bash

CAMINHO=$1

if [ -z "$CAMINHO" ]; then
  echo "Erro: Por favor, forneça o nome de um arquivo ou diretório como argumento."
  exit 1
fi


if [ -d "$CAMINHO" ]; then
  echo "$CAMINHO existe e é um diretório."
elif [ -f "$CAMINHO" ]; then
  echo "$CAMINHO existe e é um arquivo."
else
  echo "$CAMINHO não foi encontrado."
  exit 0 
fi

if [ -r "$CAMINHO" ]; then
  echo "Permissão de leitura: sim"
else
  echo "Permissão de leitura: não"
fi

if [ -w "$CAMINHO" ]; then
  echo "Permissão de escrita: sim"
else
  echo "Permissão de escrita: não"
fi

if [ -x "$CAMINHO" ]; then
  echo "Permissão de execução: sim"
else
  echo "Permissão de execução: não"
fi
