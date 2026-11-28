---
sidebar_position: 3
title: "Análise de Vulnerabilidades em Aplicações"
sidebar_label: "🕵️ Análise de Vulnerabilidades"
description: Política de testes dinâmicos (pentest) em aplicações — elegibilidade, requisitos, fluxos de exceção, testes por ambiente e tratamento em produção
---

# Análise de Vulnerabilidades em Aplicações

:::note Origem do conteúdo
Notas de estudo — a política que regulamenta testes dinâmicos em aplicações (pentest de aplicações / análise de vulnerabilidades), da solicitação até a tratativa em produção.
:::

## Objetivo

Estabelecer princípios de segurança para a execução de **testes dinâmicos em aplicações** — também chamada de **pentest de aplicações**. A política é **transversal**: vale para todas as áreas da organização.

## Tópicos da política

### 1. Solicitação em tempo de projeto

- Define os **critérios de elegibilidade** da aplicação
- Determina **em que fase do projeto** o teste deve ser solicitado

### 2. Requisitos para execução

O pentest só é efetivo se a aplicação oferecer as condições mínimas:

| Requisito | Para quê |
|---|---|
| **Ambiente de homologação estável** | Testar sem derrubar |
| **Massa de dados adequada** | Login e interações reais |
| **Aplicativo mobile funcional** | Quando aplicável |
| **Collection Insomnia** | Testes de APIs e endpoints |

:::tip Por que massa de dados importa
Sem dados realistas, o pentester não consegue autenticar nem exercitar os fluxos — o teste vira varredura superficial.
:::

### 3. Fluxos de exceção

A política prevê situações em que requisitos não podem ser atendidos — com **fluxos formais** para tratá-las, em vez de improviso.

### 4. Tipos de teste por ambiente

| Ambiente | Frequência |
|---|---|
| Homologação | Testes padrão durante o ciclo de desenvolvimento |
| Produção | **Anualmente**, para aplicações ativas |

### 5. Tratamento em produção

Quando uma vulnerabilidade é identificada em produção:

- A **criticidade** define prazo e tipo de tratativa
- Existe fluxo definido para **resposta → correção → acompanhamento**

:::important
É o mesmo encadeamento do bloco 03 — [classificação de risco](/docs/foundation/classificacao-de-risco/conceitos-e-exemplos) gera o SLA, e o SLA gera a tratativa formal.
:::

## O que anotar depois

- [ ] Quais são os critérios de elegibilidade para solicitar um pentest?
- [ ] Os 4 requisitos mínimos para o teste ser efetivo
- [ ] Diferença de frequência: homologação (contínuo) × produção (anual)
- [ ] Como funciona o fluxo de exceção quando um requisito falta

## Referências oficiais

- [OWASP Testing Guide](https://owasp.org/www-project-web-security-testing-guide/)
- [PTES — Penetration Testing Execution Standard](http://www.pentest-standard.org/)
- [Insomnia](https://insomnia.rest/)
