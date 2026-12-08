#Requires -Version 7.0
<#
.SYNOPSIS
    Comprueba que git está activo y que el repositorio de trabajo está sano y sincronizado.
.DESCRIPTION
    Solo lectura. Verifica git, la raíz del repositorio, el remoto, la rama, el estado del árbol y
    (si hay red) la divergencia con origin. Devuelve código 0 si lo esencial está bien.
.EXAMPLE
    pwsh -File .\VERIFICAR_GIT.ps1
#>
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$fallos = 0
$avisos = 0

function Informe([string] $estado, [string] $texto) {
    Write-Host ("[{0}] {1}" -f $estado, $texto)
}

Write-Host "== Verificación de git =="

try {
    $version = git --version
    Informe 'OK' $version
}
catch {
    Informe 'FALLO' 'git no está disponible en PATH'
    exit 1
}

try {
    $root = (git -C $repo rev-parse --show-toplevel 2>$null)
    if ($root -and ((Resolve-Path -LiteralPath $root).Path -eq (Resolve-Path -LiteralPath $repo).Path)) {
        Informe 'OK' "Raíz del repositorio: $root"
    }
    else {
        Informe 'FALLO' "La raíz no coincide: $root"
        $fallos++
    }
}
catch {
    Informe 'FALLO' 'Esta carpeta no es un repositorio git'
    exit 1
}

$remoto = (git -C $repo remote get-url origin 2>$null)
if ($remoto) { Informe 'OK' "Remoto: $remoto" }
else { Informe 'FALLO' 'No hay remoto origin'; $fallos++ }

$rama = (git -C $repo rev-parse --abbrev-ref HEAD)
if ($rama -eq 'main') { Informe 'OK' "Rama: $rama" }
else { Informe 'AVISO' "Rama inesperada: $rama"; $avisos++ }

$estado = (git -C $repo status --porcelain)
if (-not $estado) { Informe 'OK' 'Árbol de trabajo limpio' }
else {
    $cuenta = ($estado -split "`n" | Where-Object { $_ }).Count
    Informe 'AVISO' "Hay $cuenta cambios sin commitear"
    $avisos++
}

$fetchOk = $false
try {
    git -C $repo fetch --prune origin 2>$null | Out-Null
    $fetchOk = ($LASTEXITCODE -eq 0)
}
catch { $fetchOk = $false }

if ($fetchOk) {
    $ahead = [int](git -C $repo rev-list --count 'HEAD..@{u}' 2>$null)
    $behind = [int](git -C $repo rev-list --count '@{u}..HEAD' 2>$null)
    if ($ahead -eq 0 -and $behind -eq 0) { Informe 'OK' 'Sincronizado con origin/main' }
    else {
        Informe 'AVISO' "Divergencia: $ahead por subir, $behind por bajar"
        $avisos++
    }
}
else {
    Informe 'AVISO' 'No se pudo consultar el remoto (red o credenciales)'
    $avisos++
}

Write-Host ""
Write-Host ("Resumen: {0} fallos, {1} avisos" -f $fallos, $avisos)
exit $(if ($fallos -gt 0) { 1 } else { 0 })
