# ==========================================
# WINDOWS CLEANER 2.0 - INTERFAZ GRAFICA
# ==========================================

$ErrorActionPreference = "Stop"

# Reiniciar en STA si es necesario
if ([System.Threading.Thread]::CurrentThread.ApartmentState -ne "STA") {
    Start-Process -FilePath "powershell.exe" -ArgumentList @(
        "-NoProfile",
        "-STA",
        "-ExecutionPolicy", "Bypass",
        "-File", "`"$PSCommandPath`""
    )
    exit
}

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

[System.Windows.Forms.Application]::EnableVisualStyles()

# Cargar modulos
$raiz = Split-Path $PSScriptRoot -Parent

. (Join-Path $raiz "modules\Hardware.ps1")
. (Join-Path $raiz "modules\Processes.ps1")
. (Join-Path $raiz "modules\Startup.ps1")
. (Join-Path $raiz "modules\Cleanup.ps1")
. (Join-Path $raiz "modules\Reports.ps1")

# Colores
$fondo = [System.Drawing.Color]::FromArgb(14, 14, 17)
$panelColor = [System.Drawing.Color]::FromArgb(27, 27, 32)
$botonColor = [System.Drawing.Color]::FromArgb(42, 42, 48)
$acento = [System.Drawing.Color]::FromArgb(220, 38, 38)
$blanco = [System.Drawing.Color]::FromArgb(245, 245, 245)
$gris = [System.Drawing.Color]::FromArgb(170, 170, 178)

# Ventana
$form = New-Object System.Windows.Forms.Form
$form.Text = "Windows Cleaner 2.0"
$form.Size = New-Object System.Drawing.Size(1120, 720)
$form.MinimumSize = New-Object System.Drawing.Size(950, 620)
$form.StartPosition = "CenterScreen"
$form.BackColor = $fondo
$form.ForeColor = $blanco
$form.Font = New-Object System.Drawing.Font("Segoe UI", 10)

# Panel lateral
$sidebar = New-Object System.Windows.Forms.Panel
$sidebar.Dock = "Left"
$sidebar.Visible = $false
$sidebar.Width = 235
$sidebar.BackColor = $panelColor
$form.Controls.Add($sidebar)

# Encabezado lateral
$logo = New-Object System.Windows.Forms.Label
$logo.Text = "WINDOWS`nCLEANER 2.0"
$logo.Font = New-Object System.Drawing.Font("Segoe UI", 19, [System.Drawing.FontStyle]::Bold)
$logo.ForeColor = $acento
$logo.Location = New-Object System.Drawing.Point(20, 25)
$logo.Size = New-Object System.Drawing.Size(205, 75)
$sidebar.Controls.Add($logo)

$subtitulo = New-Object System.Windows.Forms.Label
$subtitulo.Text = "HERRAMIENTA DE MANTENIMIENTO"
$subtitulo.Font = New-Object System.Drawing.Font("Segoe UI", 7)
$subtitulo.ForeColor = $gris
$subtitulo.Location = New-Object System.Drawing.Point(20, 100)
$subtitulo.Size = New-Object System.Drawing.Size(205, 25)
$sidebar.Controls.Add($subtitulo)

# Panel superior
$top = New-Object System.Windows.Forms.Panel
$top.Dock = "None"
$top.Location = New-Object System.Drawing.Point(0, 0)
$top.Size = New-Object System.Drawing.Size(1120, 75)
$top.Anchor = "Top, Left, Right"
$top.BackColor = $panelColor
$form.Controls.Add($top)

$titulo = New-Object System.Windows.Forms.Label
$titulo.Text = "DEVNULL-RED  //  WINDOWS CLEANER 2.0"
$titulo.Font = New-Object System.Drawing.Font("Segoe UI", 15, [System.Drawing.FontStyle]::Bold)
$titulo.ForeColor = $acento
$titulo.Location = New-Object System.Drawing.Point(25, 12)
$titulo.Size = New-Object System.Drawing.Size(760, 30)
$top.Controls.Add($titulo)

$subtituloTop = New-Object System.Windows.Forms.Label
$subtituloTop.Text = "SEC-OPS  //  SYSTEM MAINTENANCE CONSOLE"
$subtituloTop.Font = New-Object System.Drawing.Font("Consolas", 8)
$subtituloTop.ForeColor = $gris
$subtituloTop.Location = New-Object System.Drawing.Point(27, 43)
$subtituloTop.Size = New-Object System.Drawing.Size(650, 20)
$top.Controls.Add($subtituloTop)

# Panel principal
$main = New-Object System.Windows.Forms.Panel
$main.Dock = "None"
$main.Location = New-Object System.Drawing.Point(20, 155)
$main.Size = New-Object System.Drawing.Size(1060, 520)
$main.Anchor = "Top, Bottom, Left, Right"
$main.Padding = New-Object System.Windows.Forms.Padding(22)
$main.BackColor = $fondo
$form.Controls.Add($main)

# Menu horizontal
$navPanel = New-Object System.Windows.Forms.Panel
$navPanel.Location = New-Object System.Drawing.Point(0, 75)
$navPanel.Size = New-Object System.Drawing.Size(1120, 65)
$navPanel.BackColor = $panelColor
$navPanel.Anchor = "Top, Left, Right"
$form.Controls.Add($navPanel)
$navPanel.BringToFront()
$script:menuIndex = 0

# Salida de resultados
$output = New-Object System.Windows.Forms.TextBox
$output.Dock = "Fill"
$output.Multiline = $true
$output.AcceptsReturn = $true
$output.AcceptsTab = $true
$output.AutoSize = $false
$output.ReadOnly = $true
$output.BackColor = [System.Drawing.Color]::FromArgb(10, 10, 12)
$output.ForeColor = $blanco
$output.BorderStyle = "None"
$output.Font = New-Object System.Drawing.Font("Consolas", 10)
$output.WordWrap = $true
$output.ScrollBars = "Vertical"
$main.Controls.Add($output)

# Dashboard de bienvenida DevNull Red
$dashboardPanel = New-Object System.Windows.Forms.Panel
$dashboardPanel.Dock = "Fill"
$dashboardPanel.BackColor = $fondo
$dashboardPanel.Padding = New-Object System.Windows.Forms.Padding(12)
$main.Controls.Add($dashboardPanel)
$dashboardPanel.BringToFront()

$dashHeading = New-Object System.Windows.Forms.Label
$dashHeading.Text = "CENTRO DE OPERACIONES"
$dashHeading.Font = New-Object System.Drawing.Font("Segoe UI", 19, [System.Drawing.FontStyle]::Bold)
$dashHeading.ForeColor = $blanco
$dashHeading.Location = New-Object System.Drawing.Point(24, 18)
$dashHeading.Size = New-Object System.Drawing.Size(600, 38)
$dashboardPanel.Controls.Add($dashHeading)

$dashDescription = New-Object System.Windows.Forms.Label
$dashDescription.Text = "Panel de diagnostico, monitoreo y mantenimiento local."
$dashDescription.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$dashDescription.ForeColor = $gris
$dashDescription.Location = New-Object System.Drawing.Point(27, 58)
$dashDescription.Size = New-Object System.Drawing.Size(750, 25)
$dashboardPanel.Controls.Add($dashDescription)

function Add-DashboardCard {
    param(
        [int]$X,
        [int]$Y,
        [string]$Eyebrow,
        [string]$Heading,
        [string]$Description
    )

    $card = New-Object System.Windows.Forms.Panel
    $card.Location = New-Object System.Drawing.Point($X, $Y)
    $card.Size = New-Object System.Drawing.Size(225, 142)
    $card.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 30)
    $card.BorderStyle = "FixedSingle"
    $dashboardPanel.Controls.Add($card)

    $stripe = New-Object System.Windows.Forms.Panel
    $stripe.Location = New-Object System.Drawing.Point(0, 0)
    $stripe.Size = New-Object System.Drawing.Size(4, 140)
    $stripe.BackColor = $acento
    $card.Controls.Add($stripe)

    $tag = New-Object System.Windows.Forms.Label
    $tag.Text = $Eyebrow
    $tag.Font = New-Object System.Drawing.Font("Consolas", 8, [System.Drawing.FontStyle]::Bold)
    $tag.ForeColor = $acento
    $tag.Location = New-Object System.Drawing.Point(17, 15)
    $tag.Size = New-Object System.Drawing.Size(190, 20)
    $card.Controls.Add($tag)

    $headingLabel = New-Object System.Windows.Forms.Label
    $headingLabel.Text = $Heading
    $headingLabel.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
    $headingLabel.ForeColor = $blanco
    $headingLabel.Location = New-Object System.Drawing.Point(17, 43)
    $headingLabel.Size = New-Object System.Drawing.Size(195, 28)
    $card.Controls.Add($headingLabel)

    $descriptionLabel = New-Object System.Windows.Forms.Label
    $descriptionLabel.Text = $Description
    $descriptionLabel.Font = New-Object System.Drawing.Font("Segoe UI", 9)
    $descriptionLabel.ForeColor = $gris
    $descriptionLabel.Location = New-Object System.Drawing.Point(17, 78)
    $descriptionLabel.Size = New-Object System.Drawing.Size(195, 52)
    $card.Controls.Add($descriptionLabel)
}

Add-DashboardCard 25 105 "MODULE // 01" "Hardware" "Procesador, memoria y almacenamiento."
Add-DashboardCard 270 105 "MODULE // 02" "Procesos" "Consulta procesos y consumo de recursos."
Add-DashboardCard 515 105 "MODULE // 03" "Inicio Windows" "Consulta programas configurados al inicio."
Add-DashboardCard 760 105 "MODULE // 04" "Mantenimiento" "Limpieza temporal con confirmacion."

$statusPanel = New-Object System.Windows.Forms.Panel
$statusPanel.Location = New-Object System.Drawing.Point(25, 275)
$statusPanel.Size = New-Object System.Drawing.Size(960, 105)
$statusPanel.BackColor = [System.Drawing.Color]::FromArgb(18, 18, 22)
$statusPanel.BorderStyle = "FixedSingle"
$dashboardPanel.Controls.Add($statusPanel)

$statusTitle = New-Object System.Windows.Forms.Label
$statusTitle.Text = "DEVNULL-RED  //  SYSTEM STATUS"
$statusTitle.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold)
$statusTitle.ForeColor = $acento
$statusTitle.Location = New-Object System.Drawing.Point(18, 14)
$statusTitle.Size = New-Object System.Drawing.Size(400, 22)
$statusPanel.Controls.Add($statusTitle)

