# DOXA · Verified local tour

Commands below were checked in this environment against the source checkout. Prefer `127.0.0.1` over `localhost` so the browser matches the CLI default bind address.

Inspectable framing/evidence advantage: [ADVANTAGE.md](ADVANTAGE.md). First UI action after start: **Open worked example**.

Offline helper (prints doctor status and the exact open commands; no network model call):

```sh
bash scripts/demo_worked_example.sh
```

## 1) Editable install

```sh
python3 -m venv .venv
. .venv/bin/activate
python -m pip install -U pip
python -m pip install -e '.[dev]'
```

## 2) Build the browser UI (source checkout)

```sh
npm --prefix frontend ci
npm --prefix frontend run build
```

Published wheels already ship a compiled UI; skip this step when using a release wheel.

## 3) Configuration check

```sh
doxa doctor --json --data-dir ./doxa-data
```

## 4) Start the local workbench

```sh
doxa --data-dir ./doxa-data
```

Open **http://127.0.0.1:8000** and select **Open worked example**.

## 5) Repository verification

```sh
python scripts/verify_repository.py
pytest -q
```

When a full pytest run is too heavy, run a focused subset such as `pytest -q tests/test_local_v06.py tests/test_workspace.py` plus `python scripts/verify_repository.py`.

## Related guides

- [Advantage: framing/evidence inspectability](ADVANTAGE.md)
- [Demo: doctor + worked example commands](../scripts/demo_worked_example.sh)
- [Start locally](../README.md#start-locally)
- [Deployment and PDF dependencies](deployment.md)
- [8 GB local profile and doctor](local-v06.md)
- [Workbench reference](workbench-reference.md)
