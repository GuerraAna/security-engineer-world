---
sidebar_position: 2
title: "Anatomia dos Arquivos"
sidebar_label: "🧬  Anatomia"
description: Referência do formato — o frontmatter do perfil de subagente e das skills, a semântica de allowed-tools em cada contexto, onde os arquivos vivem e como iterar/estender o agente
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Anatomia dos Arquivos

:::note Origem do conteúdo
Referência de construção — cada arquivo que compõe o agente, campo a campo, com as pegadinhas de semântica que a documentação oficial só revela quando você lê com atenção.
:::

## O perfil — `agents/security-engineer.md`

Um subagente customizado é um arquivo Markdown com frontmatter YAML + o system prompt. Layout aceito: `agents/<nome>.md` ou `agents/<nome>/AGENT.md`.

```markdown
---
name: security-engineer
description: Senior application & systems security engineer — ...
model: opus
allowed-tools:
  - read
  - grep
  - glob
  - exec
  - edit
  - write
  - web_search
  - webfetch
---

You are a senior security engineer (AppSec / Product Security) ...
(o system prompt completo — boundaries, responsabilidades, método,
severidade, formato de relatório e conduta)
```

### Campos do frontmatter

| Campo | O que faz | Escolha no nosso agente |
|---|---|---|
| `name` | Identificador do perfil (default: nome do arquivo/pasta) | `security-engineer` — não pode colidir com os built-ins `subagent_explore`/`subagent_general` |
| `description` | Exibida ao agente principal quando ele escolhe um perfil | Descreve o que faz **e** o limite ("defensive scope only") |
| `model` | Pina o modelo do subagente | `opus` — análise de segurança se beneficia de raciocínio profundo; trocar por `sonnet`/`swe` para baratear |
| `allowed-tools` | **Restringe** o conjunto de ferramentas do subagente | `write` liberado **só para o arquivo de relatório** (restrição via prompt); sem `notebook_edit`, sem `run_subagent` — leitura, busca, execução, edição e web |
| `max-nesting` | Permite ao subagente spawnar subagentes filhos | Omitido (default: sem nesting) — controle de custo |

:::warning `allowed-tools` muda de sentido conforme o contexto
Num **perfil de subagente**, `allowed-tools` é **restrição real**: ferramenta não listada = indisponível. Numa **skill**, é apenas **auto-aprovação**: as não listadas continuam disponíveis e passam pelo fluxo normal de permissão. Para restringir uma skill inline, usa-se `permissions.deny`.
:::

## As skills — `skills/<nome>/SKILL.md`

A skill é o "pedido pronto". O campo-chave é `agent: security-engineer`, que faz o conteúdo da skill virar a **task** de um subagente rodando com aquele perfil (em vez de ser injetada inline na conversa).

<Tabs>
  <TabItem value="audit" label="security-audit" default>

```markdown
---
name: security-audit
description: Full security audit of the project — vulnerabilities,
  secrets, dependencies, and config.
agent: security-engineer
triggers:
  - user
---

Perform a full security audit of this project.
1. Map the attack surface ...
(o corpo é a task que o subagente executa)
```

  </TabItem>
  <TabItem value="review" label="security-review">

```markdown
---
name: security-review
description: Security review of the current uncommitted changes or
  recent commit — pre-commit / pre-PR gate.
agent: security-engineer
argument-hint: "[commit-sha or leave empty for working tree]"
triggers:
  - user
  - model
---

Perform a focused security review of the pending changes ...
```

  </TabItem>
</Tabs>

### Campos que importam

| Campo | Papel no nosso caso |
|---|---|
| `agent` | Perfil do subagente que executa a skill — o conteúdo vira a task, e as ferramentas/ modelo vêm do perfil |
| `triggers` | `[user]` = só invocação manual (`/security-audit`); `[user, model]` = o agente principal também pode disparar sozinho (`/security-review` antes de commitar) |
| `argument-hint` | Hint de argumento no autocomplete (`[commit-sha]`) |
| `allowed-tools` / `permissions` | **Ignorados quando a skill roda como subagente** — as ferramentas vêm do perfil |

## Onde os arquivos vivem

| Local | Escopo | Commitado? |
|---|---|---|
| `.devin/agents/` · `.devin/skills/` | Projeto | Sim — compartilha com o time |
| `~/.config/devin/agents/` · `~/.config/devin/skills/` | Global (todos os projetos) | Não — uso pessoal |
| `.windsurf/`, `.agents/`, `.claude/` … | Importados por compatibilidade | Depende |

O agente está em `~/.config/devin/` — reuso pessoal em qualquer repo. Copiar para `.devin/` de um projeto é o caminho para versionar e dividir.

:::tip Perfis carregam no início da sessão
Um perfil criado **durante** uma sessão pode não aparecer para `run_subagent` até a sessão ser recarregada — foi o que aconteceu no primeiro teste deste módulo (ver [Teste 01](./teste-01-auditoria)).
:::

## Como iterar e estender

1. **Iterar o prompt com casos reais** — rodar `/security-audit`, conferir o que ele erra ou deixa passar, ajustar o system prompt. Prompt de agente é código: versiona e refina.
2. **Fork por domínio** — copiar o perfil para `cloud-security.md` (foco em Terraform/k8s/IAM), `api-security.md`, `web3-security.md`… cada fork enxuta o escopo e especializa as instruções.
3. **Gate automático via hook** — um hook `PreToolUse` em `.devin/hooks.v1.json` pode disparar review de segurança antes de `git commit`, virando pipeline.
4. **MCP de threat intel** — um servidor MCP consultando OSV/NVD deixaria o check de CVEs mais preciso que `web_search`.
5. **Orquestração** — skills com `subagent: true`/`agent:` permitem um orquestrador que chama o security-engineer junto a outros subagentes (ex.: `/health-check` = review de código + auditoria de segurança + testes).

## O que anotar depois

- [ ] Testar `triggers: [user]` vs `[user, model]` — quando deixar o agente principal invocar sozinho ajuda vs atrapalha
- [ ] Medir diferença de qualidade/custo entre `model: opus` e `model: sonnet` no mesmo alvo
- [ ] O que acontece se `name:` no frontmatter conflitar com built-in (o perfil é ignorado com warning)
- [ ] Como `permissions.deny` numa skill inline difere de omitir a tool no `allowed-tools` de um perfil

## Referências oficiais

- [Devin CLI — Subagents](https://docs.devin.ai/cli/subagents) (seção *Custom Subagents*)
- [Devin CLI — Creating Skills](https://docs.devin.ai/cli/extensibility/skills/creating-skills)
- [Devin CLI — Extensibility Overview](https://docs.devin.ai/cli/extensibility) · [Hooks](https://docs.devin.ai/cli/extensibility/hooks/overview) · [MCP](https://docs.devin.ai/cli/extensibility/mcp/overview)
