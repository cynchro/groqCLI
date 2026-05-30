# groq

<a href="https://github.com/cynchro/groqCLI"><img src="https://img.shields.io/github/stars/cynchro/groqCLI?style=social" alt="GitHub stars"/></a>
<a href="https://pypi.org/project/groq-builder/"><img src="https://img.shields.io/pypi/v/groq-builder" alt="PyPI version"/></a>
<a href="https://pypi.org/project/groq-builder/"><img src="https://img.shields.io/pypi/dm/groq-builder" alt="PyPI downloads"/></a>

CLI/REPL para generar proyectos completos usando la API de Groq. Le das una descripción en lenguaje natural y genera los archivos, los evalúa, y aprende de cada ejecución para mejorar las siguientes.

Powered by **llama-3.3-70b-versatile** via [Groq](https://groq.com) — una de las inferencias más rápidas disponibles.

Hecho con ❤️ por [Cynchro Labs](https://www.cynchrolabs.com.ar)

---

## Instalación

### PyPI

```bash
pip install groq-builder
```

### Linux / macOS

```bash
git clone https://github.com/cynchro/groqCLI.git
cd groqCLI
bash install.sh
```

### Configuración de la API key

La primera vez que ejecutes `groq` te pedirá la API key y la guardará automáticamente. Obtené la tuya gratis en [console.groq.com/keys](https://console.groq.com/keys).

Para cambiarla más adelante:

```bash
groq config set-key
```

O con una variable de entorno (tiene prioridad sobre el archivo de config):

```bash
# Linux/macOS
export GROQ_API_KEY=tu_key_aqui

# Windows PowerShell
$env:GROQ_API_KEY = "tu_key_aqui"

# Windows (permanente)
setx GROQ_API_KEY "tu_key_aqui"
```

---

## Uso

### REPL interactivo

```bash
groq
```

Abre un REPL con autocompletado e historial. Desde ahí podés usar todos los comandos.

### Modo directo (scripting)

Todos los comandos también funcionan directamente desde la terminal:

```bash
groq build "API REST en FastAPI con autenticación JWT"
groq ask "cómo funciona Redis?"
groq doctor
```

---

## Comandos

### `build` — Genera un proyecto

```bash
groq build "descripción del proyecto"
groq build -t tarea.txt                        # carga la descripción desde un archivo
groq build "app Flask con SQLite" -f            # corrige automáticamente si falla
groq build "landing page en HTML/CSS" -o ~/dir # especifica directorio de salida
```

Cada `build` ejecuta 5 fases:

1. **Planificación** — diseña la arquitectura usando experiencias previas similares
2. **Generación** — escribe el código completo
3. **Escritura** — guarda los archivos en disco
4. **Evaluación** — revisa si el resultado cumple con la tarea
5. **Aprendizaje** — guarda la experiencia para informar builds futuros

Si la evaluación falla, `groq` te pregunta si querés corregirlo (o usá `-f` para que lo haga sin preguntar).

---

### `ask` — Conversación con el modelo

```bash
groq ask "cómo funciona Redis?"
```

Dentro del REPL, `ask` inicia una conversación. El prompt cambia a `chat ❯` y podés seguir preguntando sin repetir el comando:

```
groq ❯ ask qué es Redis?
...respuesta...

chat ❯ es necesario dockerizarlo?    ← continúa el hilo automáticamente
...respuesta contextual...

chat ❯ reset                         ← reinicia la conversación
```

Cuando la conversación se acerca al límite de contexto del modelo, `groq` la compacta automáticamente:

```
⚡ Compactando conversación…
```

#### Persistencia de conversación

El historial del chat **sobrevive al cierre del REPL**. Si cerrás la terminal, cortás la luz o reiniciás la computadora, la próxima vez que abras `groq` el hilo se restaura automáticamente:

```
groq ❯ ask explícame el patrón repository en Python
...

chat ❯ [cerrás la terminal]

$ groq
  💬 Conversación anterior restaurada (1 mensaje). Escribí 'reset' para limpiarla.

chat ❯ y cómo lo teseo?    ← sigue el hilo
```

El historial se guarda en `.groq/chat_history.json` si estás dentro de un proyecto, o en `~/.config/groq/chat_history.json` como fallback global.

---

### `update` — Modifica un proyecto existente

```bash
groq update "agregá autenticación JWT"
```

Modifica los archivos del proyecto en el directorio actual sin tener que regenerarlo desde cero.

---

### `fix` — Corrige errores del proyecto actual

```bash
groq fix
```

Usa el contexto guardado en `.groq/` para corregir el proyecto sin necesidad de volver a describir la tarea.

---

### `show` — Muestra el contexto del proyecto actual

```bash
groq show
```

Muestra la tarea original, el modelo usado, el plan, los archivos generados y el resultado de la evaluación.

---

### `serve` — Servidor web para usar groq desde el celular

```bash
groq serve              # HTTP básico
groq serve --https      # HTTPS + instalable como app
groq serve --port 9000 --https
```

Levanta una interfaz web accesible desde cualquier dispositivo en la red local.

#### Recomendación: usá Tailscale para conectar el celular

[Tailscale](https://tailscale.com) es la forma más cómoda y segura de acceder a `groq serve` desde el celular, incluso si estás en redes distintas (datos móviles, otra WiFi, etc.).

1. Instalá Tailscale en la compu y el celular
2. Logueate con la misma cuenta en ambos
3. `groq serve --https` muestra directamente la URL `100.x.x.x` para el celular

---

### `doctor` — Diagnóstico del entorno

```bash
groq doctor
```

Verifica Python, API key, conexión con Groq, dependencias y configuración del PATH.

---

### `upgrade` — Actualiza el CLI

```bash
groq upgrade
```

Descarga e instala la última versión desde GitHub.

---

### `history` / `config`

```bash
groq history            # muestra las experiencias acumuladas de builds anteriores
groq config             # muestra la API key guardada
groq config set-key     # guarda una nueva API key
groq config set-lang    # cambia el idioma de las respuestas
```

---

## Debug

El flag `--debug` activa un log detallado de todo lo que hace `groq` durante una ejecución. Se guarda en `debug.log` en el directorio donde corras el comando.

```bash
groq --debug build "mi tarea"
groq --debug build -t tarea.txt -f
groq --debug ask "cómo funciona Redis?"
```

También podés activarlo con variable de entorno:

```bash
DEEP_DEBUG=1 groq build -t tarea.txt
```

Queries útiles:

```bash
grep 'API_OK' debug.log       # llamadas a la API y tokens
grep 'PHASE' debug.log        # transiciones de fase
grep 'WRITER' debug.log       # archivos escritos
tail -f debug.log             # seguir en tiempo real
```

---

## Reglas personalizadas (.groqrules)

Podés definir restricciones que el modelo debe respetar en cada `build`, `update` y `fix`. Creá un archivo `.groqrules` en la raíz de tu proyecto:

```
# .groqrules
Usar PostgreSQL, nunca SQLite
Todo el código fuente en inglés
Sin dependencias externas que no sean del stdlib
Separar rutas, modelos y servicios en archivos distintos
```

Las líneas que empiezan con `#` son comentarios y se ignoran. Las reglas se cargan automáticamente si el archivo existe en el directorio actual.

---

## Skills

Los skills son **roles especializados** para el comando `ask`. Cambian cómo responde el modelo durante una conversación.

```
groq ❯ skill list
   📦 Skills disponibles:
      reviewer         Code review estricto como senior developer
      security         Análisis de seguridad — OWASP, vulnerabilidades
      docs             Genera documentación técnica clara y concisa

groq ❯ reviewer esta función tiene race conditions?
chat ❯ y si agregara un lock aquí...   ← mismo rol

groq ❯ reset
```

### Crear un skill

```
groq ❯ skill new
  Nombre del skill: traductor
  Descripción breve: Traduce documentación técnica al español
  System prompt (terminá con FIN):
  Sos un traductor técnico experto...
  FIN
  ¿Local al proyecto? [s/N]: n
  ✅ Skill 'traductor' guardado en ~/.config/groq/skills/traductor.skill
```

| Ubicación | Alcance |
|-----------|---------|
| `~/.config/groq/skills/` | Disponibles desde cualquier directorio |
| `.groq/skills/` | Solo en el proyecto actual |

---

## Estructura del proyecto generado

```
mi-proyecto/
├── .groq/
│   ├── context.json        # tarea, modelo y plan usado
│   ├── evaluation.json     # resultado de la evaluación
│   ├── chat_history.json   # historial de conversación persistente
│   └── RESPONSE.md         # respuesta completa del modelo
└── ... archivos del proyecto
```

Los comandos `fix`, `update` y `show` usan ese contexto automáticamente. El REPL muestra el nombre del proyecto en el prompt cuando detecta `.groq/context.json`:

```
[mi-proyecto] groq ❯
```

---

## Requisitos

- Python 3.9+
- API key de Groq (gratuita en [console.groq.com/keys](https://console.groq.com/keys))

### Dependencias opcionales

```bash
pip install prompt_toolkit          # autocompletado e historial en el REPL
pip install trustme                 # HTTPS para instalar la app en el celular
pip install "groq-builder[https]"   # instala trustme junto con el paquete
```

---

## Compatibilidad

| Sistema | Estado |
|---------|--------|
| Linux | ✅ Completo |
| macOS | ✅ Completo |
| Windows 10+ (Windows Terminal) | ✅ Completo |
| Windows (cmd.exe) | ⚠️ Funcional, sin colores |
| WSL | ✅ Completo |

---

## Contact

**alexissaucedo@gmail.com** · [cynchrolabs.com.ar](https://www.cynchrolabs.com.ar)

---

⭐ Si te resultó útil, dejá una estrella.

<a href="https://github.com/cynchro/groqCLI">
  <img src="https://img.shields.io/github/stars/cynchro/groqCLI?style=social" alt="GitHub stars"/>
</a>
