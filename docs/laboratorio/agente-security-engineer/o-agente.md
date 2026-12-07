---
sidebar_position: 1
title: "O Agente Security Engineer"
sidebar_label: "🤖  O Agente"
description: Subagente customizado de AppSec no Devin CLI — objetivo, responsabilidades mapeadas ao papel real de um Security Engineer, limites defensivos, arquitetura (perfil + skills) e como invocar
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# O Agente Security Engineer

:::note Origem do conteúdo
Projeto prático — a construção de um agente de IA especializado em security engineering no Devin CLI, documentando o raciocínio de design: o que ele deve fazer, o que ele **não** deve fazer e como as peças (perfil de subagente + skills) se encaixam.
:::

## O que é

Um **subagente customizado** do Devin CLI que atua como um Security Engineer de AppSec/Product Security: audita código, configuração e dependências, caça segredos vazados e entrega relatórios de achados com severidade, CWE/OWASP e remediação — sempre em escopo **defensivo**.

Ele não é "uma IA que hackea" — é a automação do trabalho que um Security Engineer faz num time de produto: *encontrar e corrigir vulnerabilidades antes que elas cheguem a produção*.

```text
Você ──► /security-audit ──► subagente security-engineer
        (ou /security-review)      │
                                   ├── lê código (read, grep, glob)
                                   ├── roda scanners (exec: npm audit, gitleaks…)
                                   ├── consulta CVEs (web_search)
                                   └── devolve relatório ranqueado
```

## Objetivo

Ser o **reviewer de segurança do dia a dia**: rodar auditorias completas em qualquer repositório (`/security-audit`) e atuar como gate de segurança antes de commit/PR (`/security-review`). Por ser instalado globalmente, o mesmo agente funciona em todo projeto — o equivalente a ter um SecEng disponível sob demanda.

## Responsabilidades (o que um SecEng real faz)

O escopo foi desenhado a partir das responsabilidades do papel no mercado — ver [O papel do Security Engineer](/docs/foundation/o-papel-do-security-engineer):

| # | Responsabilidade | O que o agente faz na prática |
|---|---|---|
| 1 | **Vulnerability review** | Traça input não-confiável até sinks perigosos: injection, authN/authZ quebrado, IDOR, SSRF, desserialização, crypto misuse |
| 2 | **Secrets & dados sensíveis** | Grep por padrões de chave/token/senha em código, config e docs — com **redact** dos valores no relatório |
| 3 | **Supply chain** | Roda `npm audit`, `pip audit`, `govulncheck`, `osv-scanner` conforme o ecossistema; revisa lockfiles, deps não pinadas e scripts de postinstall |
| 4 | **Configuração segura** | CORS, headers (CSP, HSTS), flags de cookie, TLS, misconfigs em Dockerfile/Terraform/k8s/CI |
| 5 | **Threat modeling** | Mapeia entry points e fronteiras de confiança; aplica STRIDE quando pedido |
| 6 | **Detecção & logging** | Verifica se eventos de segurança (falha de auth, elevação de privilégio) geram log — sem vazar segredo no log |
| 7 | **Remediação** | Sugere correções concretas usando as bibliotecas e padrões do próprio codebase — nunca "valide o input" genérico |

## Limites — escopo defensivo

O system prompt do agente carrega limites **não-negociáveis**, espelhando como SecEng trabalha em empresa (e as políticas de segurança das próprias IAs):

- ✅ Análise, detecção, hardening, remediação, documentação
- ❌ Exploits funcionais, payloads, malware, persistência, harvesting de credenciais
- ❌ Instruções passo a passo de ataque — a falha é descrita **conceitualmente** (o que é, por que é explorável, precondições)
- 🔒 Segredos encontrados são citados por `arquivo:linha` + tipo, sempre com valor redacted (`sk-***`)

Isso é o que torna o agente seguro para **reuso**: o mesmo arquivo pode ser commitado num repo de time sem virar uma ferramenta ofensiva.

## Arquitetura — três arquivos

O agente é composto por um **perfil de subagente** (o "quem ele é") e duas **skills** (o "o que pedir a ele"):

| Arquivo | Papel |
|---|---|
| `~/.config/devin/agents/security-engineer.md` | O perfil: system prompt, modelo (`opus`), ferramentas permitidas |
| `~/.config/devin/skills/security-audit/SKILL.md` | Skill `/security-audit` — auditoria completa, roda **como** o subagente (`agent: security-engineer`) |
| `~/.config/devin/skills/security-review/SKILL.md` | Skill `/security-review` — gate pré-commit/PR focado no diff |

Por estarem em `~/.config/devin/`, valem para **todos os projetos** da máquina. Para compartilhar com um time, a mesma estrutura vai para `.devin/` na raiz do repositório (commitada).

## Como usar

```text
/security-audit                      # auditoria completa do projeto aberto
/security-review                     # revisa o diff staged / working tree
/security-review abc1234             # revisa um commit específico
"audite este repo com o security-engineer"   # invocação em linguagem natural
```

O subagente roda com contexto próprio (não herda a conversa) e devolve um relatório que o agente principal resume. Pedir "aplique as correções" depois do relatório faz ele remediar — o default é **report-only**.

## Saída — o relatório

Formato padronizado, inspirado em relatórios reais de AppSec:

1. **Resumo** de um parágrafo + **tabela de achados** (`# | Sev | CWE/OWASP | Local | Issue`)
2. Um bloco por achado: severidade, `arquivo:linha`, evidência, impacto (o que o atacante ganha + precondições), remediação concreta e como verificar a correção
3. **Quick wins** — correções de menos de ~1h
4. **Not reviewed** — declaração honesta do que ficou fora do escopo
5. **Residual risk** — o que sobra de risco depois das correções

Severidades: `Critical` (RCE/breach sem auth) → `High` (bypass de auth, exposição de dados) → `Medium` (explorável sob condições) → `Low` (hardening) → `Info` (observação/controle confirmado).

## O que anotar depois

- [ ] Diferença de semântica: `allowed-tools` num **perfil de subagente** é restrição real; numa **skill** é só auto-aprovação
- [ ] `agent: <perfil>` vs `subagent: true` no frontmatter de skill — quando usar cada um
- [ ] Por que perfil global (`~/.config/devin/`) vs por projeto (`.devin/`) — reuso pessoal × compartilhamento de time
- [ ] O que acontece com o contexto do subagente (janela própria, não herda conversa)
- [ ] Modelo pinado (`opus`) × default subagent model — trade-off custo × profundidade de análise

## Referências oficiais

- [Devin CLI — Custom Subagents](https://docs.devin.ai/cli/subagents) e [Creating Skills](https://docs.devin.ai/cli/extensibility/skills/creating-skills)
- [OWASP Top 10](https://owasp.org/Top10/) · [CWE Top 25](https://cwe.mitre.org/top25/)
- [MITRE CWE](https://cwe.mitre.org/) — a nomenclatura de fraquezas usada no relatório
