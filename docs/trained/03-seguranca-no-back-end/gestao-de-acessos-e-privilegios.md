---
sidebar_position: 1
title: "Gestão de Acessos e Privilégios"
sidebar_label: "🛂  RBAC e Menor Privilégio"
description: "RBAC e Princípio do Menor Privilégio (CWE-250/732) — permissões por papel, segregação de funções, blast radius limitado e auditoria: quem pode fazer o quê, desenhado antes do código."
---

# Gestão de Acessos e Privilégios

:::info Base do Foundation e do Trained
Este tema conecta diretamente com o que já foi documentado:

- **[Improper Access Control](/docs/trained/vulnerabilidades/improper-access-control)** — lá a permissão era manipulável *no cliente* (cookie em Base64); aqui o foco é o **desenho correto de papéis no servidor** — quem pode fazer o quê por definição.
- **[Autenticação e Autorização](/docs/foundation/autenticacao-e-controle-de-acesso/autenticacao-e-autorizacao)** — RBAC é a implementação mais comum da segunda metade: autorização.
- **[Ataques de Enumeração](/docs/trained/seguranca-no-front-end/ataques-de-enumeracao)** — "GUID não é autorização": a verificação de papel é o que completa a proteção.
:::

## Os dois conceitos-mestre

**RBAC (Role-Based Access Control)** — controle de acesso baseado em papéis: permissões são atribuídas a **funções** (`solicitante`, `aprovador`, `executor`, `admin`), e o usuário herda as permissões do papel que ocupa — nunca permissões soltas por pessoa.

**Princípio do Menor Privilégio (Least Privilege)** — cada usuário, processo ou sistema recebe **apenas os acessos estritamente necessários** para a sua função. Não é opcional nem circunstancial: aplica-se **a todos os sistemas, a todo momento** — inclusive naquele sistema onde "todo mundo é admin".

```text
sem RBAC:                    com RBAC:
ana → [lê, aprova, executa]  ana (solicitante) → [abre ticket]
                             bruno (aprovador)  → [aprova]
                             carol (executor)   → [executa]
```

## Segregação de funções: o fluxo de aprovação

O exemplo clássico: um fluxo de solicitação e execução.

- **Usuário comum** abre o ticket/solicitação.
- **Gestor** avalia e aprova.
- **Equipe técnica** executa a ação.

Sem a segregação, o mesmo usuário **solicita, aprova e executa** — o controle de "segundo par de olhos" desaparece e a fraude não precisa nem de vulnerabilidade técnica: é o desenho que permite. Com RBAC, cada papel tem limites claros e a ação exige **pessoas diferentes em etapas diferentes**.

:::tip Por que isso é segurança, não burocracia
Grande parte dos ataques bem-sucedidos escala porque a aplicação roda com **permissões excessivas** (root, admin): quando o atacante explora uma falha, **herda os privilégios do processo**. Com menor privilégio, o mesmo exploit encontra uma conta que só lê duas tabelas — **o blast radius encolhe**. A vulnerabilidade ainda existe; o estrago não.
:::

## Exemplos de aplicação

| Perfil | Acesso correto (menor privilégio) | O que NÃO precisa |
|---|---|---|
| Palestrante | E-mail + sua página específica | Repositório de código, Confluence, outras áreas |
| CEO / dono | Relatórios executivos | Acesso técnico à cloud ou ao código-fonte |
| Conta de serviço da app | Leitura nas tabelas que usa | `DELETE`, `DROP`, tabelas de outros módulos |

O caso do CEO ilustra bem: **autoridade máxima ≠ acesso máximo**. O papel dele no sistema é "consumir relatórios" — e é isso que o acesso dele deveria refletir.

## A realidade: ferramenta existe, disciplina falta

IAM maduro não é novidade — **Okta, Active Directory** e afins implementam papéis há anos. O que continua quebrando na prática:

- **"Todo mundo é admin"** — permissão ampla por conveniência ou pressa.
- **Sem revisão periódica** — acessos acumulam conforme a pessoa muda de função (*privilege creep*).
- **Sem revogação** — quem saiu do projeto (ou da empresa) continua com acesso.

## Auditoria: "quem fez?" × "o que foi feito"

Sem papéis e segregação, a auditoria morre em duas frentes:

- **Trilha**: se todo mundo usa permissões genéricas, "quem fez?" não tem resposta confiável.
- **Impacto**: se o usuário irrestrito deleta o banco inteiro, identificar a autoria não desfaz nada — **o estrago já estará feito**.

Auditoria que funciona precisa de: papéis distintos + **logs e rastreabilidade** + detecção de comportamento fora do padrão (ex.: aprovações concentradas numa mesma pessoa — sinal clássico de fraude interna). E o foco é sempre **prevenção**: limitar o que *pode* ser feito vale mais do que responsabilizar o que *foi* feito.

:::warning O maior risco
Não é "quem fez" — é **o que foi feito e o impacto causado**. Menor privilégio é controle de dano *antes* do incidente, não investigação depois.
:::

## Boas práticas

- **Papéis bem definidos desde o início** — cargo formal × função exercida no contexto do negócio.
- **Permissões mínimas por padrão** — conceder o necessário, nunca "por via das dúvidas".
- **Revisão periódica de acessos** — recertificação trimestral/semestral + revogação imediata em desligamento/mudança de função.
- **Mecanismos de auditoria** — trilha de quem aprovou/executou + alertas de padrão anômalo.
- **Contas de serviço com escopo mínimo** — a aplicação é identidade também: least privilege vale para ela.
- **Educação do time** — privilégio excessivo é risco, não comodidade.

## O que anotar depois

- [ ] RBAC: permissão pertence ao **papel**, não à pessoa; usuário herda pelo cargo.
- [ ] Menor privilégio: apenas o estritamente necessário — **em todos os sistemas, sempre**.
- [ ] Segregação de funções: solicitante ≠ aprovador ≠ executor — sem isso, o fluxo permite fraude por desenho.
- [ ] Exploit herda privilégio do processo → menor privilégio = **blast radius limitado**.
- [ ] CEO não precisa de acesso técnico — autoridade ≠ acesso.
- [ ] "Todo mundo é admin" + sem revisão + sem revogação = os três sintomas crônicos.
- [ ] Auditoria: trilha + padrão anômalo; prevenção > responsabilização.

## Referências oficiais

- [NIST — Role-Based Access Control](https://csrc.nist.gov/projects/role-based-access-control) — o modelo formal de RBAC.
- [OWASP Cheat Sheet — Authorization](https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html) — verificação de permissão e least privilege na prática.
- [MITRE CWE-250 — Execution with Unnecessary Privileges](https://cwe.mitre.org/data/definitions/250.html) — processo rodando com privilégio além do necessário.
- [MITRE CWE-732 — Incorrect Permission Assignment](https://cwe.mitre.org/data/definitions/732.html) — permissão atribuída a mais do que deveria.
