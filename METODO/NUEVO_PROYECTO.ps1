#Requires -Version 7.0
<#
.SYNOPSIS
    Crea la estructura documental de un proyecto nuevo según el método de trabajo.

.DESCRIPTION
    Copia las plantillas de METODO\PLANTILLAS y crea la carpeta del proyecto con los documentos
    imprescindibles: documento maestro, estado actual, plan de fases, AGENTS.md del proyecto y la
    ficha de la fase 0.

    Por defecto no crea los registros (03, 04, 05) ni las siete fichas de fase: se añaden cuando
    el proyecto los necesita, tal como indica el método.

.PARAMETER Nombre
    Nombre del proyecto. Letras, números, guion y guion bajo. Sin espacios.

.PARAMETER RutaDestino
    Carpeta donde crear el proyecto. Por defecto: <carpeta de trabajo>\PROYECTOS.

.PARAMETER Registros
    Crea también 03_REGISTRO_DECISIONES.md, 04_REGISTRO_INCIDENCIAS.md y 05_REGISTRO_PRUEBAS.md.

.PARAMETER Historial
    Crea HISTORIAL_SESIONES.md, el registro acumulativo de sesiones.

.PARAMETER TodasLasFases
    Crea las siete fichas FASE_00 … FASE_06 en FASES\. Si no, solo FASE_00.

.EXAMPLE
    pwsh -File .\NUEVO_PROYECTO.ps1 -Nombre "MI_PROYECTO"

.EXAMPLE
    pwsh -File .\NUEVO_PROYECTO.ps1 -Nombre "MI_PROYECTO" -Registros -Historial -TodasLasFases
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory, Position = 0)]
    [string] $Nombre,

    [string] $RutaDestino,

    [switch] $Registros,

    [switch] $Historial,

    [switch] $TodasLasFases
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$PlantillasDir = Join-Path $PSScriptRoot 'PLANTILLAS'
if (-not (Test-Path -LiteralPath $PlantillasDir)) {
    throw "No encuentro la carpeta de plantillas: $PlantillasDir"
}

if ($Nombre -notmatch '^[A-Za-z0-9][A-Za-z0-9._-]{0,63}$') {
    throw "Nombre no válido: '$Nombre'. Usa letras, números, punto, guion y guion bajo (sin espacios)."
}

$Raiz = if ($RutaDestino) {
    $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($RutaDestino)
}
else {
    Join-Path (Split-Path -Parent $PSScriptRoot) 'PROYECTOS'
}

$Destino = Join-Path $Raiz $Nombre
if (Test-Path -LiteralPath $Destino) {
    throw "Ya existe la carpeta '$Destino'. Elige otro nombre; este script no sobrescribe nada."
}

$Hoy = Get-Date -Format 'yyyy-MM-dd'
$Titular = 'David'

$Valores = @{
    '{{PROYECTO}}' = $Nombre
    '{{FECHA}}'    = $Hoy
    '{{AUTOR}}'    = $Titular
}

function New-DesdePlantilla {
    param(
        [Parameter(Mandatory)] [string] $Plantilla,
        [Parameter(Mandatory)] [string] $DestinoArchivo,
        [hashtable] $Extra = @{}
    )

    $Origen = Join-Path $PlantillasDir $Plantilla
    if (-not (Test-Path -LiteralPath $Origen)) {
        throw "Falta la plantilla '$Origen'."
    }

    $Texto = Get-Content -LiteralPath $Origen -Raw -Encoding utf8
    foreach ($Clave in $Valores.Keys) {
        $Texto = $Texto.Replace($Clave, $Valores[$Clave])
    }
    foreach ($Clave in $Extra.Keys) {
        $Texto = $Texto.Replace($Clave, [string] $Extra[$Clave])
    }

    $Carpeta = Split-Path -Parent $DestinoArchivo
    if (-not (Test-Path -LiteralPath $Carpeta)) {
        New-Item -ItemType Directory -Path $Carpeta -Force | Out-Null
    }
    Set-Content -LiteralPath $DestinoArchivo -Value $Texto -Encoding utf8 -NoNewline
}

# --- Estructura ------------------------------------------------------------------------------
New-Item -ItemType Directory -Path $Destino -Force | Out-Null
foreach ($Sub in @('FASES', 'RESPALDOS', 'FUENTES_Y_DOCUMENTACION')) {
    New-Item -ItemType Directory -Path (Join-Path $Destino $Sub) -Force | Out-Null
}
foreach ($Sub in @('RESPALDOS', 'FUENTES_Y_DOCUMENTACION')) {
    Set-Content -LiteralPath (Join-Path $Destino "$Sub\.gitkeep") -Value '' -Encoding utf8 -NoNewline
}

# --- Documentos imprescindibles ---------------------------------------------------------------
$Creados = [System.Collections.Generic.List[string]]::new()

New-DesdePlantilla -Plantilla '00_DOCUMENTO_MAESTRO.md' -DestinoArchivo (Join-Path $Destino '00_DOCUMENTO_MAESTRO.md')
$Creados.Add('00_DOCUMENTO_MAESTRO.md')

