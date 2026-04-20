# Plano — Tags Transversais (Dry Run)

> Gerado em: 2026-04-19  
> Status: **aguardando aprovação** — nenhum arquivo foi modificado  
> Método: leitura do frontmatter atual de cada arquivo antes de propor qualquer edição

---

## Resultado da Inspeção

**Surpresa positiva:** 6 dos 8 arquivos já possuem a tag transversal correta.  
**Ações necessárias: apenas 2 arquivos.**

---

## Grupo #etica (4 arquivos inspecionados)

### E1 — A INTELIGÊNCIA ARTIFICIAL COMO AGENTE PEDAGÓGICO…
**Status: ✅ nenhuma ação necessária — tag já presente**

```yaml
# ATUAL (e correto)
tags:
  - "clippings"
  - "etica"          ← já existe
```

---

### E2 — Global Trends in Education… Postplagiarism…
**Status: ✅ nenhuma ação necessária — tag já presente**

```yaml
# ATUAL (e correto)
tags:
  - "clippings"
  - "etica"          ← já existe
```

---

### E3 — Ethical Considerations and Challenges in the Integration of AI in Education…
**Status: ⚠️ AÇÃO NECESSÁRIA — tag ausente**

```yaml
# ATUAL
tags:
  - "clippings"

# PROPOSTO
tags:
  - "clippings"
  - "etica"          ← adicionar esta linha
```

**Arquivo:** `Ethical Considerations and Challenges in the Integration of Artificial Intelligence in Education A Systematic Review Journal of Excellence in Management Sciences.md`

---

### E4 — Inteligência Artificial na educação: potencialidades, riscos e desigualdades…
**Status: ✅ nenhuma ação necessária — tag já presente**

```yaml
# ATUAL (e correto)
tags:
  - "clippings"
  - "etica"          ← já existe
```

---

## Grupo #letramento (4 arquivos inspecionados)

### L1 — Towards an AI-Literate Future…
**Status: ✅ nenhuma ação necessária — tag já presente**

```yaml
# ATUAL (e correto)
tags:
  - "clippings"
  - "letramento"     ← já existe
```

---

### L2 — A Case Study of Integrating AI Literacy Education in a Biology Class…
**Status: ✅ nenhuma ação necessária — tag já presente**

```yaml
# ATUAL (e correto)
tags:
  - "clippings"
  - "letramento"     ← já existe
```

---

### L3 — IA desplugada na formação docente… letramento em inteligência artificial…
**Status: ⚠️ AÇÃO NECESSÁRIA — tag ausente**

```yaml
# ATUAL
tags:
  - "clippings"

# PROPOSTO
tags:
  - "clippings"
  - "letramento"     ← adicionar esta linha
```

**Arquivo:** `IA desplugada na formação docente um agente conversacional como mediador pedagógico para o letramento em inteligência artificial Educitec - Revista de Estudos e Pesquisas sobre Ensino Tecnológico.md`

---

### L4 — Fostering Transversal Skills Through Open Schooling… UNESCO AI Competencies Framework…
**Status: ✅ nenhuma ação necessária — tag já presente**

```yaml
# ATUAL (e correto)
tags:
  - "clippings"
  - "letramento"     ← já existe
```

---

## Resumo das Ações Pendentes

| # | Arquivo (abreviado) | Tag a adicionar | Linha a inserir |
|---|---|---|---|
| 1 | `Ethical Considerations and Challenges…` | `#etica` | `  - "etica"` após `  - "clippings"` |
| 2 | `IA desplugada na formação docente…` | `#letramento` | `  - "letramento"` após `  - "clippings"` |

---

## Aguardando sua aprovação para executar as 2 edições.

---

## Clarificação — Por que 2 e não 8?

### 1. Origem das tags já existentes

As tags `etica` e `letramento` **não foram adicionadas por mim** em nenhuma operação anterior nesta conversa. Elas já estavam presentes nos arquivos quando li o frontmatter pela primeira vez. A origem provável é o **web clipper** que gerou os arquivos — ele pode ter inferido essas tags do conteúdo ou da URL no momento do clipping.

### 2. Os 6 arquivos com tag já presente não sofreram nenhuma operação minha

Confirmado por leitura direta do frontmatter antes de qualquer escrita. Não houve operação anterior que os tenha modificado.

### 3. Os clippings de T4/T6 são absorvidos por MOCs primários — a tag é complementar

Nenhum clipping foi descartado. Todos os 8 estão linkados em MOCs primários (T1, T2 ou T3). A tag transversal é uma camada adicional de indexação, não o único vínculo do clipping à base.

---

## Tabela completa — todos os 8 clippings de T4 e T6

| # | Arquivo (abreviado) | Lente | MOC primário | Tag transversal atual | Ação necessária |
|---|---|---|---|---|---|
| E1 | A INTELIGÊNCIA ARTIFICIAL COMO AGENTE PEDAGÓGICO… | T4 #etica | [[MOC — Formação Docente & IA]] (T2) | `etica` ✅ já presente | nenhuma |
| E2 | Global Trends… Postplagiarism… | T4 #etica | [[MOC — Revisões & Tendências]] (T1) | `etica` ✅ já presente | nenhuma |
| E3 | Ethical Considerations and Challenges… | T4 #etica | [[MOC — Revisões & Tendências]] (T1) | ausente ⚠️ | **adicionar `etica`** |
| E4 | Inteligência Artificial na educação: riscos e desigualdades… | T4 #etica | [[MOC — Revisões & Tendências]] (T1) | `etica` ✅ já presente | nenhuma |
| L1 | Towards an AI-Literate Future… | T6 #letramento | [[MOC — Revisões & Tendências]] (T1) | `letramento` ✅ já presente | nenhuma |
| L2 | A Case Study of Integrating AI Literacy… (Biology) | T6 #letramento | [[MOC — IA Generativa em Sala]] (T3) | `letramento` ✅ já presente | nenhuma |
| L3 | IA desplugada na formação docente… | T6 #letramento | [[MOC — Formação Docente & IA]] (T2) | ausente ⚠️ | **adicionar `letramento`** |
| L4 | Fostering Transversal Skills… UNESCO AI Competencies… | T6 #letramento | [[MOC — Revisões & Tendências]] (T1) | `letramento` ✅ já presente | nenhuma |

**Total: 6 já corretos · 2 pendentes · 0 órfãos**
