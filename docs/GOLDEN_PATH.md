# Golden path · worked example

Canonical inspect path for DOXA: install or activate a local environment, run doctor, then open the worked example in the UI. Short advantage statement: [ADVANTAGE.md](ADVANTAGE.md). Full checked sequence: [TOUR.md](TOUR.md).

## One-shot helper (prints commands, no model call)

```sh
bash scripts/demo_worked_example.sh
```

## Verified sequence

```sh
python3 -m venv .venv
. .venv/bin/activate
# wheel from latest release, or: pip install -e .
doxa doctor --json --data-dir ./doxa-data
doxa --data-dir ./doxa-data
```

Open **http://127.0.0.1:8000** → **Open worked example**. Trace each scorecard rate to a named criterion and exact passage.

## Boundaries

- Works offline for doctor + local UI once the wheel/deps are installed.
- Large `examples/` / corpus artefacts stay tracked so auditors can replay studies without regenerating them; they are not “product datasets.”
- Hosted [HF Space](https://giuliocc-doxa-lab.static.hf.space/) is a browser corpus audit surface, not a substitute for the local worked example.