$statusText = New-Object System.Windows.Forms.Label
$statusText.Text = "ESTADO: LISTO     |     EQUIPO: $env:COMPUTERNAME     |     USUARIO: $env:USERNAME"
$statusText.Font = New-Object System.Drawing.Font("Consolas", 9)
$statusText.ForeColor = $blanco
$statusText.Location = New-Object System.Drawing.Point(18, 47)
$statusText.Size = New-Object System.Drawing.Size(920, 22)
$statusPanel.Controls.Add($statusText)

$footerLabel = New-Object System.Windows.Forms.Label
$footerLabel.Text = "SEC-OPS // LOCAL MAINTENANCE TOOL  //  WINDOWS CLEANER 2.0"
$footerLabel.Font = New-Object System.Drawing.Font("Consolas", 8)
$footerLabel.ForeColor = [System.Drawing.Color]::FromArgb(115, 115, 125)
$footerLabel.Location = New-Object System.Drawing.Point(27, 405)
$footerLabel.Size = New-Object System.Drawing.Size(850, 20)
$dashboardPanel.Controls.Add($footerLabel)

$output.Visible = $false

# Funcion para mostrar resultados
function Show-Result {
    param(
        [string]$Title,
        [scriptblock]$Action
    )

    $output.Clear()
    $titulo.Text = $Title
    $output.AppendText("WINDOWS CLEANER 2.0`r`n")
    $output.AppendText("==============================================`r`n`r`n")
    $output.AppendText("Procesando solicitud...`r`n`r`n")
    $output.Refresh()

    try {
        $resultado = & $Action 2>&1 | Out-String -Width 180
        if ([string]::IsNullOrWhiteSpace($resultado)) {
            $resultado = "Operacion ejecutada. No se recibio salida de texto."
        }

        $output.Clear()
        $output.AppendText("WINDOWS CLEANER 2.0`r`n")
        $output.AppendText("==============================================`r`n")
        $output.AppendText("Fecha: $(Get-Date)`r`n`r`n")
        $output.AppendText($resultado)
    }
    catch {
        $output.Clear()
        $output.AppendText("ERROR AL EJECUTAR LA OPERACION`r`n`r`n")
        $output.AppendText($_.Exception.Message)
    }
}

