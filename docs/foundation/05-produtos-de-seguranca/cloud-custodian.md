---
sidebar_position: 5
title: "Cloud Custodian — Guardrails e Baseline de Segurança"
sidebar_label: "🌩️  Cloud Custodian"
description: Guardrails automatizados em nuvem com Cloud Custodian — políticas de conformidade em tempo real, baseline de segurança e remediação automática de recursos fora do padrão
---

# Cloud Custodian — Guardrails e Baseline de Segurança

:::note Origem do conteúdo
Notas de estudo — guardrails em nuvem na prática: como o Cloud Custodian aplica políticas de conformidade em tempo real e remedia automaticamente recursos fora da baseline.
:::

## O que é o Cloud Custodian

Ferramenta **open source** de gerenciamento de recursos em nuvem:

- Políticas de segurança e conformidade **em tempo real**
- Gestão de custos — desliga recursos fora do expediente
- Elimina recursos não utilizados

Integrada a Terraform, verifica conformidade **antes do provisionamento** — shift left aplicado à infraestrutura.

## Guardrails

Barreiras de proteção automatizadas que garantem boas práticas — **sem bloquear o trabalho dos desenvolvedores**.

| Tipo | Gatilho |
|---|---|
| **Event-based** | Tempo real, por evento (ex.: criação de instância) |
| **Time-based** | Periódico — estado de recursos existentes |

:::tip Guardrail ≠ bloqueio
A ideia não é impedir o dev de agir — é **corrigir automaticamente** o que sai do padrão. O dev provisiona; o guardrail remedia em segundos.
:::

## Arquitetura de implantação (AWS)

```text
CodeCommit (políticas) → CodePipeline (orquestra) → CodeBuild (AssumeRole)
                                                              ↓
EventBridge (evento: RunInstances) → Lambda custodian-* → remediação
                                    ↑ IAM Roles permitem a ação
```

| Componente | Função |
|---|---|
| CodePipeline | Orquestra a distribuição |
| CodeCommit | Código das políticas |
| CodeBuild | AssumeRole nas contas + distribui Lambdas |
| Lambda | Executa o guardrail |
| EventBridge | Captura eventos (RunInstances) |
| IAM Roles | Permissão de análise e remediação |

## Exemplo: EC2 com imagem não homologada

**Baseline:** só **Golden Images** (homologadas) em instâncias EC2 — AMI improvisada significa configurações inconsistentes e superfície de ataque maior.

**Controle:** detectivo com ação automatizada.

```text
EC2 com AMI não homologada provisionada
        ↓
EventBridge captura RunInstances
        ↓
Lambda custodian-* avalia a AMI
        ↓
shutdown → terminated (automático)
        ↓
CloudTrail: RunInstances + TerminateInstances
```

:::important
No CloudTrail, a remediação aparece como `TerminateInstances` disparado pela função `custodian-*` — evidência auditável de que o guardrail agiu, não uma ação manual.
:::

## Baseline de segurança

Conjunto de configurações **mínimas** que garantem segurança básica:

- Reduz vulnerabilidades, assegura conformidade, cria fundação para outras medidas

| Fonte | Exemplos |
|---|---|
| Frameworks | CIS Benchmarks, NIST, ISO 27001 |
| Por provedor | AWS Well-Architected (pilar segurança), Azure Security Benchmark, Google Cloud Security Foundations |

## A linha que conecta tudo

```text
Baseline (o que é seguro) → Política (regra) → Guardrail (enforcement automático) → Cloud Custodian (ferramenta)
```

É o mesmo encadeamento do [bloco 04](/docs/foundation/politicas-e-praticas-de-seguranca/politicas-de-seguranca-da-informacao): políticas viram mecanismos — e no cloud, o mecanismo é código.

## O que anotar depois

- [ ] Diferença event-based × time-based
- [ ] Papel de cada peça AWS no pipeline de guardrails
- [ ] O que uma Golden Image garante e por que AMI improvisada é risco
- [ ] Como ler a remediação no CloudTrail (TerminateInstances pela Lambda)
- [ ] Baseline = configuração mínima (lado hardening do bloco 04)

## Referências oficiais

- [Cloud Custodian](https://cloudcustodian.io/)
- [AWS Well-Architected — Security Pillar](https://docs.aws.amazon.com/wellarchitected/latest/security-pillar/)
- [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks)
- [Azure Security Benchmark](https://learn.microsoft.com/en-us/security/benchmark/azure/)
