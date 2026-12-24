# ==========================================
# WINDOWS CLEANER 2.0
# Modulo: Processes
# Funcion: Monitor de procesos
# ==========================================

function Get-ProcessInfo {

    $processes = Get-Process -ErrorAction SilentlyContinue

    if (-not $processes) {
        Write-Host "No se encontraron procesos." -ForegroundColor Red
        return
    }

    $totalProcesses = @($processes).Count

    Write-Host ""
    Write-Host "====================================" -ForegroundColor Red
    Write-Host "       MONITOR DE PROCESOS" -ForegroundColor White
    Write-Host "====================================" -ForegroundColor Red

    Write-Host ""
    Write-Host "Procesos activos: $totalProcesses" -ForegroundColor Cyan

    $topProcesses = $processes |
        Sort-Object WorkingSet64 -Descending |
        Select-Object -First 10

    $results = foreach ($process in $topProcesses) {

        [PSCustomObject]@{
            Nombre       = $process.ProcessName
            PID          = $process.Id
            RAM_MB       = [math]::Round($process.WorkingSet64 / 1MB, 2)
            CPU_Segundos = if ($null -ne $process.CPU) {
                [math]::Round($process.CPU, 2)
            }
            else {
                "N/D"
            }
        }
    }

    Write-Host ""
    Write-Host "TOP 10 - MAYOR CONSUMO DE RAM" -ForegroundColor Yellow
    Write-Host ""

    $results | Format-Table -AutoSize

    Write-Host "CPU_Segundos representa tiempo acumulado de CPU." -ForegroundColor DarkGray
    Write-Host ""
}
