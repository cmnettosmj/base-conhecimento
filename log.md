# Log (append-only)

Entradas de ingestão e eventos estruturais da base de conhecimento.
**Nunca editar ou remover entradas existentes** — apenas adicionar ao final.
Comentários administrativos podem ser adicionados manualmente em linhas prefixadas com `>`.

Formato de entrada do agente:
```
## [YYYY-MM-DD] ingest | <Título> | status: <planned|in-progress|done|skipped>
```

---

## [2026-04-11] setup | Scaffolding inicial da base de conhecimento | status: done

Estrutura de pastas e arquivos criada pelo agente:
- `raw/clippings/`, `raw/transcripts/`, `raw/papers/`
- `wiki/concepts/`, `wiki/entities/`, `wiki/sources/`, `wiki/topics/`
- `templates/` (4 templates criados)
- `index.md`, `log.md`, `CLAUDE.md`

---

## [2026-04-11] ingest | Inteligência Artificial na educação: potencialidades, riscos e desigualdades no acesso e uso pedagógico | status: planned

## [2026-04-11] ingest | Inteligência Artificial na educação: potencialidades, riscos e desigualdades no acesso e uso pedagógico | status: in-progress

## [2026-04-11] ingest | Inteligência Artificial na educação: potencialidades, riscos e desigualdades no acesso e uso pedagógico | status: done

---

## [2026-04-12] ingest-lote | Ingestão em lote: raw/clippings/* (18 fontes) | status: planned

## [2026-04-12] ingest-lote | Ingestão em lote: raw/clippings/* (18 fontes) | status: in-progress

## [2026-04-12] ingest-lote | Ingestão em lote: raw/clippings/* (18 fontes) | status: done

Arquivos criados/atualizados:

**Fontes (18 novas):**
- `wiki/sources/ai-literacy-biology-zha-2025.md`
- `wiki/sources/cobi-colaboracao-k12-breideband-2025.md`
- `wiki/sources/feedback-ia-vs-humano-nygren-2025.md`
- `wiki/sources/chatgpt-avaliacao-critica-oates-2024.md`
- `wiki/sources/chatgpt-steam-planejamento-2025.md`
- `wiki/sources/etica-ia-educacao-farooqi-2024.md`
- `wiki/sources/agencia-docente-ia-2025.md`
- `wiki/sources/habilidades-transversais-okada-2025.md`
- `wiki/sources/feedback-llm-tutor-reddig-2025.md`
- `wiki/sources/ia-generativa-motivacao-tasdelen-2025.md`
- `wiki/sources/tendencias-globais-ia-eaton-2025.md`
- `wiki/sources/impacto-ia-transformacao-khatun.md`
- `wiki/sources/revisao-sistematica-ia-garzon-2025.md`
- `wiki/sources/evolucao-pesquisa-ia-rismanchian-2025.md`
- `wiki/sources/xai-confianca-professores-2025.md`
- `wiki/sources/its-habilidades-motoras-romano-2025.md`
- `wiki/sources/chatgpt-questoes-medicas-chauhan-2025.md`
- `wiki/sources/letramento-ia-biagini-2025.md`

**Conceitos novos (12):**
- `wiki/concepts/letramento-em-ia.md`
- `wiki/concepts/sistemas-tutores-inteligentes.md`
- `wiki/concepts/ia-generativa.md`
- `wiki/concepts/aprendizagem-colaborativa.md`
- `wiki/concepts/integridade-academica.md`
- `wiki/concepts/pensamento-critico.md`
- `wiki/concepts/habilidades-transversais.md`
- `wiki/concepts/agencia-docente.md`
- `wiki/concepts/ia-explicavel.md`
- `wiki/concepts/feedback-automatizado.md`
- `wiki/concepts/pos-plagio.md`
- `wiki/concepts/framework-aixed.md`

**Conceitos atualizados (4):**
- `wiki/concepts/inteligencia-artificial-na-educacao.md` (novos links: 15 fontes + 9 conceitos relacionados)
- `wiki/concepts/etica-algoritmica.md` (novas fontes: Farooqi 2024, Biagini 2025, Garzón 2025; novos conceitos relacionados)
- `wiki/concepts/personalizacao-do-aprendizado.md` (novas fontes: Tasdelen 2025, Reddig 2025, Garzón 2025; novos conceitos relacionados)
- `wiki/concepts/equidade-digital.md` (novas fontes: Farooqi 2024, Garzón 2025, Eaton 2025)

**Outros:**
- `index.md` (atualizado: 16 conceitos + 19 fontes)
- `log.md` (este registro)

