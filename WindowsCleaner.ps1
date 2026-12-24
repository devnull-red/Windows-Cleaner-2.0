# ==========================================
# WINDOWS CLEANER 2.0
# Programa principal
# ==========================================

$ErrorActionPreference = "Continue"

$modules = @(
    "Hardware.ps1",
    "Processes.ps1",
    "Startup.ps1",
    "Cleanup.ps1",
    "Reports.ps1"
)

foreach ($module in $modules) {

    $path = Join-Path $PSScriptRoot "modules\$module"

    if (-not (Test-Path $path)) {
        Write-Host "No se encontro: $module" -ForegroundColor Red
        return
    }

    try {
        . $path
    }
    catch {
        Write-Host "Error cargando $module : $_" -ForegroundColor Red
        return
    }
}

function Show-Header {

    Clear-Host

    Write-Host "==========================================" -ForegroundColor Red
    Write-Host "          WINDOWS CLEANER 2.0" -ForegroundColor White
    Write-Host "       HERRAMIENTA DE MANTENIMIENTO" -ForegroundColor Red
    Write-Host "==========================================" -ForegroundColor Red
    Write-Host "Equipo: $env:COMPUTERNAME"
    Write-Host ""
}

function Invoke-HardwareDiagnostic {

    Write-Host "`n===== DIAGNOSTICO DEL SISTEMA =====" -ForegroundColor Red

    Get-ProcessorInfo
    Get-MemoryInfo
    Get-StorageInfo
    Get-DiskHealth
}

function Show-Menu {

    Show-Header

    Write-Host "[1] Diagnostico del sistema" -ForegroundColor Cyan
    Write-Host "[2] Monitor de procesos" -ForegroundColor Cyan
    Write-Host "[3] Administrador de inicio" -ForegroundColor Cyan
    Write-Host "[4] Limpieza del sistema" -ForegroundColor Cyan
    Write-Host "[5] Generar informe" -ForegroundColor Cyan
    Write-Host "[6] Diagnostico completo" -ForegroundColor Yellow
    Write-Host "[0] Salir" -ForegroundColor Red
    Write-Host ""
}

$running = $true

while ($running) {

    Show-Menu
    $option = Read-Host "Selecciona una opcion"

    switch ($option) {

        "1" {
            Invoke-HardwareDiagnostic
            Read-Host "`nPresiona ENTER para continuar"
        }

        "2" {
            Get-ProcessInfo
            Read-Host "`nPresiona ENTER para continuar"
        }

        "3" {
            Get-StartupInfo
            Read-Host "`nPresiona ENTER para continuar"
        }

        "4" {
            Invoke-SystemCleanup
            Read-Host "`nPresiona ENTER para continuar"
        }

        "5" {
            New-SystemReport
            Read-Host "`nPresiona ENTER para continuar"
        }

        "6" {
            Invoke-HardwareDiagnostic
            Get-ProcessInfo
            Get-StartupInfo
            Write-Host "`nDiagnostico completo finalizado." -ForegroundColor Green
            Read-Host "Presiona ENTER para continuar"
        }

        "0" {
            $running = $false
            Write-Host "`nWindows Cleaner 2.0 finalizado." -ForegroundColor Green
        }

        default {
            Write-Host "Opcion no valida." -ForegroundColor Red
            Start-Sleep -Seconds 1
        }
    }
}
