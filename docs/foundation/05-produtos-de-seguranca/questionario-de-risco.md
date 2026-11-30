---
sidebar_position: 2
title: "Questionário de Risco"
sidebar_label: "📋 Questionário de Risco"
description: As 16 perguntas que classificam o risco de uma aplicação — motivação do atacante, superfície de acesso, facilidade de exploração, impacto financeiro e reputacional
---

# Questionário de Risco

:::note Origem do conteúdo
Notas de estudo — o questionário que avalia impacto × probabilidade de ataques em aplicações, pergunta por pergunta, com exemplos de pontuação em cada extremo.
:::

## O que ele mede

Cada pergunta revela um aspecto da **superfície de ataque** ou do **impacto potencial** — da motivação do atacante ao dano reputacional. É a formalização do raciocínio impacto × probabilidade da [classificação de risco](/docs/foundation/classificacao-de-risco/conceitos-e-exemplos).

## As 16 perguntas

### Sobre o atacante e o acesso

| # | Pergunta | Extremo baixo risco | Extremo alto risco |
|---|---|---|---|
| 1 | **Motivação do atacante** | Landing page (só indisponibilidade) | Transações financeiras (lucro) |
| 2 | **Nível de acesso necessário** | Contas livres, pouca validação | VPN + SSO + MFA |
| 3 | **Público-alvo** | Desenvolvedores (ambiente dev) | Usuários anônimos na internet |
| 4 | **Habilidade técnica p/ explorar** | Engenharia reversa, bypass de certificado | Plataforma conhecida, sem técnica |
| 5 | **Facilidade de descoberta** | App com ofuscação + anti-root | Basic Auth decodificável |
| 6 | **Facilidade de exploração** | Só teórica (certificado, pré-reqs) | Automatizada por ferramenta |
| 7 | **Conhecimento da vulnerabilidade** | Zero-day / framework obscuro | CVE pública |

### Sobre a detecção e o uso

| # | Pergunta | Extremo baixo risco | Extremo alto risco |
|---|---|---|---|
| 8 | **Monitoramento** | Logs + alertas refinados | Sem logs nem alertas |
| 9 | **Nível de acesso p/ uso** | Interno e restrito (diretores) | Externo e público |

### Sobre o impacto

| # | Pergunta | Extremo baixo risco | Extremo alto risco |
|---|---|---|---|
| 10 | **Transações financeiras** | Sistema de chamados | QR Code de pagamento |
| 11 | **Volume de dados em vazamento** | Página sem coleta | Milhões de registros |
| 12 | **Conformidade com normas** | Sem exigência | PCI-DSS |
| 13 | **Dano reputacional** | Landing page | App com dados de clientes |
| 14 | **Dano financeiro potencial** | Sem envolvimento financeiro | Aplicação transacional |
| 15 | **Rastreabilidade** | Logs por usuário | Requisições anônimas |
| 16 | **Impacto na disponibilidade** | Serviço secundário | Serviço crítico |

:::tip Como ler a tabela
Em cada linha, a coluna da esquerda é o cenário que *pesa menos* no score e a da direita o que *pesa mais*. O questionário transforma essas posições num nível de risco — o mesmo que alimenta SLAs e priorização no [DefectDojo](/docs/foundation/produtos-de-seguranca/defectdojo).
:::

## Por que importa

O questionário identifica riscos **antes** da produção ou em auditorias regulares — e é o que dá ao identificador da aplicação o contexto de risco que dispara requisitos, scans e pentests.

## O que anotar depois

- [ ] A divisão conceitual: perguntas de atacante/acesso × detecção × impacto
- [ ] Diferença entre facilidade de descoberta (5) e de exploração (6)
- [ ] Vulnerabilidade conhecida (CVE) × zero-day no item 7
- [ ] Como o score do questionário alimenta SLAs e ativação

## Referências oficiais

- [OWASP Risk Rating Methodology](https://owasp.org/www-community/OWASP_Risk_Rating_Methodology)
- [DefectDojo](https://www.defectdojo.org/)
- [CVSS (FIRST)](https://www.first.org/cvss/)
