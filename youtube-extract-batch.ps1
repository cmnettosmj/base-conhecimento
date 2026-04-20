# Script: Extração em Lote de Transcrições YouTube
# Versão 1.0 - Processa múltiplos vídeos sequencialmente

param(
    [Parameter(Mandatory=$true)]
    [string]$UrlsFile,
    [string]$OutputDir = "C:\Users\cmnet\Desktop\base-conhecimento\raw\transcripts",
    [switch]$ContinueOnError
)

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "EXTRATOR EM LOTE - TRANSCRIÇÕES YOUTUBE" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# Verificar se arquivo de URLs existe
if (-not (Test-Path $UrlsFile)) {
    Write-Host "ERRO: Arquivo nao encontrado: $UrlsFile" -ForegroundColor Red
    exit 1
}

# Ler URLs do arquivo
$urls = @()
$lineNumber = 0
try {
    Get-Content $UrlsFile | ForEach-Object {
        $lineNumber++
        $line = $_.Trim()
        # Ignorar linhas vazias e comentários
        if ($line -and -not $line.StartsWith("#")) {
            $urls += @{
                url = $line
                line = $lineNumber
            }
        }
    }
}
catch {
    Write-Host "ERRO ao ler arquivo: $_" -ForegroundColor Red
    exit 1
}

if ($urls.Count -eq 0) {
    Write-Host "AVISO: Nenhuma URL valida encontrada no arquivo" -ForegroundColor Yellow
    exit 1
}

Write-Host "Arquivo: $UrlsFile"
Write-Host "URLs encontradas: $($urls.Count)`n"

# Estatísticas
$stats = @{
    total = $urls.Count
    success = 0
    failed = 0
    errors = @()
}

$startTime = Get-Date

# Processar cada URL
foreach ($item in $urls) {
    $url = $item.url
    $line = $item.line

    Write-Host "[$($stats.success + $stats.failed + 1)/$($stats.total)] Processando: $url" -ForegroundColor Yellow

    try {
        # Executar script de extração
        $extractScript = "C:\Users\cmnet\Desktop\base-conhecimento\youtube-extract-v3.ps1"

        if (-not (Test-Path $extractScript)) {
            throw "Script nao encontrado: $extractScript"
        }

        # Executar e capturar output
        $output = & $extractScript -YouTubeUrl $url -OutputDir $OutputDir 2>&1
        $exitCode = $LASTEXITCODE

        if ($exitCode -eq 0) {
            Write-Host "   [OK] Transcript extraido com sucesso" -ForegroundColor Green
            $stats.success++
        } else {
            Write-Host "   [ERRO] Falha na extracao (codigo: $exitCode)" -ForegroundColor Red
            $stats.failed++
            $stats.errors += @{
                url = $url
                line = $line
                reason = "Exit code $exitCode"
            }

            if (-not $ContinueOnError) {
                Write-Host "`nParando devido a erro. Use -ContinueOnError para ignorar falhas.`n" -ForegroundColor Yellow
                exit 1
            }
        }
    }
    catch {
        Write-Host "   [ERRO] Excecao: $_" -ForegroundColor Red
        $stats.failed++
        $stats.errors += @{
            url = $url
            line = $line
            reason = $_.Exception.Message
        }

        if (-not $ContinueOnError) {
            exit 1
        }
    }

    Write-Host ""
}

# Relatório final
$endTime = Get-Date
$duration = $endTime - $startTime

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "RELATORIO FINAL" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

Write-Host "Total de URLs: $($stats.total)" -ForegroundColor White
Write-Host "Sucesso: $($stats.success)" -ForegroundColor Green
Write-Host "Falhas: $($stats.failed)" -ForegroundColor Red
Write-Host "Taxa de sucesso: $(([math]::Round(($stats.success / $stats.total) * 100, 2)))%`n" -ForegroundColor Cyan

Write-Host "Tempo total: $([int]$duration.TotalSeconds) segundos`n" -ForegroundColor Gray

# Listar erros se houver
if ($stats.errors.Count -gt 0) {
    Write-Host "ERROS ENCONTRADOS:" -ForegroundColor Red
    foreach ($error in $stats.errors) {
        Write-Host "  Linha $($error.line): $($error.url)" -ForegroundColor Red
        Write-Host "    Motivo: $($error.reason)" -ForegroundColor Gray
    }
}

Write-Host "`nArquivos salvo em: $OutputDir`n" -ForegroundColor Cyan

# Exit code reflete sucesso/falha
if ($stats.failed -gt 0 -and -not $ContinueOnError) {
    exit 1
} else {
    exit 0
}
