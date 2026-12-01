#!/usr/bin/env bash
# Aponta o remote "storage" do DVC para o servidor MinIO do instrutor.
# A configuração fica em .dvc/config.local (não vai para o Git).
#
# Uso: bash scripts/configure_remote.sh <IP_DO_INSTRUTOR> [USUARIO] [SENHA]
# Credenciais padrão = as da oficina (descartáveis).
set -euo pipefail

IP="${1:?Uso: $0 <IP_DO_INSTRUTOR> [USUARIO] [SENHA]}"
USER_NAME="${2:-dvcworkshop}"
PASSWORD="${3:-dvcworkshop123}"

dvc remote modify --local storage endpointurl "http://${IP}:9000"
dvc remote modify --local storage access_key_id "${USER_NAME}"
dvc remote modify --local storage secret_access_key "${PASSWORD}"

echo "Remote 'storage' configurado (apenas em .dvc/config.local):"
dvc remote list
