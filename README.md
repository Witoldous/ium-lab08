# IUM – Lab 6: ciągła integracja (GitHub Actions)

[![CI](https://github.com/Witoldous/ium-lab06/actions/workflows/ci.yml/badge.svg)](https://github.com/Witoldous/ium-lab06/actions/workflows/ci.yml)

Odznaka pokazuje wynik ostatniego przebiegu workflow na gałęzi `main` (kliknięcie otwiera historię przebiegów).

Pipeline ML z lab. 5 (zbiór wine, `StandardScaler` + `LogisticRegression`) uruchamiany automatycznie
przy każdym pushu do `main` i przy każdym pull requeście.

```
.github/workflows/ci.yml   # workflow CI
Dockerfile                 # obraz z lab. 5 (python:3.11-slim + zależności z requirements.txt)
src/                       # data_prep.py, train.py, evaluate.py, pipeline.py
tests/                     # testy pytest
```

Przebieg workflow:

1. **Obraz Docker z lab. 5** – budowanie obrazu z `Dockerfile` (cache warstw z zależnościami,
   klucz z hasha `requirements.txt`) i publikacja w GHCR.
2. **Testy i trening w kontenerze** – job w kontenerze z tym obrazem: `pytest` → przygotowanie
   danych → trening (sekret `API_KEY`) → ewaluacja → `model.pkl` jako artefakt `model`.

Wytrenowany model można pobrać z zakładki *Actions* (sekcja *Artifacts* przebiegu).

Lokalnie (jak w lab. 5):

```bash
docker compose up --build
docker compose run --rm --no-deps train pytest -q
```
