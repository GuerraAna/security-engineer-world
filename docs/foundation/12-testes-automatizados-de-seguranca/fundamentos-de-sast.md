---
sidebar_position: 1
title: Fundamentos de SAST
sidebar_label: 🔎  Fundamentos de SAST
description: Static Application Security Testing — análise de código sem execução no Shift Left; scan full × incremental, quando full é obrigatório e falsos positivos
---

# Fundamentos de SAST

:::note Origem do conteúdo
Notas de estudo — como o SAST funciona na esteira: os dois tipos de scan, quando cada um é obrigatório e os cuidados para não perder contexto nem travar o pipeline.
:::

## O que é SAST

**Static Application Security Testing** — analisa código-fonte, bytecode ou binário em busca de vulnerabilidades **sem executar** o programa. Atua no início do ciclo ([Shift Left](../02-shift-left/llm-dast-e-iast.md)), identificando falhas cedo — mais barato e rápido de corrigir.

## Os dois tipos de scan

| | **Full** | **Incremental** |
|---|---|---|
| Escopo | 100% do código | Só o que mudou desde o último full |
| Velocidade | Lento | Muito rápido |
| Findings | Máximo | Menor (analisa menos) |
| Quando | Madrugada/fins de semana, periodicamente | Durante o dia — CI, hotfixes |
| Disponibilidade | Todas as ferramentas | Nem todas (ex.: Checkmarx permite até ~7% de alteração) |

:::tip Estratégia da esteira
Incremental durante o dia para não travar o pipeline; full à noite para a visão completa. Alinhar a estratégia com DevOps — qualidade sem perder performance.
:::

## Como o incremental funciona

Compara as mudanças com o último full: alterou 2 arquivos → escaneia esses + os relacionados (*closure files*).

:::warning Perda de contexto
Muitos incrementais seguidos fazem a ferramenta perder contexto — scans full periódicos são obrigatórios. Algumas ferramentas (ex.: Checkmarx) forçam um full automaticamente após ~10 incrementais.
:::

## Quando full é obrigatório

- Mudança de **presets** ou regras de análise
- **Atualização da versão** da ferramenta
- **Customização de queries**
- Alteração de mais de ~7% do código
- **Nova branch** ou **primeiro scan** de um projeto
- **Código gerado automaticamente** (ex.: GeneXus) — altera tudo e confunde o incremental

## Validação × sanitização

| | Pergunta | Efeito |
|---|---|---|
| **Validação** | É seguro? `if` → true/false | Não altera o valor — só verifica |
| **Sanitização** | — | **Modifica** o valor para torná-lo seguro (ex.: remover caracteres especiais) |

Detalhado no bloco anterior: [Validação de Entradas](../10-validacao-de-entrada/validacao-de-entradas.md).

## Desafios comuns

- **Falso positivo**: alerta de vulnerabilidade que não é real
- **Falso negativo**: vulnerabilidade real não identificada
- **Tuning** e personalização de regras reduzem ambos

## Conclusão

SAST não é complexo — mas exige entender as diferenças e limitações de cada tipo de scan. Usar cada um no momento certo é crucial para a estratégia DevSecOps: incremental garante velocidade no dia a dia, full garante a visão global.

## O que anotar depois

- [ ] Full × incremental — escopo, velocidade e quando usar cada um
- [ ] Os 6 gatilhos de full obrigatório
- [ ] Por que incrementais sucessivos perdem contexto
- [ ] Falso positivo × falso negativo e o papel do tuning

## Referências oficiais

- [OWASP DevSecOps Guideline — SAST](https://owasp.org/www-project-devsecops-guideline/)
- [OWASP Source Code Analysis Tools](https://owasp.org/www-community/Source_Code_Analysis_Tools)
- [NIST — Source Code Security Analyzers](https://samate.nist.gov/)
