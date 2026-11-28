---
sidebar_position: 5
title: "Patch Management, Hardening e Incidentes de Risco Iminente"
sidebar_label: "🩹 Patch e Hardening"
description: Três políticas operacionais — patch management com SLAs por criticidade, compliance check de hardening e a política soberana de risco iminente — mais ferramentas GRC e contexto regulatório
---

# Patch Management, Hardening e Incidentes de Risco Iminente

:::note Origem do conteúdo
Notas de estudo — três políticas que se complementam: a rotina de patches, a verificação trimestral de hardening e a resposta emergencial que sobrepõe todas elas quando o risco é iminente.
:::

## A hierarquia de resposta

```text
Rotina:  Patch Management (mensal) + Compliance Check (trimestral)
                ↓ quando o risco é iminente
Soberana: Incidente de Risco Iminente → war room, SLA agressivo
```

## 1. Política de Patch Management

**Objetivo:** gerenciar a aplicação de correções para vulnerabilidades divulgadas pelos fornecedores das tecnologias em uso.

| Ponto | Detalhe |
|---|---|
| Abrangência | Toda a organização e empresas do grupo |
| Scans | Varreduras **mensais** para identificar vulnerabilidades |
| SLAs | Diferenciados por criticidade — maior risco, menor prazo |
| Indicadores | Métricas de saúde medem a eficiência do processo |
| Exceções | Fluxos formais quando a correção não pode ser aplicada |
| Papéis | Definidos: análise de vulnerabilidades, tecnologia, risco operacional |

## 2. Política de Compliance Check de Hardening

**Objetivo:** validar a conformidade dos equipamentos com os requisitos de configuração segura definidos pela arquitetura.

- **Execução:** time de segurança, periodicidade **trimestral**
- **Itens de segurança:** definidos previamente pela arquitetura
- **SLAs e exceções:** claramente documentados
- **Finalidade:** manter o ambiente atualizado, controlado e seguro

:::tip Patch × Hardening
Patch corrige o que o fornecedor lançou; hardening verifica se a configuração continua dentro do baseline. São frentes diferentes — e ambas têm SLA próprio.
:::

## 3. Política de Incidente de Risco Iminente

**Objetivo:** responder rapidamente a vulnerabilidades críticas ou falhas de configuração com risco iminente ou em exploração ativa.

- **Soberana:** sobrepõe os SLAs das políticas de patch e hardening — prazos mais agressivos
- **War rooms:** equipes multidisciplinares, incluindo executivos, na resposta
- **Resposta imediata:** atuação emergencial para correções urgentes

:::important
Quando a política de risco iminente entra em cena, a lógica inverte: não se espera o SLA normal — abre-se war room e o relógio corre em horas, não dias.
:::

## 4. Ferramentas de suporte — GRC

Plataformas GRC (ex.: **Archer**) são usadas para:

- Consultar e gerenciar vulnerabilidades e itens de não conformidade
- Dar aos responsáveis visibilidade das vulnerabilidades **atribuídas aos seus ativos**

## 5. Governança e conformidade

As políticas existem para atender:

**Reguladores e frameworks:**

- Banco Central (BC)
- CVM — para corretoras
- PCI-DSS — proteção de dados de cartões

**Validações externas:**

- Auditorias anuais por empresas externas
- Certificações periódicas: **ISO 27002** (boas práticas de SI) e **PCI-DSS**

## O que anotar depois

- [ ] Periodicidades: scans mensais (patch) × checagem trimestral (hardening)
- [ ] O que torna a política de risco iminente "soberana" sobre os SLAs
- [ ] O papel das ferramentas GRC na atribuição de vulnerabilidades por ativo
- [ ] Quais reguladores e certificações sustentam as políticas

## Referências oficiais

- [NIST — Guide to Enterprise Patch Management](https://csrc.nist.gov/publications/detail/sp/800-40/rev-4/final)
- [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks)
- [ISO/IEC 27002](https://www.iso.org/standard/75652.html)
- [PCI Security Standards](https://www.pcisecuritystandards.org/)
