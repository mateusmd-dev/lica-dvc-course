"""Gera a v2 do Titanic a partir da v1 (modifica o arquivo no lugar).

Mudanças da v2:
  - Age ausente é preenchida com a mediana;
  - nova coluna FamilySize = SibSp + Parch + 1.

Uso: python instructor/make_v2.py data/titanic.csv
"""

import csv
import statistics
import sys
from pathlib import Path


def main(path: str) -> None:
    csv_path = Path(path)
    with csv_path.open(newline="", encoding="utf-8") as f:
        reader = csv.DictReader(f)
        fieldnames = list(reader.fieldnames or [])
        rows = list(reader)

    if "FamilySize" in fieldnames:
        sys.exit("O arquivo já parece ser a v2 (coluna FamilySize existe).")

    ages = [float(r["Age"]) for r in rows if r["Age"].strip()]
    median_age = statistics.median(ages)

    for row in rows:
        if not row["Age"].strip():
            row["Age"] = f"{median_age:g}"
        row["FamilySize"] = str(int(row["SibSp"]) + int(row["Parch"]) + 1)

    fieldnames.append("FamilySize")
    with csv_path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames, lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)

    print(f"v2 gerada: {len(rows)} linhas, idade mediana = {median_age:g}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(f"Uso: python {sys.argv[0]} <caminho_do_csv>")
    main(sys.argv[1])
