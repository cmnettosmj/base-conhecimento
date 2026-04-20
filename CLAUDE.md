# CLAUDE.md
**Project:** LLM-maintained Personal Wiki — initial setup

## Goal

- Build a small, LLM-maintained personal knowledge base for topics: AI in education, cooperative school management, pedagogy, educational technology.
- Initial target scale: ~30–50 sources (~100k words).
- The agent (Claude Code) is the maintainer. It must follow human-in-the-loop ingest rules and write all wiki content in Brazilian Portuguese (pt-BR).

---

## Global instructions for the agent

- This file (CLAUDE.md) is an implementation/spec for how you operate on this repo.
- All generated pages and outputs must be written in **Brazilian Portuguese (pt-BR)**.
- Use the ISO 8601 date format **YYYY-MM-DD** (e.g., 2026-04-11) for all dates in frontmatter, log entries, and any timestamps.
- Never delete files without explicit user confirmation. If deletion is proposed, write the proposed deletion action to `log.md` and ask for confirmation.
- This is a personal/local repo — do not assume git, CI, or external dependencies beyond Obsidian, Chrome Web Clipper, and Claude Code.

---

## Repository structure

```
raw/
  clippings/        # web-clipped articles (markdown)
  transcripts/      # interview/lecture transcripts (text/markdown)
  papers/           # academic papers (pdfs or extracted md)
wiki/
  concepts/         # concept pages (.md)
  entities/         # people, organizations, projects (.md)
  sources/          # canonical source pages (one per ingested source) (.md)
  topics/           # higher-level topic pages (.md)
templates/
  template_concept.md
  template_entity.md
  template_source.md
  template_comparison.md
.obsidian/          # optional Obsidian settings folder (empty or minimal)
index.md            # catalog by category (updated at each ingest)
log.md              # append-only chronological log (updated on each ingest)
CLAUDE.md           # this file
```

---

## Index and Log behavior

**index.md:**
- Organized by category: Concepts, Entities, Sources, Topics.
- Each item: link to page + one-line summary in Portuguese (pt-BR) + date of last update (YYYY-MM-DD).
- Must be updated atomically whenever a new source is ingested and integrated.

**log.md:**
- Append-only. Each ingest adds one entry.
- Entry format: `## [YYYY-MM-DD] ingest | <Título> | status: <planned|in-progress|done|skipped>`
- The agent must append each step and state transitions (e.g., planned → in-progress → done).
- All operations that modify the wiki must be logged (including proposed deletions, merge suggestions, or major rewrites). Do not delete log entries.

---

## Frontmatter and page conventions

Required YAML frontmatter for every wiki page:
- `title:` string
- `date:` YYYY-MM-DD (date of creation or last major update)
- `tags:` list (topical tags)
- `source:` relative path(s) to `raw/` item(s) or a short source identifier
- `summary:` one-paragraph summary in pt-BR

Optional fields:
- `author`
- `type:` one of [article, video, paper, book, transcript]
- `language`

- No `word_count` or internal citation fields required by default.
- File encoding: UTF-8, LF line endings.

---

## Page structure expectations (for generated pages)

- **Tone:** concise and didactic in Brazilian Portuguese (pt-BR).
- Standard structure for concept/entity/topic pages:
  1. **Definição** — short, clear.
  2. **Como funciona** — concise mechanisms or components.
  3. **Por que importa** — importance / implications / use cases.
  4. **Conceitos relacionados** — links to other wiki pages.
  5. **Fontes / Evidências** — point to `wiki/sources/` pages (relative paths).
  6. **Analogia** — one short analogy for technical terms (if helpful).
  7. **Referenciado em** — backlinks to MOCs and other wiki pages that cite this concept.

- For **source pages** (`wiki/sources/`):
  - Store bibliographic info, short summary, main claims, and extraction of named entities / concepts touched.
  - Link to any wiki pages it informs.

- **Comparison pages:**
  - Clear header summarizing the comparison question.
  - Table or bullet points comparing items with pros/cons and cited sources (relative links).

- Use Obsidian-friendly markdown (internal links as `[[path/to/page]]`; include frontmatter).

---

## Ingest workflow (human-reviewed, per-item)

1. User places a single source into `raw/` (clippings, transcripts, or papers).
2. User runs an ingest command: `"Ingestar: <filename>"` or via chat.
3. Agent reads the raw source and returns a short **ingest plan** in English and pt-BR:
   - Proposed summary (one paragraph in pt-BR).
   - Which existing pages it will update or link to (list).
   - New pages to create (list) and their proposed titles.
   - Estimated changes to `index.md` and `log.md`.