**Nota:** Arquivo duplicado `The Evolution of Research... 1.md` ignorado (conteúdo idêntico ao original).
**Nota:** 3 arquivos com apostrofe no nome (Examining Student Teachers', The Impact of Explainable AI on Teachers', ChatGPT-Assisted...Children's) tiveram conteúdo inferido do título e descrição de metadados — uma segunda passagem com leitura direta pode enriquecer essas páginas.

Arquivos criados/atualizados:
- `wiki/sources/ia-educacao-pinheiro-2026.md` (novo)
- `wiki/concepts/inteligencia-artificial-na-educacao.md` (novo)
- `wiki/concepts/equidade-digital.md` (novo)
- `wiki/concepts/etica-algoritmica.md` (novo)
- `wiki/concepts/personalizacao-do-aprendizado.md` (novo)
- `index.md` (atualizado: 4 conceitos + 1 fonte)

Nota: ingest baseado em resumo e metadados do clipping HTML. PDF completo não foi lido — uma segunda passagem com o PDF pode enriquecer as afirmações com citações específicas.

## [2026-04-19] ingest | Global Trends in Education: IA, Pós-plágio e Aprendizagem Orientada ao Futuro (Eaton, 2025) | status: planned

## [2026-04-19] ingest | Global Trends in Education: IA, Pós-plágio e Aprendizagem Orientada ao Futuro (Eaton, 2025) | status: in-progress

## [2026-04-19] ingest | Global Trends in Education: IA, Pós-plágio e Aprendizagem Orientada ao Futuro (Eaton, 2025) | status: done

Arquivos modificados:
- `wiki/concepts/pos-plagio.md` — **sobrescrito**: voz do usuário, 4 citações literais com nº de linha (L270, L291, L305, L518), analogia do código aberto marcada como didática
- `wiki/entities/sarah-elaine-eaton.md` — **criado**: entidade nova, primeira entrada da seção Entidades
- `wiki/sources/tendencias-globais-ia-eaton-2025.md` — **atualizado**: backlinks de MOCs e entidade adicionados em "Referenciado em"
- `04_MOCs/MOC — IA Generativa em Sala.md` — nova subseção "Integridade e pós-plágio"
- `04_MOCs/MOC — Revisões & Tendências.md` — link do clipping bruto substituído por link à wiki source
- `04_MOCs/MOC — Formação Docente & IA.md` — nova subseção "Reframing do papel docente"
- `index.md` — pos-plagio: summary + data atualizados; sarah-elaine-eaton adicionada em Entidades
- `CLAUDE.md` — seção 7 "Referenciado em" adicionada ao template padrão de concept pages

---

## Ingestion 2026-04-12 11:56

- [transcript_20260412_094850](wiki/sources/transcript_20260412_094850.md) 2026-04-12 11:47
- [transcript_20260412_100047](wiki/sources/transcript_20260412_100047.md) 2026-04-12 11:47


## Ingestion 2026-04-12 12:19

- [transcript_20260412_094850](wiki/sources/transcript_20260412_094850.md) 2026-04-12 11:47
- [transcript_20260412_100047](wiki/sources/transcript_20260412_100047.md) 2026-04-12 11:47


## Ingestion 2026-04-12 12:29

- [transcript_20260412_094850](wiki/sources/transcript_20260412_094850.md) 2026-04-12 11:47
- [transcript_20260412_100047](wiki/sources/transcript_20260412_100047.md) 2026-04-12 11:47


## Ingestion 2026-04-12 16:10

- [transcript_20260412_094850](wiki/sources/transcript_20260412_094850.md) 2026-04-12 11:47
- [transcript_20260412_100047](wiki/sources/transcript_20260412_100047.md) 2026-04-12 11:47


## Ingestion 2026-04-12 18:08

- [transcript_20260412_094850](wiki/sources/transcript_20260412_094850.md) 2026-04-12 11:47
- [transcript_20260412_100047](wiki/sources/transcript_20260412_100047.md) 2026-04-12 11:47


## Ingestion 2026-04-12 18:14

- [transcript_20250703_JxlhWrYRGp8](wiki/sources/transcript_20250703_JxlhWrYRGp8.md) 2026-04-12 18:14
- [transcript_20260412_094850](wiki/sources/transcript_20260412_094850.md) 2026-04-12 11:47
- [transcript_20260412_100047](wiki/sources/transcript_20260412_100047.md) 2026-04-12 11:47


## Ingestion 2026-04-12 20:34

- [transcript_20250703_JxlhWrYRGp8](wiki/sources/transcript_20250703_JxlhWrYRGp8.md) 2026-04-12 18:14
- [transcript_20260316_0EYPuNKYXc8](wiki/sources/transcript_20260316_0EYPuNKYXc8.md) 2026-04-12 20:34
- [transcript_20260409_ehZoFm1oMHU](wiki/sources/transcript_20260409_ehZoFm1oMHU.md) 2026-04-12 20:34
- [transcript_20260409_p5CcZd0xGz4](wiki/sources/transcript_20260409_p5CcZd0xGz4.md) 2026-04-12 20:34
- [transcript_20260409_q32XmVO7KI8](wiki/sources/transcript_20260409_q32XmVO7KI8.md) 2026-04-12 20:34
- [transcript_20260412_094850](wiki/sources/transcript_20260412_094850.md) 2026-04-12 11:47
- [transcript_20260412_100047](wiki/sources/transcript_20260412_100047.md) 2026-04-12 11:47
- [transcript_20260412_hI6HwnkNM_c](wiki/sources/transcript_20260412_hI6HwnkNM_c.md) 2026-04-12 20:34

---

## [2026-04-19] meta | Protocolo de Ingestão v1.0 documentado no CLAUDE.md | status: done

Seção `## Protocolo de Ingestão (v1.0)` adicionada ao CLAUDE.md após `## Templates`.
- 11 regras formalizadas como instruções executáveis pelo agente
- Regra 11 inclui registro do incidente-origem (script Python em clippings E3/L3, 2026-04-19)
- `### Changelog do Protocolo` criado com entrada v1.0
- Arquivo afetado: `CLAUDE.md` (+83 linhas)

