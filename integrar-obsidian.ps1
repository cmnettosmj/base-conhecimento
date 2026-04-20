# Script: Integração com Obsidian
# Versão 1.0 - Organiza transcripts para vault Obsidian

param(
    [Parameter(Mandatory=$true)]
    [string]$TranscriptSourceDir = "C:\Users\cmnet\Desktop\base-conhecimento\raw\transcripts",
    [Parameter(Mandatory=$true)]
    [string]$ObsidianVaultPath,
    [string]$SubfolderName = "Transcrições/YouTube"
)

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "INTEGRACAO COM OBSIDIAN" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# Validar diretórios
if (-not (Test-Path $TranscriptSourceDir)) {
    Write-Host "ERRO: Diretorio de transcritos nao encontrado: $TranscriptSourceDir" -ForegroundColor Red
    exit 1
}

if (-not (Test-Path $ObsidianVaultPath)) {
    Write-Host "ERRO: Obsidian vault nao encontrado: $ObsidianVaultPath" -ForegroundColor Red
    exit 1
}

# Criar subpasta no vault se não existir
$targetFolder = Join-Path $ObsidianVaultPath $SubfolderName
if (-not (Test-Path $targetFolder)) {
    Write-Host "Criando pasta: $targetFolder" -ForegroundColor Cyan
    New-Item -ItemType Directory -Path $targetFolder -Force | Out-Null
}

# Listar arquivos de transcript
$transcripts = Get-ChildItem $TranscriptSourceDir -Filter "*.txt" -ErrorAction SilentlyContinue

if ($transcripts.Count -eq 0) {
    Write-Host "Nenhum transcript encontrado em: $TranscriptSourceDir" -ForegroundColor Yellow
    exit 0
}

Write-Host "Encontrados $($transcripts.Count) arquivo(s) de transcript`n"

# Processar cada transcript
$stats = @{
    copied = 0
    skipped = 0
}

foreach ($transcript in $transcripts) {
    $targetPath = Join-Path $targetFolder $transcript.Name

    if (Test-Path $targetPath) {
        Write-Host "SKIP: $($transcript.Name) (ja existe)" -ForegroundColor Yellow
        $stats.skipped++
    } else {
        try {
            Copy-Item -Path $transcript.FullName -Destination $targetPath -Force
            Write-Host "COPY: $($transcript.Name)" -ForegroundColor Green
            $stats.copied++
        }
        catch {
            Write-Host "ERRO: $($transcript.Name) - $_" -ForegroundColor Red
        }
    }
}

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "RESUMO" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

Write-Host "Copiados: $($stats.copied)" -ForegroundColor Green
Write-Host "Pulados: $($stats.skipped)" -ForegroundColor Yellow
Write-Host "Local no Obsidian: $targetFolder`n" -ForegroundColor Cyan

if ($stats.copied -gt 0) {
    Write-Host "Proxo passo: Refresh seu Obsidian vault para ver os novos arquivos`n" -ForegroundColor Green
}