# Funcion para crear botones
function Add-MenuButton {
    param(
        [string]$Text,
        [int]$Y,
        [scriptblock]$Action
    )

    $button = New-Object System.Windows.Forms.Button
    $button.Text = $Text
    $button.Location = New-Object System.Drawing.Point((10 + ($script:menuIndex * 183)), 10)
$script:menuIndex++
    $button.Size = New-Object System.Drawing.Size(175, 43)
    $button.FlatStyle = "Flat"
    $button.FlatAppearance.BorderSize = 1
    $button.FlatAppearance.BorderColor = [System.Drawing.Color]::FromArgb(75, 35, 40)
    $button.FlatAppearance.MouseOverBackColor = $acento
    $button.FlatAppearance.MouseDownBackColor = [System.Drawing.Color]::FromArgb(145, 20, 28)
    $button.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 29)
    $button.ForeColor = $blanco
    $button.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $button.TextAlign = "MiddleCenter"
    $button.Padding = New-Object System.Windows.Forms.Padding(4, 0, 4, 0)
    $button.Cursor = [System.Windows.Forms.Cursors]::Hand

    $buttonText = $Text
    $outputControl = $output
    $titleControl = $titulo
    $dashboardControl = $dashboardPanel
    $menuAction = $Action

    $handler = {
        $dashboardControl.Visible = $false
        $outputControl.Visible = $true
        $outputControl.Clear()
        $titleControl.Text = $buttonText
        $outputControl.AppendText("WINDOWS CLEANER 2.0`r`n")
        $outputControl.AppendText("==============================================`r`n`r`n")
        $outputControl.AppendText("Procesando solicitud...`r`n`r`n")
        $outputControl.Refresh()

        try {
            $resultado = & $menuAction 2>&1 6>&1 | Out-String -Width 180

            if ([string]::IsNullOrWhiteSpace($resultado)) {
                $resultado = "Operacion ejecutada. No se recibio salida de texto."
            }

            $outputControl.Clear()
            $outputControl.AppendText("WINDOWS CLEANER 2.0`r`n")
            $outputControl.AppendText("==============================================`r`n")
            $outputControl.AppendText("Fecha: $(Get-Date)`r`n`r`n")
            $outputControl.AppendText($resultado)
            $outputControl.WordWrap = $true
            $outputControl.SelectionStart = 0
            $outputControl.SelectionLength = 0
            $outputControl.ScrollToCaret()
        }
        catch {
            $outputControl.Clear()
            $outputControl.AppendText("ERROR AL EJECUTAR LA OPERACION`r`n`r`n")
            $outputControl.AppendText($_.Exception.Message)
        }
    }.GetNewClosure()

    $button.Add_Click($handler)
    $navPanel.Controls.Add($button)
}

