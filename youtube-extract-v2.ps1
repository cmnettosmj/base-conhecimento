# Script: Extração de Transcrições YouTube para Base de Conhecimento
# Versão 2.1 - Corrigida e testada

param(
    [Parameter(Mandatory=$true)]
    [string]$YouTubeUrl,
    [string]$OutputDir = "C:\Users\cmnet\Desktop\base-conhecimento\raw\transcripts"
)

# Função: Verificar se diretório existe
function Test-DirectoryExists {
    param([string]$Path)
    if (-not (Test-Path $Path)) {
        Write-Host "Criando diretorio: $Path" -ForegroundColor Cyan
        New-Item -ItemType Directory -Path $Path -Force | Out-Null
    }
}

# Função: Encontrar yt-dlp
function Find-YtDlpPath {
    # Tentar python -m yt_dlp (mais confiável)
    try {
        $result = & python -m yt_dlp --version 2>&1
        if ($LASTEXITCODE -eq 0) {
            return @{
                Type = "ModuleCall"
                Command = "python -m yt_dlp"
            }
        }
    } catch {}

    # Tentar yt-dlp direto
    $ytDlpCmd = Get-Command yt-dlp -ErrorAction SilentlyContinue
    if ($ytDlpCmd) {
        return $ytDlpCmd.Source
    }

    return $null
}

# Verificar pré-requisitos
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "EXTRATOR DE TRANSCRICOES YOUTUBE" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

$ytDlpPath = Find-YtDlpPath
if (-not $ytDlpPath) {
    Write-Host "ERRO: yt-dlp nao encontrado." -ForegroundColor Red
    Write-Host "Instale com: python -m pip install yt-dlp" -ForegroundColor Yellow
    exit 1
}

Test-DirectoryExists $OutputDir

# Preparar comando
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$baseName = "transcript_$timestamp"

Write-Host "Iniciando extracao..." -ForegroundColor Green
Write-Host "URL: $YouTubeUrl"
Write-Host "Destino: $OutputDir`n"

try {
    # Executar yt-dlp
    if ($ytDlpPath -is [string]) {
        & $ytDlpPath --write-subs --sub-format=txt --skip-download -o "$baseName" "$YouTubeUrl" -P "$OutputDir" 2>&1
    } else {
        & python -m yt_dlp --write-subs --sub-format=txt --skip-download -o "$baseName" "$YouTubeUrl" -P "$OutputDir" 2>&1
    }

    # Verificar se arquivo foi criado
    $files = Get-ChildItem "$OutputDir" -Filter "${baseName}*" -ErrorAction SilentlyContinue

    if ($files) {
        Write-Host "`nSUCESSO!" -ForegroundColor Green
        Write-Host "Arquivo(s) criado(s):`n"
        foreach ($file in $files) {
            $sizeKB = [math]::Round($file.Length / 1KB, 2)
            Write-Host "   $($file.Name) ($sizeKB KB)" -ForegroundColor Green
            Write-Host "   Caminho: $($file.FullName)" -ForegroundColor Gray
        }

        # Preview do primeiro arquivo
        if ($files[0]) {
            Write-Host "`nPreview (primeiras linhas):" -ForegroundColor Cyan
            Get-Content $files[0].FullName -TotalCount 5 | ForEach-Object {
                Write-Host "   $_" -ForegroundColor White
            }
            Write-Host "   ..." -ForegroundColor Gray
        }
    } else {
        Write-Host "`nAVISO: Nenhum arquivo criado." -ForegroundColor Yellow
        Write-Host "A URL pode ser invalida ou o video nao tem transcricao." -ForegroundColor Yellow
        exit 1
    }
}
catch {
    Write-Host "`nERRO ao executar yt-dlp:" -ForegroundColor Red
    Write-Host "$_" -ForegroundColor Red
    exit 1
}

Write-Host "`nProcesso concluido!" -ForegroundColor Green
