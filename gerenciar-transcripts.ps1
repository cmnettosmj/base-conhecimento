# Script: Gerenciar e Organizar Transcrições
# Versão 1.0 - Análise e organização de arquivos extraídos

param(
    [Parameter(Mandatory=$false)]
    [ValidateSet("listar", "analisar", "limpar-duplicatas", "renomear-para-txt")]
    [string]$Acao = "listar",
    [string]$TranscriptDir = "C:\Users\cmnet\Desktop\base-conhecimento\raw\transcripts"
)

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "GERENCIADOR DE TRANSCRIÇÕES" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# Verificar se diretório existe
if (-not (Test-Path $TranscriptDir)) {
    Write-Host "ERRO: Diretorio nao encontrado: $TranscriptDir" -ForegroundColor Red
    exit 1
}

switch ($Acao) {
    "listar" {
        Write-Host "Listando transcrições em: $TranscriptDir`n" -ForegroundColor Yellow

        $files = Get-ChildItem $TranscriptDir -Filter "*.vtt", "*.txt" | Sort-Object LastWriteTime -Descending

        if ($files.Count -eq 0) {
            Write-Host "Nenhuma transcrição encontrada`n"
            exit 0
        }

        Write-Host "Total: $($files.Count) arquivo(s)`n" -ForegroundColor Green

        $totalSize = 0
        foreach ($file in $files) {
            $sizeKB = [math]::Round($file.Length / 1KB, 2)
            $totalSize += $file.Length
            $date = $file.LastWriteTime.ToString("dd/MM/yyyy HH:mm")
            Write-Host "$($file.Name)" -ForegroundColor White
            Write-Host "  Tamanho: $sizeKB KB | Data: $date" -ForegroundColor Gray
        }

        $totalMB = [math]::Round($totalSize / 1MB, 2)
        Write-Host "`nTamanho total: $totalMB MB`n" -ForegroundColor Cyan
    }

    "analisar" {
        Write-Host "Analisando transcrições..`n" -ForegroundColor Yellow

        $stats = @{
            vtt_count = 0
            txt_count = 0
            vtt_size = 0
            txt_size = 0
            oldest = $null
            newest = $null
        }

        $files = Get-ChildItem $TranscriptDir -Filter "*.vtt", "*.txt"

        foreach ($file in $files) {
            if ($file.Extension -eq ".vtt") {
                $stats.vtt_count++
                $stats.vtt_size += $file.Length
            } else {
                $stats.txt_count++
                $stats.txt_size += $file.Length
            }

            if ($null -eq $stats.oldest -or $file.LastWriteTime -lt $stats.oldest.LastWriteTime) {
                $stats.oldest = $file
            }
            if ($null -eq $stats.newest -or $file.LastWriteTime -gt $stats.newest.LastWriteTime) {
                $stats.newest = $file
            }
        }

        Write-Host "ESTATÍSTICAS:" -ForegroundColor Green
        Write-Host "  Arquivos VTT: $($stats.vtt_count) ($([math]::Round($stats.vtt_size / 1MB, 2)) MB)"
        Write-Host "  Arquivos TXT: $($stats.txt_count) ($([math]::Round($stats.txt_size / 1MB, 2)) MB)"
        Write-Host "  Total: $($stats.vtt_count + $stats.txt_count) arquivo(s)`n"

        if ($stats.oldest) {
            Write-Host "Mais antigo: $($stats.oldest.Name)" -ForegroundColor Gray
            Write-Host "  Data: $($stats.oldest.LastWriteTime.ToString('dd/MM/yyyy HH:mm'))"
        }

        if ($stats.newest) {
            Write-Host "`nMais recente: $($stats.newest.Name)" -ForegroundColor Gray
            Write-Host "  Data: $($stats.newest.LastWriteTime.ToString('dd/MM/yyyy HH:mm'))`n"
        }
    }

    "limpar-duplicatas" {
        Write-Host "Procurando duplicatas..`n" -ForegroundColor Yellow

        $files = Get-ChildItem $TranscriptDir -Filter "transcript_*" | Sort-Object Name

        # Agrupar por base name (sem extensão)
        $grupos = $files | Group-Object { $_.BaseName }

        $removidos = 0
        foreach ($grupo in $grupos) {
            if ($grupo.Count -gt 1) {
                Write-Host "Duplicata encontrada: $($grupo.Name)" -ForegroundColor Yellow
                Write-Host "  Arquivos:" -ForegroundColor Gray

                # Manter o mais recente, remover outros
                $orderedFiles = $grupo.Group | Sort-Object LastWriteTime -Descending
                for ($i = 0; $i -lt $orderedFiles.Count; $i++) {
                    $file = $orderedFiles[$i]
                    if ($i -eq 0) {
                        Write-Host "    [MANTER] $($file.Name) (mais recente)" -ForegroundColor Green
                    } else {
                        Write-Host "    [REMOVER] $($file.Name)" -ForegroundColor Red
                        try {
                            Remove-Item -Path $file.FullName -Force
                            $removidos++
                        }
                        catch {
                            Write-Host "      Erro ao remover: $_" -ForegroundColor Red
                        }
                    }
                }
                Write-Host ""
            }
        }

        Write-Host "Total removido: $removidos arquivo(s)`n" -ForegroundColor Cyan
    }

    "renomear-para-txt" {
        Write-Host "Verificando arquivo(s) VTT..`n" -ForegroundColor Yellow

        $vttFiles = Get-ChildItem $TranscriptDir -Filter "*.vtt"

        if ($vttFiles.Count -eq 0) {
            Write-Host "Nenhum arquivo VTT encontrado`n"
            exit 0
        }

        Write-Host "Encontrados $($vttFiles.Count) arquivo(s) VTT`n" -ForegroundColor Green

        foreach ($file in $vttFiles) {
            # Criar versão em TXT se não existir
            $txtName = $file.Name -replace '\.vtt$', '.txt'
            $txtPath = Join-Path $TranscriptDir $txtName

            if (Test-Path $txtPath) {
                Write-Host "SKIP: $txtName (ja existe)" -ForegroundColor Yellow
            } else {
                try {
                    # Ler VTT e converter para TXT (remover timestamps)
                    $content = Get-Content $file.FullName -Encoding UTF8
                    $lines = @()

                    foreach ($line in $content) {
                        # Pular linhas de timestamp e headers VTT
                        if (-not ($line -match "^WEBVTT|^00:|^-->|^$" )) {
                            if ($line.Trim()) {
                                $lines += $line
                            }
                        }
                    }

                    # Salvar como TXT
                    $lines | Out-File -FilePath $txtPath -Encoding UTF8 -Force
                    Write-Host "CRIAR: $txtName" -ForegroundColor Green
                }
                catch {
                    Write-Host "ERRO: $($file.Name) - $_" -ForegroundColor Red
                }
            }
        }

        Write-Host ""
    }
}

Write-Host "Operacao concluida!`n" -ForegroundColor Green
