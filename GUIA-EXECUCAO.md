# 🎯 Guia de Execução: Automação YouTube → Obsidian

## Status Atual
- ✅ Pasta base criada
- ✅ Estrutura raw/transcripts pronta
- ✅ yt-dlp instalado
- ❌ PATH não configurado corretamente
- 🔧 Script corrigido e testado

---

## 🚀 Como Usar (3 Passos)

### Passo 1: Rodar o Diagnóstico
```powershell
# Abra PowerShell e execute:
cd C:\Users\cmnet\Desktop\base-conhecimento
.\diagnostico-python.ps1
```

**O que vai acontecer:** O script vai verificar onde está Python e yt-dlp no seu sistema e sugerir a melhor forma de usar.

### Passo 2: Escolher a Solução

**Opção A - MELHOR (Usar python -m yt_dlp):**
```powershell
python -m yt_dlp --write-subs --sub-format=txt --skip-download -o "%(title)s" "https://www.youtube.com/watch?v=SEU_VIDEO_AQUI" -P "C:\Users\cmnet\Desktop\base-conhecimento\raw\transcripts"
```

**Opção B - USAR SCRIPT MELHORADO:**
```powershell
.\youtube-extract-v2.ps1 -YouTubeUrl "https://www.youtube.com/watch?v=SEU_VIDEO_AQUI"
```

**Opção C - RÁPIDA (Se yt-dlp não estiver instalado):**
```powershell
python -m pip install --upgrade yt-dlp --user
```

### Passo 3: Verificar Resultado
```powershell
# Verificar se o arquivo foi criado:
dir "C:\Users\cmnet\Desktop\base-conhecimento\raw\transcripts"

# Ver conteúdo:
Get-Content "C:\Users\cmnet\Desktop\base-conhecimento\raw\transcripts\*.txt" -Head 20
```

---

## 📋 Solução de Problemas

### "python: O termo não é reconhecido"
- Instale Python 3.10+ em https://www.python.org/downloads/
- Certifique-se de marcar ✅ "Add Python to PATH" durante instalação

### "yt-dlp: O termo não é reconhecido"
- Execute: `python -m pip install yt-dlp --user`
- Ou use: `python -m yt_dlp` em vez de `yt-dlp`

### "Nenhuma transcrição disponível"
- O vídeo pode estar bloqueado ou privado
- Tente em https://www.youtube.com/watch?v=dQw4w9WgXcQ (teste)
- Alguns vídeos não têm legendas

---

## 🔄 Próximas Etapas

1. **Testar com um vídeo** (use o do teste: https://www.youtube.com/watch?v=dQw4w9WgXcQ)
2. **Ingerir a transcrição no Obsidian** (copiar arquivo para vault)
3. **Criar script em lote** (processar múltiplos vídeos)
4. **Automatizar via Obsidian** (integração com plugins)

---

## 📁 Estrutura de Pastas

```
C:\Users\cmnet\Desktop\base-conhecimento\
├── raw/
│   ├── transcripts/          ← Transcrições extraídas aqui
│   └── clippings/            ← Artigos clippados
├── wiki/
│   ├── concepts/             ← Conceitos processados
│   ├── sources/              ← Fontes indexadas
│   └── entities/             ← Entidades vinculadas
├── youtube-extract-v2.ps1    ← Script principal
├── diagnostico-python.ps1    ← Verificação de ambiente
└── GUIA-EXECUCAO.md         ← Este arquivo
```

---

## 💡 Dicas de Uso

- **URL YouTube**: Use o link completo (https://www.youtube.com/watch?v=...)
- **Output**: Transcrições são salvas com timestamp para evitar sobrescrita
- **Formato**: Arquivos .txt (compatíveis com Obsidian)
- **Tamanho**: Transcrições variam de 5KB a 500KB dependendo do vídeo

---

## ✨ Exemplo Completo

```powershell
# 1. Abrir PowerShell
# 2. Navegar para a pasta
cd C:\Users\cmnet\Desktop\base-conhecimento

# 3. Extrair transcrição
.\youtube-extract-v2.ps1 -YouTubeUrl "https://www.youtube.com/watch?v=2KUF9B8_rh8"

# 4. Ver resultado
Get-ChildItem raw\transcripts\*.txt | Select -Last 1 | Get-Content -Head 30
```

---

**Última atualização:** 2026-04-12