4. Human reviews the plan and responds with **"confirm"** or requests edits.
5. On "confirm", agent performs the ingest:
   - Create/update `wiki/sources/<slug>.md` with required frontmatter and page body in pt-BR.
   - Update or create affected concept/entity/topic pages (in pt-BR).
   - Update `index.md` (per rules above).
   - Append the `log.md` entry with status transitions.
6. Agent must commit each atomic change as a grouped operation (create source page + updates + index + log) and record it in `log.md`.

---

## Index update rule

- After ingest completes, `index.md` must include the new source and any new/updated pages. Summaries are one line (pt-BR).
- If an ingest changes a page's summary, update `index.md` entry for that page with new last-update date.

---

## Health-checks / Linting (on-demand)

- **Trigger:** when user writes exactly `"revisar base"` in chat.
- On trigger, agent runs health checks and returns a **plan of suggested fixes** (in pt-BR), not making changes until the user confirms.
- Health checks to include:
  - **Orphan pages** (pages with zero inbound links).
  - **Sources without associated concepts/entities** (sources not referenced from any concept/entity page).
  - **Contradictions:** detect statements that conflict across pages/sources (flag, summarize conflict, list evidence).
- Agent should propose actions (create link, create page, reconcile contradiction) and include confidence level.
- User must confirm before any automatic edits.

---

## Linking conventions

- Use relative links to wiki pages and raw sources.
- When mentioning sources in text, use bracketed link to `wiki/sources/<slug>.md`.
- Maintain backlinking: when a concept/entity page references a source, the source page should include that concept in its "Referenciado em" list.

---

## Templates (under `templates/`)

Provide ready-to-use templates in Portuguese (pt-BR). See `templates/` folder.

---

## Protocolo de Ingestão (v1.0)

Estas regras têm precedência sobre quaisquer hábitos ou padrões genéricos do agente.
Aplicam-se a toda operação que modifique arquivos no vault.

---

### Regra 1 — AUDIT-FIRST
Antes de qualquer ingest, leia o arquivo-fonte completo. Nunca produza resumo, afirmação ou citação sem ter lido o conteúdo real. Se o arquivo não puder ser lido (encoding, ausência de corpo, PDF não extraído), declare o problema explicitamente e ofereça opções ao usuário antes de prosseguir.

### Regra 2 — CITAÇÕES LITERAIS COM RASTREABILIDADE
Toda afirmação extraída de uma fonte deve ter uma das três formas:
- **Paráfrase rotulada**: "Segundo [Autor], ..." (sem aspas)
- **Citação literal**: blockquote com número de linha no formato `(L123)` ao final
- **Analogia didática**: blockquote marcado com `> **Nota:** analogia didática — não é afirmação do autor.`

Nunca misture as três formas sem rotulação explícita. O número de linha deve ser verificável no arquivo-fonte no momento da escrita.

### Regra 3 — BACKLINKS EXPLÍCITOS E BIDIRECIONAIS
Toda página wiki que citar outra deve ter seu nome adicionado à seção `## Referenciado em` da página citada. O agente não pode criar ou atualizar uma página conceito/entidade/fonte sem verificar e, se necessário, atualizar os backlinks nas páginas relacionadas na mesma operação.

### Regra 4 — VOZ BRASILEIRA DIRETA
Todo conteúdo gerado para `wiki/` e `index.md` deve ser escrito em português brasileiro (pt-BR), tom didático e direto. Evitar jargão acadêmico desnecessário. A abertura de páginas de conceito deve ser uma definição ativa ("X é o conceito que..."), não uma citação passiva.

### Regra 5 — ANALOGIAS MARCADAS
Toda analogia didática inserida em páginas wiki deve ser explicitamente marcada como tal com a nota:
`> **Nota:** analogia didática — não é tese/afirmação de [Autor].`
Analogias jamais devem aparecer no corpo de texto sem esse marcador.

### Regra 6 — GHOST LINKS (STUBS)
Wikilinks para páginas inexistentes (ghost links) só devem ser criados quando pelo menos 2 fontes distintas no vault citam o mesmo conceito. Links para páginas inexistentes com apenas 1 fonte devem ser deixados como texto simples, não como `[[wikilink]]`. O agente deve registrar ghost links criados no relatório de ingest.

