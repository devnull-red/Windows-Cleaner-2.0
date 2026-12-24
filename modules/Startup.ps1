# ==========================================
# WINDOWS CLEANER 2.0
# Modulo: Startup
# Funcion: Administrador de inicio de Windows
# ==========================================

function Get-StartupInfo {

    $startupPrograms = Get-CimInstance Win32_StartupCommand -ErrorAction SilentlyContinue

    if (-not $startupPrograms) {
        Write-Host "No se encontraron programas de inicio." -ForegroundColor Yellow
        return
    }

    $totalPrograms = @($startupPrograms).Count

    Write-Host ""
    Write-Host "====================================" -ForegroundColor Red
    Write-Host "   ADMINISTRADOR DE INICIO" -ForegroundColor White
    Write-Host "====================================" -ForegroundColor Red

    Write-Host ""
    Write-Host "Programas configurados: $totalPrograms" -ForegroundColor Cyan

    $results = foreach ($program in $startupPrograms) {

        [PSCustomObject]@{
            Nombre    = $program.Name
            Usuario   = $program.User
            Ubicacion = $program.Location
            Comando   = $program.Command
        }
    }

    Write-Host ""
    Write-Host "PROGRAMAS CONFIGURADOS PARA INICIAR" -ForegroundColor Yellow
    Write-Host ""

    $results | Format-Table Nombre, Usuario, Ubicacion -AutoSize

    Write-Host ""
    Write-Host "NOTA: Este modulo solamente consulta informacion." -ForegroundColor DarkGray
    Write-Host ""
}
