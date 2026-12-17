<div align="center">

# 🛡️ Security Engineer World

**Documentação pessoal de estudos da trilha de Security Engineering**
Foundation → Trained → Expert → Master

[![Site](https://img.shields.io/badge/site-guerraana.github.io-7C3AED?style=for-the-badge)](https://guerraana.github.io/security-engineer-world/)
[![Deploy](https://img.shields.io/github/actions/workflow/status/GuerraAna/security-engineer-world/deploy.yml?branch=main&style=for-the-badge&label=deploy)](https://github.com/GuerraAna/security-engineer-world/actions/workflows/deploy.yml)
[![Security](https://img.shields.io/github/actions/workflow/status/GuerraAna/security-engineer-world/security.yml?branch=main&style=for-the-badge&label=security%20checks)](https://github.com/GuerraAna/security-engineer-world/actions/workflows/security.yml)
[![Docusaurus](https://img.shields.io/badge/Docusaurus-3.10-3ECC5F?style=for-the-badge&logo=docusaurus&logoColor=white)](https://docusaurus.io)
[![Licença: CC BY-SA 4.0](https://img.shields.io/badge/Licença-CC%20BY--SA%204.0-lightgrey?style=for-the-badge)](LICENSE)

🔗 **Acesse a documentação:** https://guerraana.github.io/security-engineer-world/

</div>

---

## 📑 Sumário

- [Sobre o projeto](#-sobre-o-projeto)
- [A trilha](#-a-trilha)
- [Conteúdo publicado](#-conteúdo-publicado)
- [Laboratório](#-laboratório)
- [Features do site](#-features-do-site)
- [Segurança do próprio projeto](#-segurança-do-próprio-projeto)
- [Stack](#-stack)
- [Rodando localmente](#-rodando-localmente)
- [Estrutura do repositório](#-estrutura-do-repositório)
- [Convenções de conteúdo](#-convenções-de-conteúdo)
- [Fluxo de trabalho](#-fluxo-de-trabalho)
- [Roadmap](#-roadmap)
- [Inspirações](#-inspirações)
- [Licença](#-licença)

---

## 📖 Sobre o projeto

Este repositório é uma **base de conhecimento viva** sobre Security Engineering — o registro estruturado de uma trilha de estudos de longo prazo (até 2028), construída em público, no modelo *learning in public*.

Cada página é escrita para ser consultada depois: conceitos explicados com profundidade suficiente para revisão, referências canônicas (OWASP, NIST, MITRE, RFCs) e um checklist "O que anotar depois" ao final de cada página.

O conteúdo é **defensivo e educacional** — técnicas de ataque aparecem apenas no contexto de detecção e defesa, o mesmo critério usado em documentações de referência como OWASP e CWE.

## 🗺️ A trilha

A trilha é organizada como uma jornada de jogo: cada etapa é um **nível (LVL)** que desbloqueia conforme a anterior é concluída.

| Etapa | Status | Foco |
|---|---|---|
| **LVL 01 · Foundation** | ✅ Concluída | Fundamentos de segurança, Shift Left, risco, produtos, pentest, autenticação, logs, criptografia, threat modeling |
| **LVL 02 · Trained** | 🚧 Em construção | Etapa iniciada — documentação em construção |
| **LVL 03 · Expert** | 🔒 Bloqueado | Desbloqueia ao iniciar a etapa |
| **LVL 04 · Master** | 🔒 Bloqueado | Desbloqueia ao iniciar a etapa |

## 📚 Conteúdo publicado

### Foundation — 14 blocos

| Bloco | Tema |
|---|---|
| 01 · Fundamentos de Segurança | Ativos, tríade CID, fraqueza × vulnerabilidade, CWE, CVE e CVSS |
| 02 · Shift Left | Segurança desde a ideação: pipeline seguro, secret management, SAST, SCA, IaC, DAST/IAST, pentest contínuo, produção, KPIs |
| 03 · Classificação de Risco | Probabilidade × impacto × criticidade, SLAs, risco aceitável, DefectDojo, SD Elements |
| 04 · Políticas e Práticas de Segurança | Governança, políticas, normas e procedimentos |
| 05 · Produtos de Segurança | Panorama das ferramentas do ecossistema de AppSec |
| 06 · Testes de Penetração | Tipos, metodologia e o papel do pentest na defesa |
| 07 · Autenticação e Controle de Acesso | AuthN/AuthZ, modelos de acesso, sessões e tokens |
| 08 · Documentação Eficaz de Projetos | READMEs, docs técnicas e como documentar bem — praticada aqui |
| 09 · Tratamento de Logs e Observabilidade | O que logar, o que nunca logar, sinais de detecção |
| 10 · Validação de Entrada | Input validation, sanitização e as falhas clássicas que ela previne |
| 11 · Criptografia | Hashing, cifragem, gerenciamento de chaves, algoritmos seguros vs. legados |
| 12 · Testes Automatizados de Segurança | Security testing no pipeline — testes que provam que a defesa funciona |
| 13 · Threat Modeling | STRIDE, modelagem de ameaças e design seguro |
| 14 · Prevenção à Fraudes | Fraud prevention, engenharia social e abuso de lógica de negócio |

Além dos blocos: **5 revisões com simulados** (consolidando os blocos em grupos), **conclusão da etapa** e o **Laboratório** abaixo.

## 🧪 Laboratório

A seção prática do site — onde a teoria é aplicada:

| Área | O que é |
|---|---|
| **Exercícios (Juice Shop)** | 10 missões documentadas na OWASP Juice Shop — SQLi, IDOR, XSS, poison null byte, diretório exposto, entre outras — sempre com foco em *como a falha funciona e como detectar* |
| **Desafios** | Writeups de desafios por nível de dificuldade (1–6 estrelas) |
| **Agente Security Engineer** | Construção de um subagente de IA de AppSec no Devin CLI: anatomia dos arquivos, testes de auditoria e validação de blindagem contra prompt injection |

## 🖥️ Features do site

- **Tema "game"** — fonte pixelada, cards LVL, barras de XP e paleta red team → blue team
- **Arsenal do Security Engineer** — grid na home com as ferramentas citadas ao longo da trilha, cada uma linkando para o site oficial
- **Dark mode** completo (todos os componentes, incluindo os ícones do grid)
- **`llms.txt`** — índice estruturado do conteúdo para consumo por IAs
- Busca local, navegação por sidebar autogerada e callouts didáticos

## 🔐 Segurança do próprio projeto

O repo **pratica o que documenta** — as mesmas defesas ensinadas no bloco Shift Left protegem este site:

```
git commit ──► pre-commit hook (check-content + gitleaks staged)
git push ────► Push protection (GitHub bloqueia segredos no push)
PR/push ─────► security.yml: gitleaks (histórico completo) + denylist de termos
dependências ► Dependabot alerts + security updates (CVEs viram PRs)
deploy ──────► só roda se build + security-checks passarem
```

- **`scripts/check-content.sh`** — bloqueia e-mails reais, CPF, formatos de segredo, IPs públicos, hosts internos e uma wordlist de termos proibidos (via variable `PROHIBITED_TERMS`), com exceção auditável por marcador `denylist:allow`
- **`.githooks/pre-commit`** — o mesmo check + gitleaks rodam localmente a cada commit (ativado pelo `npm install`)
- **Deploy gated** — `deploy.yml` só publica depois de `build` + `security-checks` verdes

## 🧰 Stack

| Camada | Tecnologia |
|---|---|
| Site | [Docusaurus 3](https://docusaurus.io) (React 19 + TypeScript) |
| Conteúdo | MDX/Markdown com callouts, tabs e mermaid |
| Ícones | [Simple Icons](https://simpleicons.org) (CC0) |
| CI/CD | GitHub Actions → GitHub Pages |
| Segurança | gitleaks 8.30.1 (pinado + checksum), check-content.sh, Dependabot |
| Agente (laboratório) | [Devin CLI](https://devin.ai) — perfil `security-engineer` + skills |

## 🚀 Rodando localmente

**Pré-requisito:** Node.js 18+.

```bash
npm install        # instala dependências (+ ativa o pre-commit hook)
npm start          # dev server em http://localhost:3000/security-engineer-world/
npm run build      # build de produção em ./build
npm run serve      # serve o build localmente
npm run typecheck  # checa tipos TS
```

> ⚠️ `npm run build` **sem** `| tail` — o pipe mascara o exit code e esconde falhas do build.

### Visualizando uma branch de desenvolvimento

Para testar alterações de uma PR ou branch em andamento (ex.: `develop` ou `feat/<nome>`) antes do merge:

```bash
git fetch origin
git checkout feat/<nome-da-branch>
git pull origin feat/<nome-da-branch>

npm install        # garante dependências e pre-commit hook atualizados
npm start          # abre em http://localhost:3000/security-engineer-world/ com hot reload
```

Se quiser testar também a **busca local** ou conferir o site exatamente como vai para o GitHub Pages, rode o build de produção:

```bash
npm run build
npm run serve
```

> 💡 No `npm start`, o plugin de busca local não indexa — a busca só fica ativa no `npm run build` + `npm run serve`.

Quando terminar de revisar, volte para a branch principal com `git checkout main`.

## 📁 Estrutura do repositório

```
docs/                                # conteúdo — cada pasta = um segmento na sidebar
  foundation/                        # LVL 01 (14 blocos + revisões + conclusão)
  laboratorio/                       # exercícios, desafios e o agente security-engineer
src/pages/index.tsx                  # homepage (hero + cards LVL)
src/components/ToolsGrid/            # grid de ferramentas (data-driven)
src/css/custom.css                   # tema "game" — paleta red team → blue team
static/img/tools/                    # ícones das ferramentas (Simple Icons)
static/llms.txt                      # índice estruturado para IAs
scripts/check-content.sh             # denylist de conteúdo proibido
.githooks/pre-commit                 # hook local de segurança
.github/workflows/                   # deploy.yml + security.yml
docusaurus.config.ts                 # configuração do site
```

## ✍️ Convenções de conteúdo

- Cada etapa da trilha = uma pasta em `docs/` (blocos numerados `NN-nome`, ordem via `_category_.json`)
- `sidebar_label` com emoji + thin space (U+2009); `title` limpo no front matter
- Callouts `:::tip` / `:::important` / `:::warning` para pontos-chave
- `<Tabs>` / `<TabItem>` para código comparativo (inseguro × seguro)
- **"O que anotar depois"** — checklist de estudo ao final de cada página
- **"Referências oficiais"** — links canônicos ao final de toda página
- `static/llms.txt` atualizado a cada página criada/movida

## 🔄 Fluxo de trabalho

```
feat/* ──► PR → develop ──► PR → main ──► deploy automático no Pages
```

- Todo trabalho vai por PR para `develop` (squash merge, história linear)
- `main` só recebe promoções de `develop` — o merge dispara o deploy
- Checks obrigatórios em toda PR: build, secret scanning e prohibited content

## 🚧 Roadmap

- [x] LVL 01 · Foundation — 14 blocos + revisões + conclusão
- [x] Pipeline de segurança no CI (gitleaks + denylist)
- [x] Arsenal de ferramentas na home
- [ ] LVL 02 · Trained (em construção)
- [ ] LVL 03 · Expert
- [ ] LVL 04 · Master
- [ ] Hardening contínuo do agente de IA (novas armadilhas, hooks de enforcement)

Progresso detalhado nas [issues abertas](https://github.com/GuerraAna/security-engineer-world/issues).

## 🌐 Inspirações

O formato deste projeto segue referências do ecossistema de segurança e documentação:

- **[OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org)** — conteúdo denso, porém consultável, com referências canônicas
- **[OWASP Juice Shop](https://owasp.org/www-project-juice-shop/)** — aprendizado prático em aplicação intencionalmente vulnerável (usada nos exercícios do laboratório)
- **[standard-readme](https://github.com/RichardLitt/standard-readme)** — estrutura de README: sumário, seções bem delimitadas, licença explícita
- **[Learning in public](https://www.swyx.io/learn-in-public)** — documentar o aprendizado como parte do próprio aprendizado

## 📄 Licença

Este projeto está licenciado sob **[CC BY-SA 4.0](LICENSE)** (Creative Commons Attribution-ShareAlike 4.0 International) — você pode compartilhar e adaptar o conteúdo, desde que dê o crédito apropriado e distribua sob a mesma licença.
