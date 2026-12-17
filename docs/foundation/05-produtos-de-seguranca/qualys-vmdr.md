---
sidebar_position: 4
title: "Qualys VMDR — Vulnerabilidades e Compliance Check"
sidebar_label: "🛰️  Qualys VMDR"
description: Gestão de vulnerabilidades de infraestrutura com Qualys VMDR — CVE × QID, compliance check por baselines, correlação GRC + CMDB e cobertura via agentes
---

# Qualys VMDR — Vulnerabilidades e Compliance Check

:::note Origem do conteúdo
Notas de estudo — como funciona a gestão de vulnerabilidades de infraestrutura com Qualys VMDR e a correlação com plataformas GRC para atribuir responsáveis.
:::

## As duas peças do processo

| Ferramenta | Papel |
|---|---|
| **Qualys VMDR** | Detecta e gerencia vulnerabilidades (CVEs e QIDs) + compliance check de configurações |
| **GRC** (ex.: RSA Archer) | Correlaciona achados com ativos e responsáveis; consolida para ações conforme políticas |

:::tip Por que via GRC e não direto no scanner
Em ambientes grandes, poucos times têm acesso direto ao scanner. O achado chega já correlacionado — **a pessoa certa vê a vulnerabilidade do ativo certo**.
:::

## CVE × QID

| | CVE | QID |
|---|---|---|
| O que é | Identificador único de uma vulnerabilidade publicada | Agrupamento de múltiplos CVEs relacionados |
| Agrupa por | — | Componente afetado + similaridade (ex.: pacote de updates do Windows) |
| Benefício | Referência universal | **Remediação consolidada** — um QID de Windows Server pode reunir 35 CVEs numa única ação de patch |

## O terço invisível: vulns sem CVE

Dados da Flashpoint (VulnDB):

```text
~339 mil vulnerabilidades catalogadas
~101 mil (~30%) NÃO possuem CVE
```

:::important
Ignorar vulnerabilidades sem CVE deixa um terço do problema invisível. O Qualys detecta e alerta mesmo sem CVE associado — mais um motivo para não depender só de listas CVE.
:::

## CWE → CVE (a linha do tempo)

- **CWE**: a falha estrutural no software (ex.: buffer overflow) — existe no desenvolvimento
- **CVE**: quando essa fraqueza não corrigida vira vulnerabilidade **publicada** após o lançamento

A mesma distinção detalhada no [bloco 01](/docs/foundation/fundamentos-de-seguranca/vulnerabilidades-e-fraquezas).

## Compliance check × configuração segura

O VMDR também avalia se os sistemas seguem boas práticas — baseado em **CIS Benchmarks** e baselines internos.

| Contexto | Vulnerabilidade (patch) | Configuração segura (baseline) |
|---|---|---|
| Celular | Atualização de segurança pendente | Bloqueio por digital/Face ID |
| Servidor | Pacote sem correção | Desativar login root via SSH, bloquear USB |

:::tip Dois problemas diferentes
CVE sem patch = vulnerabilidade conhecida esperando exploração. Baseline quebrado = porta deixada aberta por configuração. O compliance check cobre o segundo caso — e é o mesmo hardening do [bloco 04](/docs/foundation/politicas-e-praticas-de-seguranca/patch-hardening-e-incidentes).
:::

## O fluxo de dados

```text
Scans (vuln + compliance) → Qualys → GRC
                                       ↓
                      Correlação com CMDB → dono do ativo
                                       ↓
               Tratativa conforme políticas + rastreabilidade
```

O GRC é o que transforma uma lista de achados em **tarefas atribuídas**: delegação por ativo + rastreabilidade das ações.

## Agentes: sem agente, sem visibilidade

- O Qualys opera com **agentes instalados** em servidores e estações
- Ativo sem agente = ativo sem scan = ativo invisível para a gestão
- Se uma máquina não aparece na plataforma, provável causa é ausência do agente — a cobertura de agentes é o fundamento de todo o processo

## O que anotar depois

- [ ] Diferença CVE × QID e por que QID consolida remediação
- [ ] Os ~30% de vulnerabilidades sem CVE (Flashpoint/VulnDB)
- [ ] Compliance check = baseline (configuração) × patch (CVE)
- [ ] O papel do GRC: correlacionar achado → ativo → dono via CMDB
- [ ] Cobertura de agentes como pré-condição da visibilidade

## Referências oficiais

- [Qualys VMDR](https://www.qualys.com/apps/vulnerability-management-detection-response/)
- [RSA Archer](https://www.archerirm.com/)
- [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks)
- [CVE (MITRE)](https://www.cve.org/) · [CWE (MITRE)](https://cwe.mitre.org/)
