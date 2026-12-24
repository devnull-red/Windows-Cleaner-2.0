<div align="center">

<!-- Banner animado -->

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:050507,50:66000c,100:ff2442&height=165&section=header&text=Windows%20Cleaner%202.0&fontSize=54&fontColor=ffffff&fontAlignY=38&animation=fadeIn&desc=Windows%20System%20Maintenance%20Tool&descAlignY=62&descSize=17" width="100%" alt="Windows Cleaner 2.0 banner"/>

<!-- Dragón rojo -->

<img src="https://devnull-red.github.io/assets/kali-dragon.png" width="120" alt="Kali Dragon Red"/>

<br/>

<!-- Badges -->

<p>
  <a href="https://devnull-red.github.io">
    <img src="https://img.shields.io/badge/Portfolio-devnull--red.github.io-ff2442?style=for-the-badge&logo=githubpages&logoColor=white" alt="Portfolio"/>
  </a>
  <a href="https://github.com/devnull-red">
    <img src="https://img.shields.io/badge/Author-devnull--red-050507?style=for-the-badge&logo=github&logoColor=ff2442" alt="Author"/>
  </a>
  <img src="https://img.shields.io/badge/PowerShell-5.1%2B-050507?style=for-the-badge&logo=powershell&logoColor=ff2442" alt="PowerShell 5.1+"/>
  <img src="https://img.shields.io/badge/Version-2.0.0--beta.1-050507?style=for-the-badge&labelColor=66000c" alt="Version 2.0.0-beta.1"/>
</p>

</div>

---

## `01 //` Descripción

```zsh
┌──(devnull㉿red)-[~/WindowsCleaner2]
└─$ cat info.sh

tool="Windows Cleaner 2.0"
type="Windows System Maintenance Tool"
language="PowerShell"
version="2.0.0-beta.1"
```

Windows Cleaner 2.0 es una herramienta modular de diagnóstico y mantenimiento para sistemas Windows, desarrollada en PowerShell como parte del laboratorio de desarrollo DevNull Red.

El proyecto integra una aplicación de consola y una interfaz gráfica basada en Windows Forms. Su arquitectura está organizada en cinco módulos independientes que permiten consultar información del hardware, supervisar procesos, revisar programas configurados para iniciar con Windows, realizar limpieza controlada de archivos temporales y generar informes del sistema.

El objetivo del proyecto es centralizar tareas habituales de diagnóstico y mantenimiento en una herramienta sencilla, organizada y con operaciones delimitadas, manteniendo al usuario informado y solicitando confirmación antes de realizar acciones de eliminación.

**Repositorio:** https://github.com/devnull-red/Windows-Cleaner-2.0

**Portafolio:** https://devnull-red.github.io/proyectos.html

---

## `02 //` Características

- **Diagnóstico de hardware:** consulta información del procesador, memoria RAM, unidades de almacenamiento y estado reportado por los discos mediante consultas del sistema.
- **Monitor de procesos:** obtiene información de los procesos en ejecución y permite identificar los principales consumidores de memoria.
- **Administrador de inicio:** consulta las entradas y comandos configurados para ejecutarse durante el inicio de Windows.
- **Limpieza de archivos temporales:** identifica archivos regulares de la carpeta temporal del usuario con más de siete días de antigüedad y solicita confirmación antes de eliminarlos.
- **Sistema de reportes:** genera informes de texto con información y resultados del diagnóstico del sistema, guardándolos en el directorio `reports/`.

---

## `03 //` Cómo se usa

Windows Cleaner 2.0 puede ejecutarse desde Windows PowerShell mediante su aplicación de consola o utilizando la interfaz gráfica. Se requiere Windows 10 o Windows 11 y Windows PowerShell 5.1 o superior.

### Ejecución desde consola

Situarse en la carpeta raíz del proyecto y ejecutar:

```powershell
.\WindowsCleaner.ps1
```

### Ejecución de la interfaz gráfica

Para iniciar la interfaz gráfica desarrollada con Windows Forms:

```powershell
.\interface\WindowsCleanerGUI.ps1
```

Opciones disponibles en la aplicación de consola:

- `1`: **Diagnóstico del sistema.** Consulta información del procesador, memoria y almacenamiento.
- `2`: **Monitor de procesos.** Muestra información de los procesos en ejecución y su consumo de memoria.
- `3`: **Administrador de inicio.** Consulta las entradas configuradas para ejecutarse al iniciar Windows.
- `4`: **Limpieza de archivos temporales.** Identifica archivos regulares antiguos en la carpeta temporal del usuario y solicita confirmación antes de eliminarlos.
- `5`: **Generar informe.** Crea un reporte de texto con información del sistema.
- `0`: **Salir.** Cierra la aplicación.

### Ejemplo de salida

```text
==========================================
          WINDOWS CLEANER 2.0
       HERRAMIENTA DE MANTENIMIENTO
==========================================

[1] Diagnóstico del sistema
[2] Monitor de procesos
[3] Administrador de inicio
[4] Limpieza de archivos temporales
[5] Generar informe
[0] Salir
```

Los informes generados se almacenan en el directorio `reports/` con un nombre basado en la fecha y hora de generación.

---

## `04 //` Cómo lo hice

1. **Preparación del entorno:** configuración de Windows PowerShell y organización del repositorio. Se definió una estructura modular para separar las responsabilidades de cada funcionalidad.
2. **Desarrollo principal:** implementación de cinco módulos en PowerShell: `Hardware.ps1`, `Processes.ps1`, `Startup.ps1`, `Cleanup.ps1` y `Reports.ps1`.
3. **Implementación:** integración de los módulos en `WindowsCleaner.ps1` para la ejecución desde consola y desarrollo de `WindowsCleanerGUI.ps1` mediante Windows Forms, con una interfaz visual basada en la identidad de DevNull Red.
4. **Validación y pruebas:** revisión de sintaxis de los scripts, detección de archivos requeridos y funciones de los módulos, preparación del paquete `WindowsCleaner2-v2.0.0-beta.1` y publicación del repositorio en GitHub. Las pruebas funcionales ampliadas en diferentes equipos continúan pendientes.

---

## `05 //` Aviso Legal

Windows Cleaner 2.0 es un proyecto de desarrollo personal con fines educativos, de diagnóstico y mantenimiento de sistemas Windows. Actualmente se encuentra en fase beta (`2.0.0-beta.1`), por lo que sus funcionalidades pueden presentar limitaciones y requieren pruebas adicionales en diferentes equipos y configuraciones.

La herramienta está diseñada para realizar consultas del sistema y operaciones de mantenimiento delimitadas. La función de limpieza se limita a archivos regulares de la carpeta temporal del usuario que tengan más de siete días de antigüedad y requiere confirmación antes de eliminarlos. No está diseñada para desactivar Windows Defender, eliminar procesos esenciales ni modificar deliberadamente servicios críticos del sistema.

El usuario es responsable de revisar las operaciones que ejecuta y de mantener respaldos de su información importante. Se recomienda utilizar la herramienta con los permisos mínimos necesarios y comprobar los resultados antes de continuar con tareas de mantenimiento.

El autor no se responsabiliza por daños, pérdida de información o problemas derivados del uso incorrecto, modificaciones no autorizadas o ejecución en entornos no compatibles.

El repositorio actualmente no especifica una licencia formal. Los términos de uso, modificación y redistribución deberán definirse mediante un archivo de licencia antes de conceder permisos formales de distribución.

---

<!-- Footer animado -->

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:ff2442,50:66000c,100:050507&height=95&section=footer" width="100%" alt="Footer"/>