New-DesdePlantilla -Plantilla '01_ESTADO_ACTUAL.md' -DestinoArchivo (Join-Path $Destino '01_ESTADO_ACTUAL.md')
$Creados.Add('01_ESTADO_ACTUAL.md')

New-DesdePlantilla -Plantilla '02_PLAN_DE_FASES.md' -DestinoArchivo (Join-Path $Destino '02_PLAN_DE_FASES.md')
$Creados.Add('02_PLAN_DE_FASES.md')

if ($Registros) {
    foreach ($Registro in @('03_REGISTRO_DECISIONES.md', '04_REGISTRO_INCIDENCIAS.md', '05_REGISTRO_PRUEBAS.md')) {
        New-DesdePlantilla -Plantilla $Registro -DestinoArchivo (Join-Path $Destino $Registro)
        $Creados.Add($Registro)
    }
}

# --- Instrucciones para IA --------------------------------------------------------------------
New-DesdePlantilla -Plantilla 'AGENTS_PROYECTO.md' -DestinoArchivo (Join-Path $Destino 'AGENTS.md')
$Creados.Add('AGENTS.md')

if ($Historial) {
    New-DesdePlantilla -Plantilla 'HISTORIAL_SESIONES.md' -DestinoArchivo (Join-Path $Destino 'HISTORIAL_SESIONES.md')
    $Creados.Add('HISTORIAL_SESIONES.md')
}

# --- Fichas de fase ---------------------------------------------------------------------------
$Fases = @(
    @{ Num = '00'; Titulo = 'Definición'; Archivo = 'FASE_00_DEFINICION.md'; Objetivo = 'Definir qué queremos conseguir, por qué, para quién y qué significa terminar.'; Gate = 'G0 · Aprobación del objetivo' },
    @{ Num = '01'; Titulo = 'Investigación y viabilidad'; Archivo = 'FASE_01_INVESTIGACION.md'; Objetivo = 'Recopilar información, estudiar alternativas, costes, limitaciones y riesgos.'; Gate = 'G1 · Aprobación de viabilidad' },
    @{ Num = '02'; Titulo = 'Diseño y planificación'; Archivo = 'FASE_02_DISENO.md'; Objetivo = 'Definir arquitectura, materiales, herramientas, procedimientos y presupuesto.'; Gate = 'G2 · Aprobación del diseño' },
    @{ Num = '03'; Titulo = 'Desarrollo o construcción'; Archivo = 'FASE_03_DESARROLLO.md'; Objetivo = 'Ejecutar el trabajo en tareas pequeñas, documentando cada avance.'; Gate = 'G3 · Revisión de entregables' },
    @{ Num = '04'; Titulo = 'Pruebas y corrección'; Archivo = 'FASE_04_PRUEBAS.md'; Objetivo = 'Comprobar resultados, detectar errores, investigar causas y corregir.'; Gate = 'G4 · Sin fallos críticos' },
    @{ Num = '05'; Titulo = 'Validación'; Archivo = 'FASE_05_VALIDACION.md'; Objetivo = 'Verificar que se cumplen los requisitos originales y que el resultado funciona.'; Gate = 'G5 · Aceptación humana' },
    @{ Num = '06'; Titulo = 'Cierre y mantenimiento'; Archivo = 'FASE_06_CIERRE.md'; Objetivo = 'Documentación final, copias de seguridad, instrucciones de uso y mantenimiento.'; Gate = 'G6 · Proyecto terminado' }
)

$FasesACrear = if ($TodasLasFases) { $Fases } else { $Fases[0..0] }

foreach ($Fase in $FasesACrear) {
    New-DesdePlantilla -Plantilla 'FASE_XX.md' `
        -DestinoArchivo (Join-Path $Destino ('FASES\' + $Fase.Archivo)) `
        -Extra @{
            '{{FASE_NUM}}'    = $Fase.Num
            '{{FASE_TITULO}}' = $Fase.Titulo
            '{{FASE_OBJETIVO}}' = $Fase.Objetivo
            '{{GATE}}'        = $Fase.Gate
        }
    $Creados.Add('FASES\' + $Fase.Archivo)
}

# --- Resumen ----------------------------------------------------------------------------------
Write-Host ''
Write-Host "Proyecto creado: $Destino" -ForegroundColor Green
Write-Host ''
Write-Host 'Documentos:' -ForegroundColor Cyan
foreach ($Archivo in $Creados) {
    Write-Host "  $Archivo"
}
Write-Host ''
Write-Host 'Siguiente paso:' -ForegroundColor Cyan
Write-Host '  1. Rellena 00_DOCUMENTO_MAESTRO.md (objetivo, resultado verificable, alcance y criterios de éxito).'
Write-Host '  2. Pide a David la aprobación del objetivo (gate G0) antes de seguir.'
Write-Host '  3. Con G0 aprobado, completa 02_PLAN_DE_FASES.md y abre la fase 1.'
Write-Host ''
Write-Host 'Recuerda: el script no aprueba nada; solo prepara el soporte documental.' -ForegroundColor DarkGray