# Acciones de diagnostico
$diagnosticoHardware = {
    Get-ProcessorInfo
    Get-MemoryInfo
    Get-StorageInfo
    Get-DiskHealth
}

$diagnosticoCompleto = {
    Write-Output "===== PROCESADOR ====="
    Get-ProcessorInfo

    Write-Output "`n===== MEMORIA ====="
    Get-MemoryInfo

    Write-Output "`n===== ALMACENAMIENTO ====="
    Get-StorageInfo

    Write-Output "`n===== ESTADO DE DISCOS ====="
    Get-DiskHealth

    Write-Output "`n===== PROCESOS ====="
    Get-ProcessInfo

    Write-Output "`n===== INICIO DE WINDOWS ====="
    Get-StartupInfo
}

$procesos = {
    Get-ProcessInfo
}

$inicio = {
    Get-StartupInfo
}

$reporte = {
    New-SystemReport
}

# Limpieza con confirmacion grafica
$limpieza = {
    $carpeta = $env:TEMP
    $limite = (Get-Date).AddDays(-7)

    Write-Output "===== LIMPIEZA DEL SISTEMA ====="
    Write-Output "Carpeta: $carpeta"
    Write-Output "Antiguedad minima: 7 dias"
    Write-Output ""

    $archivos = @(
        Get-ChildItem -LiteralPath $carpeta -File -Force -Recurse -ErrorAction SilentlyContinue |
        Where-Object { $_.LastWriteTime -lt $limite }
    )

    if ($archivos.Count -eq 0) {
        Write-Output "No hay archivos antiguos para limpiar."
        return
    }

    $bytes = ($archivos | Measure-Object -Property Length -Sum).Sum
    $mb = [math]::Round(($bytes / 1MB), 2)

    $mensaje = "Se encontraron $($archivos.Count) archivos antiguos.`n"
    $mensaje += "Espacio potencial: $mb MB.`n`n"
    $mensaje += "Â¿Deseas eliminarlos?"

    $confirmacion = [System.Windows.Forms.MessageBox]::Show(
        $mensaje,
        "Confirmar limpieza",
        [System.Windows.Forms.MessageBoxButtons]::YesNo,
        [System.Windows.Forms.MessageBoxIcon]::Warning
    )

    if ($confirmacion -ne [System.Windows.Forms.DialogResult]::Yes) {
        Write-Output "Operacion cancelada. No se elimino ningun archivo."
        return
    }

    $eliminados = 0
    $omitidos = 0

    foreach ($archivo in $archivos) {
        try {
            Remove-Item -LiteralPath $archivo.FullName -Force -ErrorAction Stop
            $eliminados++
        }
        catch {
            $omitidos++
        }
    }

    Write-Output "Limpieza finalizada."
    Write-Output "Archivos eliminados: $eliminados"
    Write-Output "Archivos omitidos: $omitidos"
    Write-Output "Espacio inicialmente identificado: $mb MB"
}

