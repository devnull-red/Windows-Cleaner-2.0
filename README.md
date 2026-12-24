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

Windows Cleaner 2.0 es una herramienta de diagnóstico y mantenimiento de sistemas Windows desarrollada en PowerShell. Forma parte del laboratorio de desarrollo DevNull Red y cuenta con una arquitectura modular, una interfaz de consola y una interfaz gráfica basada en Windows Forms.

Su objetivo es centralizar funciones de diagnóstico de hardware, supervisión de procesos, administración de programas de inicio, limpieza controlada de archivos temporales y generación de informes del sistema, proporcionando al usuario una herramienta práctica para consultar y realizar tareas de mantenimiento en su equipo.

Repositorio: https://github.com/devnull-red/Windows-Cleaner-2.0

Portafolio: https://devnull-red.github.io/proyectos.html

---

## `02 //` Características

- **Diagnóstico de hardware:** consulta información del procesador, memoria RAM, unidades de almacenamiento y estado reportado por los discos.
- **Monitor de procesos:** muestra información de los procesos en ejecución y permite identificar los que presentan mayor consumo de memoria.
- **Administrador de inicio:** consulta los programas y comandos configurados para ejecutarse al iniciar Windows.
- **Limpieza de archivos temporales:** permite eliminar archivos regulares de la carpeta temporal del usuario con más de siete días de antigüedad, previa confirmación.
- **Sistema de reportes:** genera informes de texto con información y resultados del diagnóstico del sistema.

---

## `03 //` Cómo se usa

Windows Cleaner 2.0 puede ejecutarse mediante la consola de PowerShell o su interfaz gráfica. Se requiere Windows 10 o Windows 11 y Windows PowerShell 5.1 o superior.

### Ejecutar desde la consola

```powershell
.\WindowsCleaner.ps1
```

### Ejecutar la interfaz gráfica

```powershell
.\interface\WindowsCleanerGUI.ps1
```

Opciones disponibles:

- `1`: Diagnóstico del sistema. Consulta información del hardware del equipo.
- `2`: Monitor de procesos. Revisa los procesos en ejecución y su consumo de memoria.
- `3`: Administrador de inicio. Consulta las entradas configuradas para iniciar con Windows.
- `4`: Limpieza de archivos temporales. Identifica archivos antiguos y solicita confirmación antes de eliminarlos.
- `5`: Generar informe. Crea un reporte de texto con información del sistema.
- `0`: Salir de la aplicación.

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
``
