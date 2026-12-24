# Windows Cleaner 2.0

Herramienta local de diagnostico y mantenimiento para Windows, desarrollada en PowerShell con una interfaz grafica basada en Windows Forms.

## Caracteristicas

- Diagnostico de hardware: procesador, memoria y almacenamiento.
- Consulta del estado reportado por Windows para las unidades.
- Monitor de procesos y consumo de memoria.
- Consulta de programas configurados para iniciar con Windows.
- Limpieza controlada de archivos temporales del usuario.
- Generacion de informes del sistema.
- Interfaz grafica y menu de consola.

## Requisitos

- Windows 10 u 11.
- Windows PowerShell 5.1 o posterior.
- .NET Framework y Windows Forms disponibles en el sistema.
- Permisos de usuario para consultar la informacion del equipo. Algunas consultas pueden mostrar informacion limitada segun los permisos.

## Ejecucion

Desde la carpeta del proyecto, abre Windows PowerShell y ejecuta:

```powershell
.\WindowsCleaner.ps1
```

Para abrir la interfaz grafica:

```powershell
.\interface\WindowsCleanerGUI.ps1
```

Si la politica de ejecucion local impide iniciar el script, consulta primero la politica de tu equipo y aplica un metodo autorizado por tu organizacion. No desactives permanentemente las protecciones de PowerShell.

## Seguridad y alcance

- La limpieza esta limitada a archivos del directorio temporal del usuario que cumplan la antiguedad configurada por el programa.
- La operacion de limpieza requiere confirmacion.
- No desactiva Windows Defender ni servicios del sistema.
- No elimina procesos esenciales ni modifica programas de inicio.
- Los datos de salud del disco dependen de la informacion que Windows expone; no equivalen a un diagnostico SMART completo.
- El tiempo de CPU mostrado por el monitor de procesos es tiempo acumulado, no un porcentaje instantaneo.
- Los elementos de inicio representan entradas configuradas, no necesariamente procesos que esten ejecutandose.

## Estado de esta version

Version de preparacion: `2.0.0-beta.1`.

Esta compilacion se prepara para pruebas y revision. Antes de considerarla estable, se debe completar una prueba controlada de limpieza, validar la interfaz y los modulos en otra computadora Windows y revisar los resultados. La comprobacion automatica de sintaxis no sustituye esas pruebas.

## Estructura

```text
WindowsCleaner2/
|-- interface/
|   `-- WindowsCleanerGUI.ps1
|-- modules/
|   |-- Hardware.ps1
|   |-- Processes.ps1
|   |-- Startup.ps1
|   |-- Cleanup.ps1
|   `-- Reports.ps1
|-- reports/
|-- WindowsCleaner.ps1
|-- README.md
|-- CHANGELOG.md
|-- VERSION
`-- .gitignore
```

## Uso responsable

Utiliza la herramienta en equipos propios o en equipos para los que tengas autorizacion. Revisa siempre la informacion que se va a eliminar antes de confirmar una limpieza.