# Menu
Add-MenuButton "INICIO / DIAGNOSTICO" 150 $diagnosticoCompleto

Add-MenuButton "DIAGNOSTICO DE HARDWARE" 200 $diagnosticoHardware
Add-MenuButton "MONITOR DE PROCESOS" 250 $procesos
Add-MenuButton "PROGRAMAS DE INICIO" 300 $inicio
Add-MenuButton "LIMPIEZA DEL SISTEMA" 350 $limpieza
Add-MenuButton "GENERAR INFORME" 400 $reporte

# Boton salir
$salir = New-Object System.Windows.Forms.Button
$salir.Text = "SALIR"
$salir.Location = New-Object System.Drawing.Point(970, 17)
$salir.Anchor = "Top, Right"
$salir.Size = New-Object System.Drawing.Size(115, 40)
$salir.FlatStyle = "Flat"
$salir.FlatAppearance.BorderSize = 1
$salir.FlatAppearance.BorderColor = $acento
$salir.FlatAppearance.MouseOverBackColor = [System.Drawing.Color]::FromArgb(225, 35, 42)
$salir.BackColor = [System.Drawing.Color]::FromArgb(155, 20, 28)
$salir.ForeColor = $blanco
$salir.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$salir.Cursor = [System.Windows.Forms.Cursors]::Hand
$salir.Add_Click({ $form.Close() })
$top.Controls.Add($salir)

# Dashboard DevNull Red como pantalla inicial.
$titulo.Text = "DEVNULL-RED  //  WINDOWS CLEANER 2.0"
$output.Clear()
$output.Visible = $false
$dashboardPanel.Visible = $true

[void]$form.ShowDialog()