### Regra 7 — PREVIEW OBRIGATÓRIO
Para qualquer operação de ingest:
- Se modificar **1–3 arquivos**: mostrar lista de mudanças e aguardar aprovação simples.
- Se modificar **4 ou mais arquivos**: executar dry-run completo com conteúdo BEFORE/AFTER para cada arquivo, aguardar aprovação explícita antes de qualquer escrita.
- Nunca executar escrita antes de receber "confirmar", "aprovado" ou equivalente explícito do usuário.

### Regra 8 — RELATÓRIO ESTRUTURADO PÓS-INGEST
Após cada ingest concluído, o agente deve produzir um relatório com:
1. Arquivos criados (lista com paths)
2. Arquivos modificados (lista com descrição da mudança)
3. Ghost links criados (lista)
4. Inconsistências detectadas mas não resolvidas (lista, se houver)
5. Sugestões para próximos ingests (opcional, máximo 3)

### Regra 9 — LOG COM CICLO DE ESTADO COMPLETO
Toda operação de ingest deve registrar três entradas em `log.md`, nesta ordem:
```
## [YYYY-MM-DD] ingest | <Título> | status: planned
## [YYYY-MM-DD] ingest | <Título> | status: in-progress
## [YYYY-MM-DD] ingest | <Título> | status: done
```
O agente nunca deve registrar apenas `done` sem as entradas anteriores. O log é append-only: nenhuma entrada existente pode ser removida ou editada.

### Regra 10 — TEMPLATE EVOLUTIVO
O arquivo `CLAUDE.md` é a memória persistente deste vault. Quando uma decisão estrutural nova for tomada durante uma sessão (novo campo de frontmatter, nova convenção de link, nova regra de voz), o agente deve propor uma atualização ao `CLAUDE.md` ao final da sessão, com preview e aprovação antes de executar. Toda atualização ao CLAUDE.md deve incluir uma entrada no `### Changelog do Protocolo` abaixo.

### Regra 11 — PROIBIÇÃO DE SCRIPTS EXTERNOS
O agente nunca deve usar scripts Python, Bash ou qualquer ferramenta externa para **editar** arquivos Markdown do vault. Leitura via Python é permitida apenas como contorno para arquivos com encoding problemático (ex.: nomes com U+2019 — apóstrofo curvo). Toda escrita e edição deve usar exclusivamente as ferramentas nativas (Edit, Write).

> **Origem desta regra (2026-04-19):** Durante edição em lote de tags frontmatter nos clippings T4/T6, o agente iniciou um script Python para editar `Ethical Considerations and Challenges...` (E3) e `IA desplugada na formação docente` (L3) antes de receber aprovação explícita. O usuário interrompeu a execução e estabeleceu esta regra. A cicatriz está registrada aqui para que futuros agentes entendam o *porquê* do guard-rail, não apenas o *o quê*.

---

### Changelog do Protocolo

| Versão | Data | Mudanças |
|--------|------|----------|
| v1.0 | 2026-04-19 | Criação inicial: 11 regras formalizadas a partir de decisões e incidentes da sessão de 2026-04-19. |

---

## Safety and governance

- Agent never removes files without user confirmation.
- Agent records every proposed structural change in `log.md`.
- Agent may propose automated scripts or CLI helpers but must not create or rely on new external tooling without user approval.
- This is a private, local repo. No external publishing unless user requests.

---

## Commands shorthand the agent should recognize (user inputs)

| Command | Action |
|---|---|
| `"Ingestar: <filename>"` | Start human-reviewed ingest for a single file |
| `"revisar base"` | Run health checks and propose fixes |
| `"status <filename>"` | Return last log entries and a brief status summary for that page |
| `"proposta deletar <filename>"` | Agent may propose deletion; must log and request explicit confirmation |
| `"listar orfãos"` | List orphan pages |
| `"listar fontes sem conceitos"` | List sources not referenced by any concept/entity |

---

## Examples of log entries (format)

```
## [2026-04-11] ingest | Título da Matéria X | status: planned
## [2026-04-11] ingest | Título da Matéria X | status: in-progress
## [2026-04-11] ingest | Título da Matéria X | status: done
```

---

## Localization

Although this CLAUDE.md is written in English for the agent, **all produced content** in `wiki/` and `index.md`/`log.md` entries and templates must use **Brazilian Portuguese (pt-BR)** unless the user requests otherwise.

---

*End of CLAUDE.md*
