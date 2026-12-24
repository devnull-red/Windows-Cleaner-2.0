# ==========================================
# WINDOWS CLEANER 2.0
# Modulo: Hardware
# ==========================================

function Get-ProcessorInfo {

    $processor = Get-CimInstance Win32_Processor

    Write-Host "PROCESADOR:" -ForegroundColor Yellow
    Write-Host $processor.Name
    Write-Host ""
}

function Get-MemoryInfo {

    $ram = Get-CimInstance Win32_OperatingSystem

    $total = $ram.TotalVisibleMemorySize / 1MB
    $free = $ram.FreePhysicalMemory / 1MB
    $used = $total - $free

    $percentage = ($used / $total) * 100

    Write-Host "MEMORIA RAM:" -ForegroundColor Yellow

    Write-Host ("Total: {0:N2} GB" -f $total)
    Write-Host ("En uso: {0:N2} GB" -f $used)
    Write-Host ("Libre: {0:N2} GB" -f $free)
    Write-Host ("Uso: {0:N1}%" -f $percentage)
    Write-Host ""
}

function Get-StorageInfo {

    $disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"

    Write-Host "ALMACENAMIENTO:" -ForegroundColor Yellow

    foreach ($disk in $disks) {

        $total = $disk.Size / 1GB
        $free = $disk.FreeSpace / 1GB
        $used = $total - $free

        Write-Host "Unidad: $($disk.DeviceID)"
        Write-Host ("Capacidad: {0:N2} GB" -f $total)
        Write-Host ("Ocupado: {0:N2} GB" -f $used)
        Write-Host ("Libre: {0:N2} GB" -f $free)
        Write-Host ""
    }
}

function Get-DiskHealth {

    $disks = Get-CimInstance Win32_DiskDrive

    Write-Host "ESTADO DE DISCOS:" -ForegroundColor Yellow

    foreach ($disk in $disks) {

        Write-Host "Modelo: $($disk.Model)"
        Write-Host "Estado: $($disk.Status)"
        Write-Host ""
    }
}