function Dibujar-Encabezado-Git {
Clear-Host
$titulo = "=== JohaGit ==="
$anchoConsola = [Console]::WindowWidth
$espacios = [Math]::Max(0, [int](($anchoConsola - $titulo.Length) / 2))
Write-Host (" " * $espacios) -NoNewline
Write-Host $titulo -ForegroundColor Magenta -BackgroundColor Black
Write-Host ("-" * $anchoConsola) -ForegroundColor DarkGray
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
Write-Host "[!] Git no encontrado en el PATH." -ForegroundColor Red
Exit
}

$global:RutaActual = Get-Location
$opcionesMenu = @()
$global:SelectedIndex = 0

while ($true) {
Dibujar-Encabezado-Git
Write-Host " Directorio Actual: " -NoNewline
Write-Host $global:RutaActual -ForegroundColor Yellow

$esGit = Test-Path (Join-Path $global:RutaActual ".git")

if (-not $esGit) {
Write-Host "`n [!] Directorio NO es un repositorio Git.`n" -ForegroundColor Red
$opcionesMenu = @(
"1. Inicializar Repositorio (git init)",
"2. Salir de JohaGit"
)
} else {
$branch = (git branch --show-current 2>$null)
if ([string]::IsNullOrEmpty($branch)) { $branch = "Ninguna" }
$remote = (git remote get-url origin 2>$null)
if ([string]::IsNullOrEmpty($remote)) { $remote = "Ninguno" }
$statusRaw = (git status --porcelain 2>$null)
$cambiosPendientes = if ($statusRaw) { ($statusRaw | Measure-Object).Count } else { 0 }

Write-Host " Rama Activa: " -NoNewline; Write-Host $branch -ForegroundColor Green
Write-Host " Remoto: " -NoNewline; Write-Host $remote -ForegroundColor Cyan
Write-Host " Modificados: " -NoNewline; Write-Host $cambiosPendientes -ForegroundColor LightRed
Write-Host ("=" * [Console]::WindowWidth) -ForegroundColor DarkGray

$opcionesMenu = @(
"1. Añadir Todos los Cambios (git add .)",
"2. Hacer Commit (git commit -m)",
"3. Vincular a GitHub (git remote add origin)",
"4. Subir Cambios (git push origin)",
"5. Ver Estado Detallado (git status)",
"6. Forzar Rama 'main' (git branch -M main)",
"7. Salir"
)
}

Write-Host "`n Usa [ Arriba / Abajo ] y presiona ENTER:`n" -ForegroundColor Gray

for ($i = 0; $i -lt $opcionesMenu.Count; $i++) {
if ($i -eq $global:SelectedIndex) {
Write-Host " -> * $($opcionesMenu[$i]) " -ForegroundColor Black -BackgroundColor Magenta
} else {
Write-Host " $($opcionesMenu[$i])" -ForegroundColor LightGray
}
}

$tecla = [Console]::ReadKey($true)

if ($tecla.Key -eq "UpArrow") {
if ($global:SelectedIndex -gt 0) { $global:SelectedIndex-- }
}
elseif ($tecla.Key -eq "DownArrow") {
if ($global:SelectedIndex -lt ($opcionesMenu.Count - 1)) { $global:SelectedIndex++ }
}
elseif ($tecla.Key -eq "Enter") {
if (-not $esGit) {
if ($global:SelectedIndex -eq 0) {
Write-Host "`n[ Ejecutando ] git init..." -ForegroundColor Cyan
git init
Start-Sleep -Seconds 2
}
if ($global:SelectedIndex -eq 1) {
Clear-Host
Break
}
} else {
if ($global:SelectedIndex -eq 0) {
Write-Host "`n[ Ejecutando ] git add ...." -ForegroundColor Cyan
git add .
Write-Host "¡Cambios agregados!" -ForegroundColor Green
Start-Sleep -Seconds 1
}
elseif ($global:SelectedIndex -eq 1) {
Write-Host "`nMensaje del Commit: " -NoNewline -ForegroundColor Yellow
$mensaje = [Console]::ReadLine().Trim()
if (-not [string]::IsNullOrWhiteSpace($mensaje)) {
git commit -m $mensaje
}
Start-Sleep -Seconds 2
}
elseif ($global:SelectedIndex -eq 2) {
Write-Host "`nURL de GitHub: " -NoNewline -ForegroundColor Yellow
$urlRemoto = [Console]::ReadLine().Trim()
if (-not [string]::IsNullOrWhiteSpace($urlRemoto)) {
git remote remove origin 2>$null
git remote add origin $urlRemoto
Write-Host "¡Remoto añadido!" -ForegroundColor Green
}
Start-Sleep -Seconds 2
}
elseif ($global:SelectedIndex -eq 3) {
$ramaActual = (git branch --show-current)
if ([string]::IsNullOrEmpty($ramaActual)) { $ramaActual = "main" }
Write-Host "`n[ Ejecutando ] git push origin $ramaActual..." -ForegroundColor Cyan
git push -u origin $ramaActual
Write-Host "`nPresiona cualquier tecla..." -ForegroundColor Gray
[Console]::ReadKey($true) | Out-Null
}
elseif ($global:SelectedIndex -eq 4) {
Write-Host "`n=== ESTADO ===" -ForegroundColor Yellow
git status
Write-Host "`nPresiona cualquier tecla..." -ForegroundColor Gray
[Console]::ReadKey($true) | Out-Null
}
elseif ($global:SelectedIndex -eq 5) {
git branch -M main
Write-Host "Rama cambiada a main" -ForegroundColor Green
Start-Sleep -Seconds 1
}
elseif ($global:SelectedIndex -eq 6) {
Clear-Host
Break
}
}
$global:SelectedIndex = 0
}
}
