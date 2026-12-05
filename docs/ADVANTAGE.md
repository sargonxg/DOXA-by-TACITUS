# Advantage: framing and evidence you can reopen

DOXA’s inspectable value is **criterion-linked framing and prejudice readings**
with exact passages, denominators and exportable evidence — not a single
“bias score” for a person or outlet.

## What stays inspectable

| Layer | What you can reopen |
| --- | --- |
| Criterion | Named lens / framework with an observable inclusion rule |
| Passage | Exact wording or caption time retained with the finding |
| Coverage | Matches, non-matches, uncertain readings and incomplete sources |
| Export | PDF, HTML, workbook, JSONL or JSON-LD graph of the same saved result |

A generic summarizer collapses those into prose. DOXA keeps the rate, the
source span and the unresolved checks separate so another reviewer can
challenge the reading without trusting a black box.

## First inspectable path

Offline helper (venv-aware doctor messaging + exact open commands; no model call):

```sh
bash scripts/demo_worked_example.sh
```

1. Start locally (wheel or editable install — see [TOUR.md](TOUR.md)).
2. Run `doxa doctor --json --data-dir ./doxa-data` before analyzing your own files.
3. Open **http://127.0.0.1:8000** and select **Open worked example**.

No model download is required to inspect the worked scorecard. Ollama / laptop
presets come later, after the doctor reports a ready local profile.

## Non-claims

- Worked labels teach the interface; they are not independent gold labels for
  every prejudice or framing task.
- Lexical or encoder screens do not establish a whole-document political ruling.
- Hosted browser demos and the installed workbench are separate distributions;
  verify the path you actually opened.

## Why large examples/ corpus artefacts stay tracked

The `examples/` tree (~150+ MiB) holds recorded scorecards, workbooks and snapshot artefacts so an auditor can reopen a worked study without regenerating corpora. They are **fixture evidence**, not product datasets and not a claim that every study is production-ready. Do not delete them in portfolio hygiene passes.
