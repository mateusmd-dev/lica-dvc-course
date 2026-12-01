# Checklist do instrutor

Requisitos na sua máquina: Docker (com Compose), Git, Python 3.9+.

## Antes da aula

1. **Subir o MinIO**
   ```bash
   cd instructor
   docker compose up -d
   docker compose logs createbucket     # deve confirmar a criação do bucket dvc-titanic
   cd ..
   ```

   Credenciais padrão: `dvcworkshop` / `dvcworkshop123`. Para trocar, defina
   `MINIO_USER` e `MINIO_PASSWORD` antes do `docker compose up` e repasse aos
   participantes (`scripts/configure_remote.sh <IP> <USUARIO> <SENHA>`).

2. **Descobrir o IP e liberar a porta 9000** no firewall (somente a rede da aula).
   - Linux: `hostname -I` · macOS: `ipconfig getifaddr en0` · Windows: `ipconfig`

3. **Criar o repositório e popular o remote**
   ```bash
   git init -b main
   python -m venv .venv && source .venv/bin/activate
   pip install -r requirements.txt
   git add . && git commit -m "chore: layout inicial"
   bash instructor/setup_dataset.sh <SEU_IP>      # baixa, cria v1/v2, tags e dvc push
   git remote add origin <URL_DO_GIT_DA_INSTITUICAO>
   git push -u origin main --follow-tags
   ```

4. **Testar com um clone limpo** (outra pasta, ou melhor, outra máquina da rede):
   siga as seções 1 a 4 de [`docs/roteiro.md`](../docs/roteiro.md).

## Durante a aula

- Console web do MinIO (opcional): `http://localhost:9001`.
- O `dvc push` dos participantes é seguro: os objetos são endereçados por hash,
  então versões diferentes não se sobrescrevem.

## Depois da aula

```bash
cd instructor
docker compose down
rm -rf minio-data        # remove os dados publicados
```
Fecha também a porta 9000 no firewall.
