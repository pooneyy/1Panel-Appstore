#!/bin/bash

set -euo pipefail

ENV_FILE="./.env"
KEY_NAME="AUTHENTICATION_SECRET_KEY"

if [[ ! -f "$ENV_FILE" ]]; then
  echo ".env 文件不存在"
  exit 0
fi

if grep -qE "^${KEY_NAME}=.+" "$ENV_FILE"; then
  echo "${KEY_NAME} 已存在"
else
  SECRET_KEY="$(od -An -tx1 -N32 /dev/urandom | tr -d ' \n')"
  if grep -q "^${KEY_NAME}=" "$ENV_FILE"; then
    sed -i "s|^${KEY_NAME}=.*|${KEY_NAME}=${SECRET_KEY}|" "$ENV_FILE"
  else
    if [[ -s "$ENV_FILE" ]] && [[ -n "$(tail -c 1 "$ENV_FILE")" ]]; then
      echo "" >> "$ENV_FILE"
    fi
    echo "${KEY_NAME}=${SECRET_KEY}" >> "$ENV_FILE"
  fi
  echo "已添加 ${KEY_NAME}"
fi
