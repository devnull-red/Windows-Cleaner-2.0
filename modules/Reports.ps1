function New-SystemReport {

    $reportFolder = Join-Path $PSScriptRoot "..\reports"

    New-Item -ItemType Directory -Path $reportFolder -Force | Out-Null

    $date = Get-Date -Format "yyyyMMdd_HHmmss"
    $path = Join-Path $reportFolder "Reporte_$date.txt"

    $os = Get-CimInstance Win32_OperatingSystem
    $cpu = Get-CimInstance Win32_Processor
    $computer = Get-CimInstance Win32_ComputerSystem
    $disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"
    $physicalDisks = Get-CimInstance Win32_DiskDrive
    $processes = Get-Process -ErrorAction SilentlyContinue |
        Sort-Object WorkingSet64 -Descending |
        Select-Object -First 10
    $startup = Get-CimInstance Win32_StartupCommand -ErrorAction SilentlyContinue

    $total = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
    $free = [math]::Round($os.FreePhysicalMemory / 1MB, 2)
    $used = [math]::Round($total - $free, 2)

    $report = @(
        "======================================"
        "       WINDOWS CLEANER 2.0"
        "          INFORME DEL SISTEMA"
        "======================================"
        ""
        "Fecha: $(Get-Date)"
        "Equipo: $($computer.Name)"
        "Fabricante: $($computer.Manufacturer)"
        "Modelo: $($computer.Model)"
        "Sistema: $($os.Caption)"
        "Version: $($os.Version)"
        ""
        "========== PROCESADOR =========="
    )

    foreach ($item in $cpu) {
        $report += $item.Name
    }

    $report += ""
    $report += "========== MEMORIA RAM =========="
    $report += "Total: $total GB"
    $report += "Usada: $used GB"
    $report += "Libre: $free GB"
    $report += ""
    $report += "========== ALMACENAMIENTO =========="

    foreach ($disk in $disks) {
        $capacity = [math]::Round($disk.Size / 1GB, 2)
        $available = [math]::Round($disk.FreeSpace / 1GB, 2)
        $report += "$($disk.DeviceID) - Total: $capacity GB - Libre: $available GB"
    }

    $report += ""
    $report += "========== ESTADO INFORMADO DE DISCOS =========="

    foreach ($disk in $physicalDisks) {
        $report += "$($disk.Model) - Estado: $($disk.Status)"
    }

    $report += ""
    $report += "========== TOP 10 PROCESOS POR RAM =========="

    foreach ($process in $processes) {
        $ram = [math]::Round($process.WorkingSet64 / 1MB, 2)
        $report += "$($process.ProcessName) | PID: $($process.Id) | RAM: $ram MB"
    }

    $report += ""
    $report += "========== PROGRAMAS DE INICIO =========="

    foreach ($item in $startup) {
        $report += "$($item.Name) | $($item.User) | $($item.Location)"
    }

    $report += ""
    $report += "Fin del informe."

    $report | Out-File -FilePath $path -Encoding UTF8

    Write-Host "`nInforme creado correctamente:" -ForegroundColor Green
    Write-Host $path -ForegroundColor Cyan
}
