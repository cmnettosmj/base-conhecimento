# Script: Diagnóstico de Python + yt-dlp
# Objetivo: Identificar configuração e sugerir soluções

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "DIAGNOSTICO: Python + yt-dlp" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# 1. Python no PATH
Write-Host "1. Procurando Python no PATH..." -ForegroundColor Yellow
$pythonInPath = Get-Command python -ErrorAction SilentlyContinue
if ($pythonInPath) {
    Write-Host "   ENCONTRADO: $($pythonInPath.Source)" -ForegroundColor Green
    python --version
} else {
    Write-Host "   NAO encontrado no PATH" -ForegroundColor Red
}

# 2. Python em locais padrão
Write-Host "`n2. Procurando Python em instalacoes padroes..." -ForegroundColor Yellow
$pythonPaths = @(
    "C:\Users\cmnet\AppData\Local\Programs\Python\Python314\python.exe",
    "C:\Users\cmnet\AppData\Local\Programs\Python\Python310\python.exe",
    "C:\Program Files\Python314\python.exe",
    "C:\Program Files\Python310\python.exe"
)

$foundPython = $null
foreach ($path in $pythonPaths) {
    if (Test-Path $path) {
        Write-Host "   ENCONTRADO: $path" -ForegroundColor Green
        & $path --version
        $foundPython = $path
        break
    }
}

if (-not $foundPython) {
    Write-Host "   Nenhuma instalacao encontrada" -ForegroundColor Yellow
}

# 3. yt-dlp no PATH
Write-Host "`n3. Procurando yt-dlp..." -ForegroundColor Yellow
$ytDlpInPath = Get-Command yt-dlp -ErrorAction SilentlyContinue
if ($ytDlpInPath) {
    Write-Host "   ENCONTRADO: $($ytDlpInPath.Source)" -ForegroundColor Green
    yt-dlp --version
} else {
    Write-Host "   NAO encontrado no PATH" -ForegroundColor Red
}

# 4. yt-dlp via python -m
Write-Host "`n4. Testando 'python -m yt_dlp'..." -ForegroundColor Yellow
try {
    $output = python -m yt_dlp --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "   FUNCIONA: $output" -ForegroundColor Green
    } else {
        Write-Host "   Erro ao executar" -ForegroundColor Red
        Write-Host "   Mensagem: $output" -ForegroundColor Gray
    }
}
catch {
    Write-Host "   Erro: $_" -ForegroundColor Red
}

# 5. pip
Write-Host "`n5. Procurando pip..." -ForegroundColor Yellow
$pipInPath = Get-Command pip -ErrorAction SilentlyContinue
if ($pipInPath) {
    Write-Host "   ENCONTRADO: $($pipInPath.Source)" -ForegroundColor Green
    pip --version
} else {
    Write-Host "   NAO encontrado" -ForegroundColor Red
    Write-Host "   Tentando via 'python -m pip'..." -ForegroundColor Yellow
    try {
        python -m pip --version
        if ($LASTEXITCODE -eq 0) {
            Write-Host "   FUNCIONA via 'python -m pip'" -ForegroundColor Green
        }
    }
    catch {
        Write-Host "   pip nao disponivel" -ForegroundColor Red
    }
}

# 6. Pacotes instalados
Write-Host "`n6. Pacotes Python (relevantes)..." -ForegroundColor Yellow
try {
    $output = python -m pip list 2>&1
    if ($output) {
        $packages = $output | Select-String "yt-dlp|certifi|urllib"
        if ($packages) {
            foreach ($pkg in $packages) {
                Write-Host "   $pkg" -ForegroundColor Green
            }
        } else {
            Write-Host "   yt-dlp nao encontrado em pacotes" -ForegroundColor Yellow
        }
    }
}
catch {
    Write-Host "   Erro ao listar pacotes" -ForegroundColor Red
}

# Recomendações
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "RECOMENDACOES:" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

Write-Host "Se Python foi encontrado, execute:" -ForegroundColor Green
Write-Host "  python -m pip install --upgrade yt-dlp" -ForegroundColor Gray

Write-Host "`nPara testar extracao de transcricao:" -ForegroundColor Cyan
Write-Host "  cd C:\Users\cmnet\Desktop\base-conhecimento" -ForegroundColor Gray
Write-Host "  .\youtube-extract-v3.ps1 -YouTubeUrl 'https://www.youtube.com/watch?v=VIDEOID'" -ForegroundColor Gray

Write-Host "`n"
