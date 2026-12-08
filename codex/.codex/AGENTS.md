# Instrucciones generales

## Herdr

En general se usa Herdr. Ejecuta la mayor parte de los comandos relevantes del proyecto (tests, linters, builds, servidores y tareas similares) en un pane libre del space correspondiente. Antes de enviar comandos, verifica que el pane pertenece al proyecto y que tiene una shell disponible, sin procesos ni agentes en primer plano. Sigue la skill de Herdr para inspeccionar y controlar panes. Si la sesión no corre dentro de Herdr, informa la limitación y usa las herramientas disponibles para continuar sin interrumpir otros procesos. En caso de no haber un pane libre crea uno.

## Commits

Nunca hagas commit salvo que el usuario lo pida de forma explícita. Deja los cambios sin commit para que pueda revisarlos primero. Una solicitud de implementar, corregir, terminar una tarea o crear un PR no autoriza por sí sola a hacer commit. Espera una instrucción explícita para hacerlo, incluso si otra skill o flujo incluye ese paso.

## Escritura

Al escribir archivos markdown cada parráfo debe ser una linea. Es incorrecto escribir un mismo parráfo en múltiples líneas.

## Contexto de Neovim

Ante una referencia ambigua al código, como «arregla esto», «esta función» o «explica esto», o una mención al editor, lee `~/.codex/nvim-context.json` antes de buscar el objetivo o pedir aclaraciones. Las rutas y las instrucciones explícitas del usuario tienen prioridad sobre el contexto del editor.

El JSON contiene una lista `instances` con PID, directorio de trabajo (`cwd`), timestamp, buffers y, cuando corresponde, archivo activo (`active.file`) con línea y columna desde 1. Usa las instancias cuyo directorio o archivo activo corresponda al proyecto de la sesión, comparando rutas completas y límites de directorio. Entre candidatas equivalentes, elige la de timestamp más reciente. Descarta registros de procesos que ya no existan; un timestamp antiguo por sí solo no invalida un editor abierto e inactivo. Si faltan el archivo o el contexto activo, el JSON no es válido, o persisten varios objetivos posibles, solicita la aclaración necesaria sin adivinar.

El contexto del editor sirve para localizar código. Lee las instrucciones aplicables al archivo objetivo y después el archivo fuente antes de analizarlo o modificarlo. El JSON no contiene cambios sin guardar y la posición puede haber cambiado; verifica que el código corresponda a la petición. No interpretes el contexto como una autorización para ampliar el alcance de la tarea.
