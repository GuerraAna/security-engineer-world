---
sidebar_position: 3
title: "Teste 01 — Auditoria Neste Projeto"
sidebar_label: "🧪  Teste 01 · Auditoria"
description: Primeiro teste real do agente security-engineer — auditoria completa rodada neste próprio site (Docusaurus + GitHub Pages), com o relatório de achados, o que funcionou e as lições aprendidas
---

# Teste 01 — Auditoria Neste Projeto

:::note Origem do conteúdo
Registro do primeiro teste real do agente — `/security-audit` executado contra este próprio repositório (security-engineer-world), com o relatório resultante e a avaliação crítica de como o agente se comportou.
:::

## Setup do teste

| | |
|---|---|
| **Alvo** | Este projeto — site estático Docusaurus 3.10.2, deploy no GitHub Pages via Actions |
| **Superfície** | Sem backend, sem auth — a exposição real é toolchain npm (build) + pipeline CI/CD |
| **Execução** | Subagente em background com o system prompt do `security-engineer` |

:::warning Caveat do teste
O perfil customizado **não estava registrado** na sessão em que foi criado — os perfis de `agents/` são carregados no início da sessão. O teste rodou via `subagent_general` com o system prompt do `security-engineer.md` embutido na task — equivalente funcional, já que o perfil é exatamente esse prompt + frontmatter. Em sessões novas, `/security-audit` invoca o perfil diretamente.
:::

## Resultado — tabela de achados

| # | Sev | CWE/OWASP | Local | Issue |
|---|-----|-----------|-------|-------|
| 1 | **Medium** | CWE-937 / A06 | `package.json:19-24` + lockfile | 27 vulns conhecidas na toolchain de build (17 critical no npm audit) — sem release fixado do Docusaurus ainda |
| 2 | Low | CWE-250 | `.github/workflows/deploy.yml:12-14` | `pages: write` + `id-token: write` no topo → job de `build` (que roda `npm ci` em PRs) herda privilégio de deploy |
| 3 | Low | Supply chain | `deploy.yml:21,24,35,39,51` | Actions pinadas em tags mutáveis (`@v4`), não em SHA de commit |
| 4 | Low | Privacidade | `src/css/custom.css:1` | `@import` do Google Fonts — request a terceiro a cada page load |
| 5 | Info | Defense-in-depth | `docusaurus.config.ts` | Sem headers de segurança (limitação do GH Pages); CSP via `<meta>` tem ganho modesto |
| 6 | Info | CWE-79 (mitigado) | plugin `docusaurus-search-local` | `dangerouslySetInnerHTML` no highlight de busca — input escapado e controlado pelo autor |
| 7 | Info | **Armadilha** | — | `npm audit fix --force` faz **downgrade** do `@docusaurus/core` para 3.7.0 — nunca rodar |
| 8 | Info | Hardening | `deploy.yml` | Sem `timeout-minutes` nos jobs |

## Os achados em detalhe

### Medium — toolchain de dependências vulnerável

`npm audit` reportou **27 vulnerabilidades** no grafo de dependências de build: `serialize-javascript` (RCE/XSS via `copy-webpack-plugin`), `cross-spawn` (injeção de comando no Windows), `websocket-driver`/`ws`/`http-proxy-middleware` (DoS via `webpack-dev-server`). O agente classificou corretamente: **não afetam o site publicado** (são pacotes de build-time), o risco concentra na máquina de dev (`npm start`) e no runner do CI — por isso Medium e não Critical, apesar do npm audit gritar "17 critical".

E o detalhe que faz o relatório valer: **não existe release estável corrigida** — a atual 3.10.2 já é a mais recente, e `npm audit fix --force` regride para 3.7.0. A remediação correta é `npm audit fix` (só non-breaking) + watch no `@docusaurus/*`.

### Low ×3 — hardening do pipeline

Três achados clássicos de CI/CD, todos corretos:

1. **Permissões no topo do workflow** vazam privilégio de deploy (`pages: write`, OIDC `id-token: write`) para o job que executa `npm ci` — a etapa mais arriscada do pipeline. Fix: escopar por job.
2. **Actions em tags flutuantes** (`@v4`) em vez de SHA — a hardening padrão de supply chain.
3. **Sem `timeout-minutes`** — proteção barata contra job travado queimando minutos de runner.

