param(
    [Parameter(Mandatory=$true)]
    [string]$YouTubeUrl,
    
    [string]$OutputDir = "C:\Users\cmnet\Desktop\base-conhecimento\raw\transcripts"
)

# Extrai a transcrição
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$outputFile = "$OutputDir\transcript_$timestamp.txt"

Write-Host "Extraindo transcrição de: $YouTubeUrl"
yt-dlp --write-subs --sub-format=txt --skip-download -o "%(title)s" "$YouTubeUrl" -P "$OutputDir"

Write-Host "Transcrição salva em: $outputFile"
