#!/usr/bin/env bash
# Prepara o histórico de dados da prática (rodar UMA vez, pelo instrutor,
# dentro do clone do repositório, com o MinIO já no ar).
#
# Uso: bash instructor/setup_dataset.sh <IP_DESTA_MAQUINA>
set -euo pipefail

IP="${1:?Uso: $0 <IP_DESTA_MAQUINA>}"
URL="https://raw.githubusercontent.com/datasciencedojo/datasets/master/titanic.csv"

# 1) Aponta o DVC para o MinIO (fica só em .dvc/config.local)
bash scripts/configure_remote.sh "$IP" "${MINIO_USER:-dvcworkshop}" "${MINIO_PASSWORD:-dvcworkshop123}"

# 2) v1: dataset original
curl -fL -o data/titanic.csv "$URL"
dvc add data/titanic.csv
git add data/titanic.csv.dvc
git commit -m "data: Titanic v1 (original)"
git tag -f v1

# 3) v2: Age imputada + coluna FamilySize
python instructor/make_v2.py data/titanic.csv
dvc add data/titanic.csv
git add data/titanic.csv.dvc
git commit -m "data: Titanic v2 (Age imputada + FamilySize)"
git tag -f v2

# 4) Envia TODAS as versões com tag (v1 e v2) ao remote.
#    Um "dvc push" simples enviaria apenas a versão atual (v2).
dvc push --all-tags -v

echo
echo "Pronto. Agora publique o repositório (git push --follow-tags) e teste com um clone limpo."