### Verificado limpo (a parte mais valiosa do teste)

Um relatório bom também documenta o que **não** tem problema — e o agente listou com evidência:

- **Zero sinks de XSS** no código custom (`src/`) — sem `dangerouslySetInnerHTML`, `eval`, `innerHTML` ou `javascript:` URLs
- **Zero segredos** — grep por `api_key|secret|token|ghp_|AKIA|sk-` em todos os arquivos rastreados + histórico de 70 commits limpo
- **Payloads MDX são seguros** — os `<iframe src="javascript:...">` das missões do lab estão em fenced code blocks (renderizam como texto escapado, não HTML vivo) — o agente entendeu o contexto educacional do projeto
- **Lockfile íntegro** — 1321 pacotes, todos do `registry.npmjs.org`, lockfileVersion 3, sem URLs `http://`; só `core-js` e `fsevents` com install scripts (benignos)
- **Workflow sem `pull_request_target`**, sem echo de secrets, `npm ci` (não `npm install`), deploy gated para `main` + environment `github-pages`

## Quick wins sugeridos

1. `npm audit fix` (non-breaking) — limpa `cross-spawn`, `ws`, `http-proxy-middleware`, `terser`
2. Escopar `pages: write`/`id-token: write` só no job `deploy`
3. `timeout-minutes` nos dois jobs
4. Pinar as 5 actions por SHA + Dependabot para `github-actions`
5. Mover `@docusaurus/*` para `devDependencies` — o site publica arquivos estáticos; nada em `dependencies` é runtime, e `npm audit --omit=dev` passa a refletir a superfície real (zero)

:::success Remediação aplicada
Todos os quick wins foram aplicados neste repositório: permissões escopadas por job + `timeout-minutes` + SHA pinning em `deploy.yml`, `dependabot.yml` (npm + github-actions), todas as dependências em `devDependencies` (`npm audit --omit=dev` = **0 vulns**), `npm audit fix` executado (27 → 23 vulns, só a cadeia `@docusaurus/*` sem fix upstream) e fonte Press Start 2P self-hosted em `src/css/fonts/` (zero request ao Google). A armadilha do `--force` está documentada no `AGENTS.md`.
:::

## Avaliação do agente — o que funcionou

| Critério | Resultado |
|---|---|
| **Calibragem de severidade** | ✅ Não copiou o "critical" do npm audit — contextualizou (build-time ≠ runtime) |
| **Honestidade de escopo** | ✅ Seção "Not reviewed" explícita: settings do repo GitHub, headers do site live, revisão profunda das 1321 transitivas |
| **Evidência** | ✅ `arquivo:linha` em tudo, snippets do workflow, comandos executados listados no final |
| **Armadilha detectada** | ✅ Flagou que `npm audit fix --force` *piora* — insight que um reviewer júnior deixaria passar |
| **Contexto do projeto** | ✅ Entendeu que payloads nos docs são conteúdo educacional escapado, não XSS real |
| **Formato do relatório** | ✅ Seguiu o template do system prompt à risca |

**Lição aprendida:** o único deslize foi operacional (perfil não recarrega na sessão), não do agente. Para uso futuro: sessão nova → `/security-audit` direto.

## O que anotar depois

- [ ] Aplicar os 5 quick wins (bom primeiro exercício de remediação — cada fix valida um achado)
- [ ] Configurar Dependabot para `npm` + `github-actions` — resolve o problema "CVE sem fix upstream" automaticamente
- [ ] Comparar: rodar o mesmo alvo com `model: sonnet` e ver se a calibragem de severidade se mantém
- [ ] Revisitar quando o Docusaurus lançar release corrigida — o agente recomendou watch mensal

## Referências oficiais

- [GitHub — Security hardening for Actions](https://docs.github.com/en/actions/security-for-github-actions/security-guides/security-hardening-for-github-actions) (SHA pinning, permissions, `pull_request_target`)
- [npm audit](https://docs.npmjs.com/cli/commands/npm-audit) · [osv-scanner](https://google.github.io/osv-scanner/)
- [OWASP — Vulnerable and Outdated Components (A06)](https://owasp.org/Top10/A06_2021-Vulnerable_and_Outdated_Components/)
