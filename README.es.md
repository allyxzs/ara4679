# Curador de Robótica Educativa · ARA 4679

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara4679/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4679/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Curador de Robótica Educativa logo">

**Curador de robótica educativa con selección comentada, criterios, rankings personales y recomendaciones locales.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Curador de robótica educativa con selección comentada, criterios, rankings personales y recomendaciones locales. La demo es offline y determinista: misma entrada, misma salida, siempre.

- Clasifica por el banco que realmente tienes: piezas a mano, minutos y práctica vencen a cualquier top diez global.
- En clase, el robot es la excusa y el pensamiento es la lección: predecir, ejecutar, observar, siempre a batería y con supervisión.
- El progreso es información, no presión: una semana más lenta es un dato para el plan, y la revisión de seguridad va antes que la prisa en el banco.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; nada sobre tus proyectos o ti se envía a ningún lugar.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:46790> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinista)

Entradas (ver `exemplo/entrada.json`):

- **Elementos por clasificar (robots de aula)** = `40.0`
- **Ya clasificados** = `10.0`
- **Clasificados por semana** = `2.0`
- **Semanas de curaduría** = `6.0`

Salidas:

- **Falta clasificar**: `30.0`
- **Necesario por semana**: `5.0`
- **Proyección de clasificados**: `22.0`
- **Progreso hasta aquí (%)**: `25.0`

```console
$ ./bin/ara4679 demo
Educational Robotics Curator
{"agent": "ara4679", "name": "Educational Robotics Curator", "inputs": [40.0, 10.0, 2.0, 6.0], "result": [30.0, 5.0, 22.0, 25.0]}
$ ./bin/ara4679 calculate 40.0 10.0 2.0 6.0 1
```

![Cifra principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interfaz web trilingüe |
| `GET /api/health` | `{"ok":true,"agent":"ara4679","port":46790}` |
| `GET /api/demo` | Demo determinista en JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus datos maker nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: electrónica solo de bajo voltaje (batería y USB), sin cuentas y sin rastreo. Nunca trabajes en la red eléctrica del hogar: eso es trabajo de un profesional habilitado, y volar drones sigue las reglas locales. En clase, el robot es la excusa y el pensamiento es la lección: predecir, ejecutar, observar, siempre a batería y con supervisión.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinista), la demo, diff del gráfico y build limpio.

## Licencia

MIT © 2026 allyxzs. Parte de la familia ARA (46xx · Robótica, Electrónica y Cultura Maker).
