---
name: add-doc
description: Cria ou atualiza documentação no security-engineer-world em uma branch existente — identifica etapa/módulo, sanitiza dados sensíveis e risco de carreira/empresa, aplica o Design System e roda o gate de privacidade e build antes do commit.
argument-hint: "[instrução de onde/como adicionar + texto base]"
triggers:
  - user
---

Você vai criar ou atualizar documentação no repositório `security-engineer-world` (Docusaurus). Siga **todas** as etapas abaixo em ordem, sem pular nenhuma.

## Princípios inegociáveis

- **Conteúdo defensivo e educacional:** nunca incluir exploits funcionais, payloads ofensivos ou passo a passo de ataque.
- **Texto recebido = rascunho bruto:** todo texto passado no comando precisa ser auditado e sanitizado **antes** de ser gravado em qualquer arquivo.
- **Zero vazamento (privacidade, NDA e carreira):** nunca publicar dados pessoais, segredos, domínios/hosts não públicos, nomes de empresas em contexto interno (empregador atual/anterior, clientes, parceiros), nomes de times/projetos/sistemas proprietários, métricas internas ou trechos prejudiciais à carreira.
- **Menção pública apenas com fonte oficial:** citar empresa ou caso real somente quando for 100% público e documentado oficialmente (ex.: CVE público como Log4Shell, programa público de bug bounty). Só usar `<!-- denylist:allow <termo> -->` se o termo disparar a denylist e a menção for legitimamente pública.

---

## Etapa 1 — Contexto da branch e posicionamento na trilha

1. Ler `AGENTS.md` na branch atual.
2. Inspecionar o estado da branch para considerar todas as alterações já em andamento:
   - `git branch --show-current`
   - `git status`
   - `git diff --stat origin/develop...HEAD` (ou contra a branch base)
3. Mapear `docs/` e os arquivos `_category_.json` da etapa relevante para determinar:
   - **Etapa da trilha** (ex.: `docs/foundation/`, `docs/trained/`, `docs/laboratorio/`)
   - **Módulo/bloco** (`NN-nome-do-modulo/`) — criar novo bloco com `_category_.json` no padrão existente apenas se o pedido exigir
   - **Arquivo de destino** (editar página existente ou criar página nova com `sidebar_position` adequado)
4. Se houver **ambiguidade real** sobre etapa, módulo ou destino, perguntar à usuária antes de escrever.

---

## Etapa 2 — Sanitização antes de escrever

Analisar integralmente o texto fornecido no comando contra todas as categorias abaixo:

| Categoria | Exemplos que devem ser removidos ou anonimizados |
|---|---|
| **PII / dados pessoais** | E-mails reais, CPF, telefones, nomes de colegas/gestores, logins/usuários internos |
| **Segredos e infra privada** | Tokens, chaves, senhas, JWTs reais, IPs públicos, hosts internos (`.internal`, `.corp`, `.intranet`, `.lan`, `.priv`, `.private`), domínios corporativos não públicos, URLs de repos/Jira/Confluence/pipelines internos |
| **Contexto corporativo / NDA** | Nomes de empresas (atual, anteriores, clientes, parceiros), squads, times, produtos/serviços internos, arquiteturas proprietárias, métricas/SLAs confidenciais, trechos literais de políticas internas |
| **Risco à carreira / reputação** | Críticas a empresas ou pessoas, exposição de vulnerabilidades reais não públicas/não corrigidas, relatos que identifiquem incidentes internos confidenciais |

Para cada item encontrado:
- **Remover** ou **substituir** por exemplo genérico/anônimo (`app.example.com`, `192.0.2.10`, "uma aplicação financeira") ou por referência pública oficial.
- Anotar no **Relatório de sanitização** da resposta final o que foi filtrado/anonimizado (sem repetir valores sensíveis literais).

---

## Etapa 3 — Escrita no Design System e coerência técnica

1. Ler **1 a 2 páginas existentes** da mesma etapa/módulo na branch atual para espelhar tom didático (**pt-BR**; termos técnicos, CWE/CVE e código em inglês), profundidade e layout.
2. Seguir rigorosamente o **Design System** e as convenções do `AGENTS.md`:
   - Frontmatter YAML completo: `sidebar_position`, `title` (com aspas se contiver `:`), `sidebar_label` com emoji + thin space (`U+2009`) + espaço (ex.: `🔗  CWE vs CVE`), `description`.
   - Callout inicial de contexto (`:::note Origem do conteúdo` ou `:::info Base do Foundation` quando aprofundar conteúdo anterior).
   - Tabelas comparativas, callouts (`:::tip`, `:::important`, `:::warning`) e `<Tabs>`/`<TabItem>` para comparações (ex.: inseguro × seguro, ferramenta A × B).
   - Seções finais obrigatórias em toda página:
     - `## O que anotar depois` (checklist `- [ ]`)
     - `## Referências oficiais` (links canônicos públicos)
   - Qualquer elemento visual/CSS novo deve funcionar em **light e dark mode**.
3. **Coerência com docs públicas:** validar definições, siglas e identificadores (OWASP, MITRE CWE/CVE, NIST, RFCs) contra documentações públicas oficiais.
4. **Índice de IA:** atualizar `static/llms.txt` sempre que criar ou mover uma página.

---

## Etapa 4 — Gate semântico de privacidade (revisão obrigatória do diff)

Antes de finalizar ou commitar, inspecionar todas as alterações pendentes — `git diff HEAD` (cobrindo mudanças *staged* e *unstaged*) e arquivos novos não rastreados (`git status --short`) — com este checklist (focado no que regex não detecta):

- [ ] Nenhum nome de empresa (empregador, ex-empregador, cliente, parceiro) aparece fora de contexto 100% público e oficial?
- [ ] Nenhum domínio, subdomínio, URL, repositório, ticket ou endpoint não público foi incluído (mesmo com TLD comum como `.com`, `.com.br`, `.io`, `.net`)?
- [ ] Nenhum nome de projeto, squad, produto interno, ferramenta proprietária ou pessoa aparece no texto?
- [ ] Nenhum trecho descreve incidente, vulnerabilidade, SLA ou política interna confidencial que possa violar NDA ou prejudicar a carreira?
- [ ] Exemplos de e-mail, IP e domínio usam apenas ranges/domínios de documentação (`example.com`, `192.0.2.0/24`, `198.51.100.0/24`, `203.0.113.0/24`)?
- [ ] Qualquer `<!-- denylist:allow ... -->` usado (se houver) é estritamente justificado por fonte pública oficial?
- [ ] Design System, links internos, `static/llms.txt` e idioma (pt-BR + termos técnicos em inglês) estão consistentes?

Se qualquer item falhar, corrigir antes de seguir para a Etapa 5.

---

## Etapa 5 — Validação técnica obrigatória

Executar na raiz do repositório **sem** `| tail` (para não mascarar o exit code):

```bash
bash scripts/check-content.sh
npm run typecheck
npm run build
```

Só finalizar ou commitar quando os **três** comandos retornarem exit code `0`.

---

## Formato da resposta final

Ao concluir, informar de forma objetiva:
1. **Destino aplicado:** branch, etapa, módulo, arquivo(s) alterado(s)/criado(s) e se `static/llms.txt` foi atualizado.
2. **Relatório de sanitização:** lista do que foi removido/anonimizado (sem expor valores sensíveis) ou confirmação de que nada sensível foi encontrado.
3. **Gate semântico de privacidade:** confirmação do checklist da Etapa 4.
4. **Validação técnica:** resultado de `scripts/check-content.sh`, `npm run typecheck` e `npm run build`.
