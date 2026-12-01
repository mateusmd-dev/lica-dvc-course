# Roteiro da prática

Você vai precisar de: Git, Python 3.9+ e, do instrutor, a `<URL_DO_REPO>` e o
`<IP_DO_INSTRUTOR>`. No Windows, use o Git Bash.

## 1. Clonar e preparar o ambiente

```bash
git clone <URL_DO_REPO> dvc-titanic-practice
cd dvc-titanic-practice
python -m venv .venv
source .venv/bin/activate          # Windows (Git Bash): source .venv/Scripts/activate
pip install -r requirements.txt
dvc --version
git switch -c pratica-<seu_nome>
```

## 2. Conectar ao remote

```bash
bash scripts/configure_remote.sh <IP_DO_INSTRUTOR>
dvc remote list
cat .dvc/config
cat .dvc/config.local
```

**Observe:** a URL do bucket está em `.dvc/config` (vai para o Git); endereço e
credenciais estão em `.dvc/config.local` (não vão).

## 3. Baixar os dados

```bash
ls data/
cat data/titanic.csv.dvc           # ponteiro: md5, tamanho, caminho
dvc status                         # o dado ainda não está no cache
dvc pull
head -3 data/titanic.csv
dvc status                         # tudo em dia
cat .gitignore                     # o CSV é ignorado pelo Git
find .dvc/cache -type f            # o cache local, endereçado por hash
```

## 4. Viajar entre versões

```bash
dvc diff v1 v2                     # o que mudou entre as versões
git checkout v1
dvc checkout                       # falha: a v1 ainda não está no seu cache local
dvc pull                           # busca a v1 no remote e atualiza o CSV
head -1 data/titanic.csv           # sem a coluna FamilySize
git switch -                       # volta para sua branch (v2)
dvc checkout                       # funciona: a v2 já está no cache, sem rede
head -1 data/titanic.csv           # com FamilySize
```

> [!tip]
> Regra de ouro: `git checkout` troca os ponteiros; `dvc checkout` troca os
> dados a partir do cache local; `dvc pull` = buscar no remote + `dvc checkout`.

## 5. Criar a sua versão (v3)

Reduza o dataset às 500 primeiras linhas (ou edite como preferir):

```bash
head -n 501 data/titanic.csv > data/titanic_small.csv
mv data/titanic_small.csv data/titanic.csv

dvc status                         # DVC detectou a mudança
git status                         # e o Git? Só enxerga o ponteiro
dvc add data/titanic.csv
git status
git add data/titanic.csv.dvc
git commit -m "data: Titanic v3 (500 primeiras linhas)"
git tag v3-<seu_nome>
dvc push
```

## 6. Validar como se fosse outro colega

```bash
cd ..
git clone dvc-titanic-practice verificacao
cd verificacao
git switch pratica-<seu_nome>
dvc pull                           # falha? falta configurar o remote (config.local não é clonado)
bash scripts/configure_remote.sh <IP_DO_INSTRUTOR>
dvc pull
wc -l data/titanic.csv             # deve refletir a sua v3
```

## 7. Desafios opcionais

1. Apague o cache e o CSV (`rm -rf .dvc/cache data/titanic.csv`) e recupere tudo
   com `dvc pull`.
2. Compare os hashes de cada versão: `git show v1:data/titanic.csv.dvc` e
   `git show v2:data/titanic.csv.dvc`.
3. Descubra o que `dvc status -c` mostra e quando isso é útil.
4. Discussão: dois participantes fazem `dvc push` de conteúdos diferentes. Há
   conflito? Por quê?
