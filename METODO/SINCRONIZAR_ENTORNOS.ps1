#Requires -Version 7.0
<#
.SYNOPSIS
    Sincroniza de verdad: comprueba git y lista lo creado o modificado en los otros dos entornos.
.DESCRIPTION
    "Sincronízate" significa tres cosas: GitHub al día, leer los espacios de OpenCode y Pi, y dejar
    registro. Este script hace la lectura (solo lectura de esas carpetas) desde la última vez.
.PARAMETER NoActualizar
    No guarda la marca de tiempo; solo informa.
.EXAMPLE
    pwsh -File .\SINCRONIZAR_ENTORNOS.ps1
#>
[CmdletBinding()]
param([switch] $NoActualizar)

$ErrorActionPreference = 'Stop'
$metodo = $PSScriptRoot
$marcaPath = Join-Path $metodo 'sincronizacion.json'
$entornos = @(
    @{ Nombre = 'OpenCode'; Ruta = 'C:\Users\David\.opencode\opencodeworkplace' },
    @{ Nombre = 'Pi'; Ruta = 'C:\Users\David\.pi\piwork' }
)

$desde = (Get-Date).AddDays(-7)
if (Test-Path -LiteralPath $marcaPath) {
    try {
        $marca = Get-Content -LiteralPath $marcaPath -Raw | ConvertFrom-Json
        if ($marca.ultimaLectura) {
            $desde = [datetime]::Parse([string]$marca.ultimaLectura, [System.Globalization.CultureInfo]::InvariantCulture, [System.Globalization.DateTimeStyles]::RoundtripKind)
        }
    }
    catch { Write-Host "[AVISO] Marca ilegible; se usan 7 días" }
}

Write-Host ("== Sincronización · cambios desde {0:yyyy-MM-dd HH:mm} ==" -f $desde)

$total = 0
foreach ($e in $entornos) {
    Write-Host ""
    Write-Host ("--- {0}: {1}" -f $e.Nombre, $e.Ruta)
    if (-not (Test-Path -LiteralPath $e.Ruta)) {
        Write-Host "[AVISO] No existe la carpeta"
        continue
    }
    $cambios = Get-ChildItem -LiteralPath $e.Ruta -Recurse -File -Force -ErrorAction SilentlyContinue |
        Where-Object {
            $_.LastWriteTime -gt $desde -and
            $_.FullName -notlike '*\.git\*' -and
            $_.FullName -notlike '*node_modules*'
        } |
        Sort-Object LastWriteTime -Descending

    $total += $cambios.Count
    if ($cambios.Count -eq 0) { Write-Host "Sin cambios." }
    else {
        Write-Host ("{0} archivos modificados o creados:" -f $cambios.Count)
        $cambios | Select-Object -First 25 | ForEach-Object {
            Write-Host ("  {0:MM-dd HH:mm}  {1}" -f $_.LastWriteTime, $_.FullName.Replace($e.Ruta + '\', ''))
        }
        if ($cambios.Count -gt 25) { Write-Host ("  … y {0} más" -f ($cambios.Count - 25)) }
    }
}

if (-not $NoActualizar) {
    $nuevo = [pscustomobject]@{ ultimaLectura = (Get-Date).ToString('o') }
    $nuevo | ConvertTo-Json | Set-Content -LiteralPath $marcaPath -Encoding utf8
    Write-Host ""
    Write-Host ("Marca actualizada: {0}" -f $marcaPath)
}

Write-Host ""
Write-Host ("Total de cambios detectados: {0}" -f $total)
