# Walking & Cycling Mobility Curator · ARA 6095

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6095/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6095/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Walking & Cycling Mobility Curator logo">

**Registry of bike racks and bike repair shops.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Registry of bike racks and bike repair shops. The demo is offline and deterministic: same input, same output, every time.

- A good rack holds the frame, not just the wheel: inverted-U racks beat wheel-bender slots every time.
- Register the shop that fixed your flat at closing time: hours, kindness and a pump by the door are data worth keeping.
- Note cover and lighting for every rack: the one under the awning by the guard booth wins on rainy nights.
- Everything stays on this device: export a local JSON backup you control; your registry never leaves this machine.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:60950> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Racks and shops to register** = `56.0`
- **Already registered** = `21.0`
- **Registered per week** = `3.0`
- **Weeks of registering** = `9.0`

Outputs:

- **Still to register**: `35.0`
- **Needed per week**: `3.89`
- **Projected registered**: `48.0`
- **Progress so far (%)**: `37.5`

```console
$ ./bin/ara6095 demo
Walking & Cycling Mobility Curator
{"agent":"ara6095","name":"Walking & Cycling Mobility Curator","inputs":[56.0,21.0,3.0,9.0],"result":[35.0,3.89,48.0,37.5]}
$ ./bin/ara6095 calculate 56.0 21.0 3.0 9.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara6095","port":60950}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your neighbors, home and notes never leave this machine; export and import are local JSON files you control.

## Honest limits

Educational, local-first tool: no accounts, no tracking, nothing leaves this device; no data about neighbors or your home is sent anywhere. It does not replace a qualified professional or emergency services and gives no personalized health or safety recommendation. Health and emergencies are educational only: in an emergency, call the emergency services. Register the shop that fixed your flat at closing time: hours, kindness and a pump by the door are data worth keeping.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked case, pace factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (60xx · Neighborhood, City & Urban Life).
