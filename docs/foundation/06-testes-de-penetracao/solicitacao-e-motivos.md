---
sidebar_position: 2
title: "Solicitação e Motivos para Pentest"
sidebar_label: "🎫 Solicitação de Pentest"
description: "Como se solicita um pentest — self-service × manual, tickets, aprovação e orçamento — e os dois motivadores: segurança real e compliance (ISO 27001, PCI-DSS, SOC 2)"
---

# Solicitação e Motivos para Pentest

:::note Origem do conteúdo
Notas de estudo — o processo de solicitar um pentest (do ticket ao fornecedor) e os motivadores que levam empresas a testar: segurança de verdade ou compliance.
:::

## Self-service × processo manual

| Porte | Modelo |
|---|---|
| Empresa grande | **Self-service** automatizado — o volume de solicitações inviabiliza burocracia |
| Empresa menor | Processo manual — e-mail/telefone direto é suficiente |

## O ticket de solicitação

Plataformas de chamados (ServiceNow, Jira) registram a solicitação. O ticket precisa de:

- **Escopo** do teste
- **Aplicação** a ser testada
- **Justificativa** (ex.: aplicação crítica)
- **Aprovadores** (gerente, superintendente)
- **Fornecedores** aprovados ou pré-aprovados

### Fluxo automatizado

```text
Ticket (escopo + justificativa) → aprovação → fornecedores
                                                    ↓
                        orçamentos → menor valor aprovado
                                     (ou justificativa p/ outra escolha)
```

## Após a aprovação — o que o fornecedor precisa

- **Acesso** à aplicação
- **URL**
- **Conta de usuário** — mínimo possível ou admin limitado

### Tipos de teste

| Tipo | Descrição |
|---|---|
| Cego | Só o IP/liberação de rede — simula atacante sem credencial |
| Com acesso mínimo | Credencial básica — testa **escalonamento de privilégios** |

:::tip Escopo por objetivo
Em vez de "teste tudo", o escopo pode mirar um alvo: "atingir a base de clientes da aplicação de pagamento". O pentester escolhe o caminho — o que importa é o ponto sensível atingido (ou não).
:::

## Documentar o processo

Fluxo documentado evita improviso: canal de entrada → dados necessários → ticket com fornecedor → acompanhamento (orçamento → aprovação → execução).

## Os dois motivadores

### a) Segurança real

Detectar vulnerabilidades de verdade para **corrigir proativamente**.

### b) Compliance

O motivo mais comum — exigido por normas e certificações:

- **ISO 27001 / 27002**
- **PCI-DSS**
- **SOC 2**

## Compliance: benefício e armadilha

| Face | Descrição |
|---|---|
| **Positiva** | Impulsiona práticas de segurança, garante mínimo de controle |
| **Armadilha** | Norma exige só a *existência* do teste — "pentest anual" sem obrigar correção dos findings → teste "pra cumprir tabela" |

:::important SOC 2 e a flexibilidade
O SOC 2 deixa a empresa definir *como* atende ao requisito (ex.: "corrigir findings em até 90 dias") — e o auditor avalia se o processo definido é eficaz. A qualidade entra pela porta da governança, não da regra.
:::

## O cenário ideal

```text
Segurança real  +  Compliance  =  cumpre a norma E corrige os achados
```

O problema não é testar por compliance — é testar **só** por compliance.

## O que anotar depois

- [ ] O que um ticket de solicitação precisa conter
- [ ] Teste cego × acesso mínimo — o que cada um mede
- [ ] Escopo por objetivo × escopo por cobertura
- [ ] A armadilha do "cumprir tabela" e como SOC 2 contorna

## Referências oficiais

- [PCI-DSS — Penetration Testing Guidance](https://www.pcisecuritystandards.org/)
- [ISO/IEC 27001](https://www.iso.org/standard/27001)
- [AICPA — SOC 2](https://www.aicpa-cima.com/topic/audit-assurance/audit-and-assurance-greater-than-soc-2)
- [PTES](http://www.pentest-standard.org/)
