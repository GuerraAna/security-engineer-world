---
sidebar_position: 3
title: "SAST no Pipeline — Gates de Qualidade e Segurança"
sidebar_label: "🛂 SAST no Pipeline"
description: SAST como produto no pipeline CI/CD — deploy padronizado, gateways de vulnerabilidades, Veracode, tratativa de falsos positivos e o fluxo de branches até produção
---

# SAST no Pipeline — Gates de Qualidade e Segurança

:::note Origem do conteúdo
Notas de estudo — o SAST operando como produto dentro de um processo de deploy padronizado: onde ele senta na pipeline, o que bloqueia e como se operam os resultados. O **conceito** de SAST está no [bloco 02](/docs/foundation/shift-left/llm-sast-static-applications-security-testing).
:::

## O fluxo de promoção

Desenvolvimento seguro padronizado segue promoção por ambientes, orquestrada pela pipeline CI/CD:

```text
branch nova (feature/fix)
        ↓
develop / adhoc  →  testes e homologação
        ↓
main  →  produção
```

Cada promoção dispara validações automáticas — e **nada entra em produção sem passar pelos gates**.

## Gateways de pipeline (quality gates)

Gates são **pontos de bloqueio automático**: critério falhou, a promoção para.

| Gate | Valida |
|---|---|
| Build/testes | Compilação e testes unitários |
| **SAST** | Vulnerabilidades no código-fonte (ex.: **Veracode**) |
| SCA | Dependências com CVEs conhecidas |
| Qualidade | Cobertura, code smells, padrões de código |

### O gate de vulnerabilidades

- O scan classifica achados por severidade (crítica → baixa)
- A pipeline define **thresholds**: crítica/alta bloqueia; média alerta; baixa registra
- Sem aprovação, o código não promove para `main`

:::tip Veracode como produto
Scanner SAST que roda **dentro** do CI — retorna severidade, CWE e recomendação de correção por achado, e alimenta o catálogo do [DefectDojo](/docs/foundation/produtos-de-seguranca/defectdojo) para gestão centralizada.
:::

## Vulnerabilidade × falso positivo

A taxa de falsos positivos é a limitação conhecida do SAST — por isso o FP tem **processo próprio**, não é só um botão:

```text
Achado no gate
   ↓
Análise (dev + segurança)
   ├─ Real → correção obrigatória para desbloquear
   └─ Falso positivo → marcação formal + justificativa
```

:::important Por que o FP precisa de governança
Marcar falso positivo sem análise é o atalho clássico para burlar o gate. A marcação deve ser **registrada e revisável** — em auditoria, um FP marcado errado é uma vulnerabilidade ignorada. FP recorrente no mesmo padrão indica regra do scanner a ajustar, não exceção a criar.
:::

## O ciclo completo

```text
branch → push → [build → testes → SAST → SCA]
                     ↓                ↓
              gate falha        gate passa
                     ↓                ↓
          corrige/marca FP      merge → develop
                     ↓                ↓
               re-run           promoção → main
```

## Como os blocos se conectam

| Bloco | Papel |
|---|---|
| [02 · Shift Left](/docs/foundation/shift-left/llm-sast-static-applications-security-testing) | SAST = shift left materializado |
| [03 · Classificação de Risco](/docs/foundation/classificacao-de-risco/conceitos-e-exemplos) | Severidade do achado → prioridade e SLA |
| [04 · Políticas](/docs/foundation/politicas-e-praticas-de-seguranca/desenvolvimento-seguro) | Gate obrigatório = política de dev seguro operacionalizada |
| [05 · DefectDojo](/docs/foundation/produtos-de-seguranca/defectdojo) | Centraliza os achados dos scanners por aplicação |

## O que anotar depois

- [ ] A diferença entre gate de build/testes e gate de segurança
- [ ] Como thresholds por severidade funcionam na promoção
- [ ] O fluxo correto de marcação de falso positivo
- [ ] Onde o SAST senta no caminho branch → develop → main

## Referências oficiais

- [Veracode](https://www.veracode.com/)
- [OWASP — Source Code Analysis Tools](https://owasp.org/www-community/Source_Code_Analysis_Tools)
- [NIST SSDF](https://csrc.nist.gov/Projects/ssdf)
- [GitHub — About branch protection](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches)
