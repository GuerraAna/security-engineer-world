---
sidebar_position: 1
title: "DefectDojo — Cadastro e Gestão de Aplicações"
sidebar_label: "🥋 DefectDojo"
description: Catálogo de aplicações com identificador único — cadastro manual e via pipeline, questionários de risco e requisitos, ativação com aprovação e integração com scanners
---

# DefectDojo — Cadastro e Gestão de Aplicações

:::note Origem do conteúdo
Notas de estudo — como o DefectDojo funciona na prática como catálogo de aplicações: cadastro, questionários obrigatórios, ativação e integração com scanners.
:::

## Visão geral

O DefectDojo **cataloga aplicações** e atribui a cada uma um **identificador único**. É a peça central de visibilidade do parque tecnológico — sem o catálogo, não existe inventário, e sem inventário não há gestão de risco.

## Acesso

- **RBAC** (Role-Based Access Control) — grupos por papel: arquiteto, member, techlead
- Login via **Azure AD** (SSO corporativo)

## Cadastro de aplicações

Duas portas de entrada:

| Método | Como funciona |
|---|---|
| **Manual** | Menu "Adicionar Produto" na interface |
| **Automático** | Durante a criação do repositório via pipeline de provisionamento |

### Campos do cadastro manual

- Nome e descrição da aplicação
- Identificador da equipe
- Tipo de produto (cloud, on-premise)
- Conta de segurança associada
- Linguagem de programação
- Regulações aplicáveis
- **Criticidade para o negócio**
- Tipo de aplicação (API, mobile, web)
- Origem (interna, externa, terceiro)
- Ciclo de vida atual

## Questionários obrigatórios

O cadastro sozinho não basta — dois questionários determinam o contexto de segurança:

### a. Questionário de risco

- Avalia o **nível de risco** da aplicação
- Obrigatório para ativação do identificador
- Baseado em **impacto × probabilidade de exploração** — a mesma lógica da [classificação de risco](/docs/foundation/classificacao-de-risco/conceitos-e-exemplos) do bloco 03

### b. Questionário de requisitos (via SD Elements)

- Materializa o **Shift Left**: requisitos de segurança definidos antes do código
- Informa requisitos específicos como mascaramento de dados sensíveis e criptografia
- O usuário marca como "complete" os itens atendidos

:::tip
É o mesmo encadeamento visto no [bloco 03](/docs/foundation/classificacao-de-risco/defectdojo-e-sd-elements): DefectDojo cuida da gestão dos achados, SD Elements cuida dos requisitos na origem.
:::

## Ativação

O identificador só é válido após ativação, que exige:

```text
Questionário de risco ✓ → Questionário de requisitos ✓ → Aprovação do arquiteto ✓
                                                                  ↓
                                          Status "Ativado" + integração com scanners (ex.: Veracode)
```

## Cadastro via repositório

Na criação do repositório pela pipeline de provisionamento:

- Solicita-se a geração automática do identificador
- O identificador fica localizável no DefectDojo
- **Os mesmos questionários continuam obrigatórios** — automação acelera o cadastro, não dispensa a avaliação

:::important
Automação ≠ isenção. A geração automática do identificador não pula as etapas de risco, requisitos e aprovação — só elimina a entrada manual.
:::

## Benefícios

- Centraliza informações de todas as aplicações da organização
- Suporta **AppSec**, **compliance** e **gestão de riscos tecnológicos**
- Visibilidade sobre volume e tipo de aplicações, riscos associados e conformidade

## O que anotar depois

- [ ] Os dois métodos de cadastro e quando usar cada um
- [ ] O que o questionário de risco mede (impacto × probabilidade)
- [ ] A trinca de requisitos para ativação: risco + requisitos + aprovação
- [ ] O que acontece após ativação (integração com scanner)

## Referências oficiais

- [DefectDojo](https://www.defectdojo.org/)
- [DefectDojo Documentation](https://documentation.defectdojo.com/)
- [SD Elements](https://www.securitycompass.com/sdelements/)
- [Veracode](https://www.veracode.com/)
