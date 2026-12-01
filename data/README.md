# data/

Esta pasta contém os dados versionados pelo DVC.

- `titanic.csv.dvc`: arquivo de metadados (ponteiro) versionado no **Git**.
- `titanic.csv`: o dado em si, versionado pelo **DVC** (ignorado pelo Git).

Para obter o dado: `dvc pull`.
Se você editar o CSV, registre a mudança com `dvc add data/titanic.csv`.
