# Extrator de Transcrições YouTube para Base de Conhecimento

## 🎯 Objetivo
Automatizar a extração de transcrições de vídeos do YouTube e organizá-las para uso em uma base de conhecimento Obsidian.

## 📋 Estrutura de Arquivos
```
base-conhecimento/
├── diagnostico-python.ps1           (Diagnostico: verifica Python + yt-dlp)
├── youtube-extract-v3.ps1           (Extração única: processa um vídeo)
├── youtube-extract-batch.ps1        (Extração em lote: múltiplos vídeos)
├── integrar-obsidian.ps1            (Integração: move arquivos para Obsidian)
├── urls-para-extrair.txt            (Lista de URLs a processar)
└── raw/
    └── transcripts/                 (Pasta onde os transcritos são salvos)
```

## 🚀 Como Usar

### 1️⃣ Verificar Instalação (Primeira Vez)
Execute o diagnóstico para confirmar que Python e yt-dlp estão instalados:

```powershell
cd C:\Users\cmnet\Desktop\base-conhecimento
.\diagnostico-python.ps1
```

Se yt-dlp não estiver instalado, execute:
```powershell
python -m pip install --upgrade yt-dlp
```

### 2️⃣ Extrair Um Único Vídeo
Para extrair a transcrição de um vídeo:

```powershell
.\youtube-extract-v3.ps1 -YouTubeUrl 'https://www.youtube.com/watch?v=VIDEO_ID'
```

A transcrição será salva em `raw/transcripts/` com um nome como:
- `transcript_20260412_120000.en.vtt` (formato WebVTT)
- `transcript_20260412_120000.en.txt` (formato texto simples)

### 3️⃣ Extrair Múltiplos Vídeos em Lote

**Passo 1: Preparar lista de URLs**

Edite `urls-para-extrair.txt` e adicione uma URL por linha:
```
# Comentários começam com #
https://www.youtube.com/watch?v=VIDEO_ID_1
https://www.youtube.com/watch?v=VIDEO_ID_2
https://www.youtube.com/watch?v=VIDEO_ID_3
```

**Passo 2: Executar batch processing**

```powershell
.\youtube-extract-batch.ps1 -UrlsFile .\urls-para-extrair.txt
```

Opções:
- `-ContinueOnError` - Continua mesmo se um vídeo falhar
- `-OutputDir` - Pasta de destino customizada

Exemplo completo:
```powershell
.\youtube-extract-batch.ps1 -UrlsFile .\urls-para-extrair.txt -ContinueOnError
```

### 4️⃣ Integrar com Obsidian

Após extrair os transcritos, importe-os para seu vault Obsidian:

```powershell
.\integrar-obsidian.ps1 -ObsidianVaultPath 'C:\Users\cmnet\OneDrive\Documentos\Obsidian\Seu-Vault'
```

Opções:
- `-SubfolderName` - Caminho dentro do vault (padrão: "Transcrições/YouTube")

Exemplo:
```powershell
.\integrar-obsidian.ps1 `
    -ObsidianVaultPath 'C:\Users\cmnet\OneDrive\Documentos\Obsidian\Base-Conhecimento' `
    -SubfolderName 'Recursos/Transcrições YouTube'
```

## 📊 Pipeline Completo (Exemplo)

```powershell
# 1. Preparar lista (editar urls-para-extrair.txt)

# 2. Extrair todos os transcritos
.\youtube-extract-batch.ps1 -UrlsFile .\urls-para-extrair.txt -ContinueOnError

# 3. Integrar ao Obsidian
.\integrar-obsidian.ps1 -ObsidianVaultPath 'C:\seu\vault\path'

# 4. No Obsidian: Refresh (Ctrl+R) para ver novos arquivos
```

## ✅ Formatos de Saída

Os scripts geram transcrições em dois formatos:

1. **`.vtt`** - WebVTT com timestamps
   - Útil para navegação no vídeo
   - Timestamps no formato [HH:MM:SS.mmm]

2. **`.txt`** - Texto puro
   - Fácil de ler e processar
   - Recomendado para análise em Obsidian

## 🔧 Troubleshooting

### "yt-dlp não encontrado"
```powershell
python -m pip install yt-dlp
```

### "Nenhum arquivo foi criado"
- Verifique se o vídeo tem transcrição disponível
- Teste a URL diretamente: `yt-dlp --list-subs 'URL'`
- Verifique conexão de internet

### "PowerShell não encontra o script"
Use o caminho completo:
```powershell
C:\Users\cmnet\Desktop\base-conhecimento\youtube-extract-v3.ps1 -YouTubeUrl 'https://...'
```

### Script bloqueia execução
Se PowerShell bloqueia a execução:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

## 📝 Notas Importantes

- **Vídeos sem transcrição**: Alguns vídeos não têm transcrição disponível (verificação automática)
- **Idiomas**: O script extrai transcrições no idioma disponível no vídeo
- **Warnings do ffmpeg**: Podem aparecer, mas não prejudicam a extração
- **Limites do YouTube**: Respeite os termos de serviço do YouTube

## 🎓 Próximos Passos

1. **Processamento de Texto**: Criar script para limpar e formatar transcrições
2. **Metadados**: Adicionar títulos, datas, links de origem em YAML front-matter
3. **Busca**: Usar Obsidian Search para encontrar transcrições por keyword
4. **Automação**: Agendar extrações recorrentes com Windows Task Scheduler

---

**Última atualização**: 12/04/2026
**Status**: ✅ Funcional e testado
