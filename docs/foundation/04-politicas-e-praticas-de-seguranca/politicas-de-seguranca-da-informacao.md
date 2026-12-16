---
sidebar_position: 2
title: "Políticas de Segurança da Informação"
sidebar_label: "📑  Políticas de Segurança"
description: As políticas fundamentais — hardening, patch management, desenvolvimento seguro, pentest, governança contínua e tratamento de incidentes — e a conformidade regulatória que elas sustentam
---

# Políticas de Segurança da Informação

:::note Origem do conteúdo
Notas de estudo — as políticas fundamentais que mantêm sistemas e aplicações seguras, confiáveis e em conformidade regulatória.
:::

## O mapa do bloco

Cinco domínios de política + um ciclo de governança:

| Política | O que protege |
|---|---|
| Configuração Segura (Hardening) | Superfície de ataque |
| Patch Management | Software desatualizado |
| Desenvolvimento Seguro | Ciclo de desenvolvimento (SDLC) |
| Análise de Vulnerabilidades (Pentest) | Falhas exploráveis |
| Incidentes e Riscos Eminentes | O que já está em curso |

## 1. Configuração Segura (Hardening)

**Aplicações:** estações de trabalho, sistemas operacionais, bancos de dados, redes, virtualizadores, cloud providers (ex.: AWS).

**Objetivo:**

- Reduzir a **superfície de ataque** ajustando configurações padrão
- Evitar falhas, indisponibilidades e vazamento de dados

:::tip Exemplo do cotidiano
Mudar a senha padrão de um roteador e desativar funções não utilizadas já é hardening — e fecha duas portas de entrada clássicas.
:::

**Benefícios:** cumprimento de normas internas e externas, redução de riscos operacionais e regulatórios.

## 2. Patch Management

**Aplicações:** todos os sistemas, softwares e dispositivos do ambiente corporativo.

**Objetivo:**

- Aplicar correções de segurança e atualizações (patches)
- Prevenir falhas, melhorar desempenho e atender exigências regulatórias

**Conformidade:** exigida por normas como PCI e BSM — recorrente no setor financeiro.

## 3. Desenvolvimento Seguro

**Aplicações:** ciclo de desenvolvimento de software (SDLC).

**Objetivo:** integrar segurança desde o início — é o Shift Left do bloco 02 virando política:

- Classificação de riscos
- Análise de código
- Análise de dependências

**Exemplos reais:** a vulnerabilidade na biblioteca Log4j (Log4Shell) e a modificação de parâmetros de URL para acessar dados de terceiros (IDOR).

## 4. Análise de Vulnerabilidades (Pentest)

**Aplicações:** sistemas e aplicações em desenvolvimento ou manutenção.

**Objetivo:** testes de intrusão para detectar falhas como autenticação fraca, execução de código malicioso e acesso indevido a dados de clientes.

**Quando aplicar:**

- Após novos sistemas ou funcionalidades
- Após mudanças significativas
- Periodicamente em aplicações críticas ou de alto risco

## 5. Monitoramento e Governança Contínua

A política não é documento parado — o ciclo periódico inclui:

- Monitoramento de **compliance** (aderência a padrões)
- Monitoramento de **vulnerabilidades**
- **Guard rails** — bloqueio automático de configurações fora do padrão
- Reaplicação de patches
- Pentests recorrentes

## 6. Incidentes e Riscos Eminentes

**Aplicações:** incidentes já em curso ou altamente prováveis de exploração.

**Objetivo:** fluxos de tratamento e governança para vulnerabilidades graves.

| Prioridade | Critério | Resposta |
|---|---|---|
| **Urgente** | Exploração ativa com impacto elevado | Imediata |
| **Importante** | Falha explorável em minutos, alta severidade | Rápida e efetiva |

:::important
O SLA é definido por **nível de risco** + **tipo de acesso** (interno ou externo) — mesma lógica da [classificação de risco](/docs/foundation/classificacao-de-risco/conceitos-e-exemplos) do bloco 03.
:::

## Conformidade regulatória

As políticas existem para manter conformidade com:

- **Bacen** — regulação do Banco Central
- **PCI-DSS** — padrão de dados de cartões
- **SOC 2** — controles de confiança de serviços
- **BSM** — supervisão de mercados

## O que anotar depois

- [ ] Qual o escopo de aplicação de cada política?
- [ ] A diferença entre pentest (detecção) e patch management (correção)
- [ ] O que são guard rails e por que automatizam compliance
- [ ] Como o tipo de acesso (interno × externo) muda o SLA de um incidente

## Referências oficiais

- [PCI Security Standards](https://www.pcisecuritystandards.org/)
- [Banco Central do Brasil — Segurança cibernética](https://www.bcb.gov.br/)
- [AICPA — SOC 2](https://www.aicpa-cima.com/topic/audit-assurance/audit-and-assurance-greater-than-soc-2)
- [OWASP — Secure SDLC](https://owasp.org/www-project-integration-standards/)
