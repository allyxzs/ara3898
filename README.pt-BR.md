# Diário de Ocorrências de Emergência · ARA 3898

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="Diário de Ocorrências de Emergência logo">

**Diário local de barreiras e conquistas em emergência acessível com linha do tempo.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Diário local de barreiras e conquistas em emergência acessível com linha do tempo. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Barreira registrada com data e lugar é evidência em que uma equipe pode agir.
- Conquistas também importam no diário: mostram quais adaptações funcionaram.
- Seu diário fica nesta máquina: exporte só o que você escolher compartilhar.
- Procure barreiras repetidas: padrões apontam a correção de maior valor.

![Print da interface](assets/print.png)

## Como rodar

Você precisa do [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:38980> — EN by default, PT/ES in the selector (preference saved).

## Exemplo real (demo determinística)

Entradas (see `exemplo/entrada.json`):

- **Registros no diário** = `51.0`
- **Barreiras registradas** = `8.0`
- **Conquistas registradas** = `19.0`
- **Dias cobertos** = `30.0`

Saídas:

- **Parcela de barreiras nos registros (%)**: `15.69`
- **Parcela de conquistas nos registros (%)**: `37.25`
- **Registros por dia**: `1.7`
- **Saldo conquistas menos barreiras**: `11.0`

```console
$ ./bin/ara3898 demo
Emergency Events Diary
{"agent": "ara3898", "name": "Emergency Events Diary", "inputs": [51.0, 8.0, 19.0, 30.0], "result": [15.69, 37.25, 1.7, 11.0]}
$ ./bin/ara3898 calculate 51.0 8.0 19.0 30.0 3
```

![Figura principal por variante](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3898","port":38980}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e no `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seus números nunca saem desta máquina.

## Limites honestos

Auxílio de planejamento e prática, não auditoria profissional de acessibilidade nem aconselhamento de saúde: cada número é digitado por você, a demo é determinística offline e nenhuma tecnologia assistiva, leitor de tela, legendagem ou serviço de Libras roda dentro deste agente. Acessibilidade real se verifica com pessoas com deficiência usando a própria tecnologia; deveres legais (por exemplo alegações de conformidade WCAG ou a lei local de acessibilidade) pedem profissionais qualificados e fontes oficiais.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo, variante, validação, página trilíngue, exemplo de acessibilidade - skip link, foco visível, aria-live, movimento reduzido, textos alternativos - READMEs linkados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Part of the ARA family (38xx · Accessibility, Inclusion & Independent Living).
