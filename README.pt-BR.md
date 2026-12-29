# Curador de Mobilidade a Pé e de Bicicleta · ARA 6095

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6095/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6095/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Curador de Mobilidade a Pé e de Bicicleta logo">

**Registro de bicicletários e oficinas de bike.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Registro de bicicletários e oficinas de bike. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Um bom bicicletário prende o quadro, não só a roda: suportes em U invertido vencem os de prender roda sempre.
- Registre a oficina que consertou seu pneu na hora de fechar: horário, gentileza e bomba na porta são dados que valem guardar.
- Anote cobertura e iluminação de cada bicicletário: o que fica sob a marquise perto da guarita vence nas noites de chuva.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; seu registro nunca sai desta máquina.

![Screenshot](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:60950> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Bicicletários e oficinas a registrar** = `56.0`
- **Já registrados** = `21.0`
- **Registrados por semana** = `3.0`
- **Semanas de registro** = `9.0`

Saídas:

- **Falta registrar**: `35.0`
- **Necessário por semana**: `3.89`
- **Projeção de registrados**: `48.0`
- **Progresso até aqui (%)**: `37.5`

```console
$ ./bin/ara6095 demo
Walking & Cycling Mobility Curator
{"agent":"ara6095","name":"Walking & Cycling Mobility Curator","inputs":[56.0,21.0,3.0,9.0],"result":[35.0,3.89,48.0,37.5]}
$ ./bin/ara6095 calculate 56.0 21.0 3.0 9.0 1
```

![Número principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | UI web trilíngue |
| `GET /api/health` | `{"ok":true,"agent":"ara6095","port":60950}` |
| `GET /api/demo` | Demo determinística em JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → JSON de resultado |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seus vizinhos, sua casa e suas notas nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho e nenhum dado de vizinhos ou da sua casa é enviado a lugar nenhum. Não substitui profissional habilitado nem serviços de emergência e não dá recomendação personalizada de saúde ou segurança. Saúde e emergência são só educativos: em emergência, ligue para os serviços de emergência. Registre a oficina que consertou seu pneu na hora de fechar: horário, gentileza e bomba na porta são dados que valem guardar.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs linkados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Part of the ARA family (60xx · Neighborhood, City & Urban Life).
