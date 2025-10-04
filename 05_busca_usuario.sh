#!/bin/bash

LOGIN=$1

if [ -z "$LOGIN" ]; then
  echo "Conforme a questão 05 para funcionar o script precisa que seja indicado um argumento. Por favor Forneça o login de um usuário como argumento."  
  exit 1
fi

LINHA_USUARIO=$(grep "^$LOGIN:" /etc/passwd)

if [ -n "$LINHA_USUARIO" ]; then

  HOME_DIR=$(echo "$LINHA_USUARIO" | cut -d':' -f6)
  SHELL=$(echo "$LINHA_USUARIO" | cut -d':' -f7)
  COMENTARIO=$(echo "$LINHA_USUARIO" | cut -d':' -f5)

  echo "Informações do usuário: '$LOGIN'"
  echo "-----------------------------------"
  echo "Diretório Home: $HOME_DIR"
  echo "Shell Padrão: $SHELL"
  

  if [ -n "$COMENTARIO" ]; then
    echo "Comentário: $COMENTARIO"
  fi
else
  echo "Usuário '$LOGIN' não foi encontrado no sistema."
fi
