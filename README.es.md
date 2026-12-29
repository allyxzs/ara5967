# Cronista de Leche y Quesos Artesanales · ARA 5967

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara5967/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5967/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Cronista de Leche y Quesos Artesanales logo">

**Diario de la quesería y la maduración.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Diario de la quesería y la maduración. La demo es offline y determinista: misma entrada, misma salida, siempre.

- Escribe el diario del campo mientras está caliente: lluvia, germinación, cosecha y el arreglo que agradecerás la próxima estación.
- Ordeño limpio, leche fría, maduración paciente: la higiene en cada etapa convierte la leche del día en queso que dura y se vende.
- El progreso es información, no presión: una semana de campo más lenta es un dato para el plan, y la estación marca el ritmo antes que cualquier plazo. Para decisiones de animales, plagas, salud o emergencia, busca un profesional calificado o servicios de emergencia.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; nada sobre tu propiedad, animales, clientes o ti se envía a ningún lugar.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:59670> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinista)

Entradas (ver `exemplo/entrada.json`):

- **Eventos del campo por registrar (tareas de la leche)** = `50.0`
- **Ya registrados** = `12.5`
- **Registrados por semana** = `3.0`
- **Semanas de la retrospectiva** = `9.0`

Salidas:

- **Falta registrar**: `37.5`
- **Necesario por semana**: `4.17`
- **Proyección de registrados**: `39.5`
- **Progreso hasta aquí (%)**: `25.0`

```console
$ ./bin/ara5967 demo
Milk & Artisan Cheese Chronicler
{"agent": "ara5967", "name": "Milk & Artisan Cheese Chronicler", "inputs": [50.0, 12.5, 3.0, 9.0], "result": [37.5, 4.17, 39.5, 25.0]}
$ ./bin/ara5967 calculate 50.0 12.5 3.0 9.0 1
```

![Cifra principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interfaz web trilingüe |
| `GET /api/health` | `{"ok":true,"agent":"ara5967","port":59670}` |
| `GET /api/demo` | Demo determinista en JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tu propiedad, cultivos, animales y notas nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo y no reemplaza a un agrónomo, veterinario o servicios de emergencia, no da recomendación agronómica o veterinaria personalizada y no promete rendimiento ni precio. Manejo animal, plagas, salud y emergencia son solo educativos. Ordeño limpio, leche fría, maduración paciente: la higiene en cada etapa convierte la leche del día en queso que dura y se vende.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinista), la demo, diff del gráfico y build limpio.

## Licencia

MIT © 2026 allyxzs. Parte de la familia ARA (59xx · Campo, Agricultura y Vida Rural).
