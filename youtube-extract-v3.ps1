# Script: Extração de Transcrições YouTube para Base de Conhecimento
# Versão 3.0 - Lógica simplificada e robusta

param(
    [Parameter(Mandatory=$true)]
    [string]$YouTubeUrl,
    [string]$OutputDir = "C:\Users\cmnet\Desktop\base-conhecimento\raw\transcripts"
)

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "EXTRATOR DE TRANSCRICOES YOUTUBE" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# 1. Verificar se URL é válida
if (-not ($YouTubeUrl -match "youtube\.com|youtu\.be")) {
    Write-Host "ERRO: URL nao parece ser um video do YouTube" -ForegroundColor Red
    exit 1
}

# 2. Criar diretório de saída se não existir
if (-not (Test-Path $OutputDir)) {
    Write-Host "Criando diretorio: $OutputDir" -ForegroundColor Cyan
    New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null
}

# 3. Tentar encontrar yt-dlp - MÉTODO 1: via python -m
Write-Host "Testando: python -m yt_dlp" -ForegroundColor Yellow
try {
    $testResult = python -m yt_dlp --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "   OK - yt-dlp encontrado via Python" -ForegroundColor Green
        $useModuleCall = $true
        $ytDlpCmd = "python"
        $ytDlpArgs = @("-m", "yt_dlp")
    } else {
        $useModuleCall = $false
    }
}
catch {
    $useModuleCall = $false
}

# 4. Se método 1 falhou, tentar MÉTODO 2: yt-dlp direto
if (-not $useModuleCall) {
    Write-Host "Testando: yt-dlp direto" -ForegroundColor Yellow
    $ytDlpCmd = Get-Command yt-dlp -ErrorAction SilentlyContinue

    if ($ytDlpCmd) {
        Write-Host "   OK - yt-dlp encontrado no PATH" -ForegroundColor Green
        $ytDlpCmd = $ytDlpCmd.Source
        $ytDlpArgs = @()
    } else {
        Write-Host "ERRO: yt-dlp nao encontrado" -ForegroundColor Red
        Write-Host "Execute: python -m pip install yt-dlp" -ForegroundColor Yellow
        exit 1
    }
}

# 5. Preparar filename
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$baseName = "transcript_$timestamp"

Write-Host "`nIniciando extracao..." -ForegroundColor Green
Write-Host "URL: $YouTubeUrl"
Write-Host "Destino: $OutputDir`n"

# 6. Executar yt-dlp
try {
    if ($useModuleCall) {
        # Executar como módulo Python
        & python -m yt_dlp --write-subs --sub-format=txt --skip-download -o "$baseName" "$YouTubeUrl" -P "$OutputDir" 2>&1
    } else {
        # Executar como comando direto
        & $ytDlpCmd --write-subs --sub-format=txt --skip-download -o "$baseName" "$YouTubeUrl" -P "$OutputDir" 2>&1
    }

    if ($LASTEXITCODE -ne 0) {
        Write-Host "`nERRO: yt-dlp retornou codigo de erro: $LASTEXITCODE" -ForegroundColor Red
        exit 1
    }

    # 7. Verificar se arquivo foi criado
    Start-Sleep -Milliseconds 500
    $files = Get-ChildItem "$OutputDir" -Filter "${baseName}*" -ErrorAction SilentlyContinue

    if ($files) {
        Write-Host "`nSUCESSO!" -ForegroundColor Green
        Write-Host "Arquivo(s) criado(s):`n"
        foreach ($file in $files) {
            $sizeKB = [math]::Round($file.Length / 1KB, 2)
            Write-Host "   Nome: $($file.Name)" -ForegroundColor Green
            Write-Host "   Tamanho: $sizeKB KB" -ForegroundColor Green
            Write-Host "   Caminho: $($file.FullName)" -ForegroundColor Gray
            Write-Host ""
        }

        # 8. Preview do arquivo
        if ($files[0]) {
            Write-Host "Preview (primeiras 10 linhas):" -ForegroundColor Cyan
            Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
            Get-Content $files[0].FullName -TotalCount 10 | ForEach-Object {
                Write-Host "  $_" -ForegroundColor White
            }
            Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
        }
    } else {
        Write-Host "`nAVISO: Nenhum arquivo foi criado" -ForegroundColor Yellow
        Write-Host "Possíveis causas:" -ForegroundColor Yellow
        Write-Host "  - Video nao tem transcricao disponível" -ForegroundColor Gray
        Write-Host "  - URL esta incorreta ou video foi removido" -ForegroundColor Gray
        Write-Host "  - Problema de conexao ou timeout" -ForegroundColor Gray
        exit 1
    }
}
catch {
    Write-Host "`nERRO ao executar yt-dlp:" -ForegroundColor Red
    Write-Host "$_" -ForegroundColor Red
    exit 1
}

Write-Host "`nProcesso concluido!" -ForegroundColor Green
Write-Host "Proxo passo: importe os arquivos para seu Obsidian vault`n" -ForegroundColor Cyan
