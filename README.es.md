# Curador de Movilidad a Pie y en Bicicleta · ARA 6095

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6095/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6095/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Curador de Movilidad a Pie y en Bicicleta logo">

**Registro de bicicleteros y talleres de bicicletas.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Registro de bicicleteros y talleres de bicicletas. La demo es offline y determinística: misma entrada, misma salida, siempre.

- Un buen bicicletero sujeta el cuadro, no solo la rueda: los soportes en U invertida vencen siempre a los de sujetar la rueda.
- Registra el taller que reparó tu pinchazo a la hora de cerrar: horario, amabilidad y una bomba en la puerta son datos que vale guardar.
- Anota cobertura e iluminación de cada bicicletero: el que está bajo la marquesina cerca de la caseta gana en noches de lluvia.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; tu registro nunca sale de esta máquina.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:60950> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinística)

Entradas (ver `exemplo/entrada.json`):

- **Bicicleteros y talleres por registrar** = `56.0`
- **Ya registrados** = `21.0`
- **Registrados por semana** = `3.0`
- **Semanas de registro** = `9.0`

Salidas:

- **Falta registrar**: `35.0`
- **Necesario por semana**: `3.89`
- **Proyección de registrados**: `48.0`
- **Progreso hasta aquí (%)**: `37.5`

```console
$ ./bin/ara6095 demo
Walking & Cycling Mobility Curator
{"agent":"ara6095","name":"Walking & Cycling Mobility Curator","inputs":[56.0,21.0,3.0,9.0],"result":[35.0,3.89,48.0,37.5]}
$ ./bin/ara6095 calculate 56.0 21.0 3.0 9.0 1
```

![Cifra principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | UI web trilingüe |
| `GET /api/health` | `{"ok":true,"agent":"ara6095","port":60950}` |
| `GET /api/demo` | Demo determinística en JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → JSON de resultado |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus vecinos, tu casa y tus notas nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo y ningún dato de vecinos o de tu casa se envía a ningún lugar. No reemplaza a un profesional calificado ni a los servicios de emergencia y no da recomendación personalizada de salud o seguridad. Salud y emergencia son solo educativos: en una emergencia, llama a los servicios de emergencia. Registra el taller que reparó tu pinchazo a la hora de cerrar: horario, amabilidad y una bomba en la puerta son datos que vale guardar.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinístico), la demo, diff del gráfico y compilación limpia.

## Licencia

MIT © 2026 allyxzs. Part of the ARA family (60xx · Neighborhood, City & Urban Life).
