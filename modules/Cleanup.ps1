function Invoke-SystemCleanup {

    Write-Host "`n===== LIMPIEZA DEL SISTEMA =====" -ForegroundColor Red

    $tempPath = $env:TEMP
    $limitDate = (Get-Date).AddDays(-7)

    Write-Host "Carpeta: $tempPath"
    Write-Host "Se buscaran archivos con mas de 7 dias."

    $files = @(
        Get-ChildItem -LiteralPath $tempPath -File -Force -Recurse -ErrorAction SilentlyContinue |
        Where-Object { $_.LastWriteTime -lt $limitDate }
    )

    if ($files.Count -eq 0) {
        Write-Host "No hay archivos antiguos para limpiar." -ForegroundColor Green
        return
    }

    $bytes = ($files | Measure-Object Length -Sum).Sum
    $mb = [math]::Round($bytes / 1MB, 2)

    Write-Host "Archivos encontrados: $($files.Count)" -ForegroundColor Cyan
    Write-Host "Espacio potencial: $mb MB" -ForegroundColor Cyan

    $answer = Read-Host "Escribe S para confirmar la eliminacion"

    if ($answer -cne "S") {
        Write-Host "Operacion cancelada." -ForegroundColor Yellow
        return
    }

    $deleted = 0
    $errors = 0

    foreach ($file in $files) {
        try {
            Remove-Item -LiteralPath $file.FullName -Force -ErrorAction Stop
            $deleted++
        }
        catch {
            $errors++
        }
    }

    Write-Host "Archivos eliminados: $deleted" -ForegroundColor Green
    Write-Host "Archivos omitidos: $errors" -ForegroundColor Yellow
}
