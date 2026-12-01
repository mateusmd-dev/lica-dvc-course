# Minicurso de DVC

Minicurso introdutório de [DVC](https://dvc.org). O dataset já está publicado em
um remote (servidor MinIO na máquina do instrutor), então ninguém precisa
baixá-lo da internet.

## O que será praticado

`dvc add` · `dvc push` · `dvc pull` · `dvc status` · `dvc diff` · `dvc checkout`
· cache local · arquivos `.dvc`

Fora do escopo: pipelines (`dvc.yaml`) e experimentos.

## Como funciona

```
 Git (código + ponteiros .dvc)          Remote MinIO (dados)
 ┌──────────────────────────┐           ┌──────────────────────┐
 │ data/titanic.csv.dvc     │ ── md5 ─▶ │ s3://dvc-titanic/... │
 └──────────────────────────┘           └──────────────────────┘
        ▲ git clone/checkout                  ▲ dvc push / pull
        └──────────── participante ───────────┘
```

Histórico de dados no repositório:

| Tag  | Conteúdo                                              |
|------|-------------------------------------------------------|
| `v1` | Titanic original                                      |
| `v2` | `Age` ausente preenchida (mediana) + coluna `FamilySize` (`main` aponta para cá) |

## Estrutura

```
dvc-titanic-practice/
├── README.md
├── requirements.txt          # dvc[s3]
├── .gitignore
├── .dvcignore
├── .dvc/
│   ├── config                # remote "storage" (URL do bucket)
│   └── .gitignore            # config.local e cache ficam fora do Git
├── data/
│   └── README.md             # titanic.csv.dvc surge após o setup do instrutor
├── docs/
│   └── roteiro.md            # passo a passo dos participantes
├── scripts/
│   └── configure_remote.sh   # aponta o DVC para o IP do instrutor
└── instructor/
    ├── README.md             # checklist do instrutor
    ├── docker-compose.yml    # MinIO + criação do bucket
    ├── setup_dataset.sh      # baixa o Titanic, cria v1/v2, tags e dvc push
    └── make_v2.py            # transformação v1 → v2
```

## Início rápido

```bash
git clone <URL_DO_REPO> && cd dvc-titanic-practice
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
bash scripts/configure_remote.sh <IP_DO_INSTRUTOR>
dvc pull
```
