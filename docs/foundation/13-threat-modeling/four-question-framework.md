---
sidebar_position: 1
title: "Threat Modeling — Shostack's 4 Questions"
sidebar_label: ❓  4 Perguntas de Shostack
description: O Four Question Framework de Adam Shostack — modelagem de ameaças simples e ágil em 4 perguntas, aplicável a cada sprint
---

# Threat Modeling — Shostack's 4 Questions

:::note Origem do conteúdo
Notas de estudo — o framework que tira a modelagem de ameaças do pedestal: quatro perguntas que qualquer time consegue responder numa daily.
:::

## Por que modelagem é subutilizada

Prática essencial, mas negligenciada — por falta de tempo, de conhecimento técnico ou pela percepção errada de que é "complexa demais". Na prática, é **simples** e cabe no cotidiano ágil.

## O Four Question Framework

Adam Shostack resumiu threat modeling em 4 perguntas:

| # | Pergunta | Finalidade | Exemplo |
|---|---|---|---|
| 1 | **No que estamos trabalhando?** | Identificar o componente | "Tela de login do e-commerce" |
| 2 | **O que pode dar errado?** | Levantar ameaças | Brute force, SQLi, crawling de API |
| 3 | **O que vamos fazer sobre isso?** | Definir mitigações | CAPTCHA, WAF, rate limit |
| 4 | **Fizemos um bom trabalho?** | Validar suficiência | Medidas bastam? Falta algo? |

:::tip Sem diagrama obrigatório
As perguntas estruturam o raciocínio de segurança **mesmo sem** diagramas arquiteturais elaborados — o papel (e a conversa) bastam para começar.
:::

## Requisitos funcionais como matéria-prima

- Cada **item do backlog** pode ser a resposta da pergunta 1
- As perguntas 2 e 3 viram a análise de ameaça + defesa
- Pergunta 4 fecha o ciclo de qualidade

## Aplicabilidade ágil

Aplicável a **cada sprint, daily ou conversa casual** — não precisa esperar o sistema completo nem a arquitetura final.

## Exemplos práticos

| Funcionalidade | Ameaça | Mitigação |
|---|---|---|
| Login via web | Brute force | CAPTCHA, limite de tentativas |
| Login via API | Abuso de endpoint | API Gateway, WAF, rate limit |
| Tela de cadastro | Dados falsos, injeção | Validação de entrada |

## Conceitos relacionados

| Conceito | Definição |
|---|---|
| **Ameaça** | Possibilidade de algo dar errado |
| **Risco** | Probabilidade da ameaça se concretizar |
| **Vulnerabilidade** | Ausência/falha de proteção que permite a exploração |

:::important Prevenir ≠ reagir
Resposta a incidente **não é** modelagem de ameaça. A metáfora: modelar é **não sair da frente do fogão** enquanto o leite esquenta; responder a incidente é **limpar o fogão depois que o leite derramou**.
:::

## Conclusão

Threat modeling não precisa ser complexo — as 4 perguntas trazem segurança desde o início, de forma prática e ágil. **Fazer algo simples é melhor que não fazer nada**: introduza o processo naturalmente no fluxo do time.

## O que anotar depois

- [ ] As 4 perguntas de cor — e o que cada uma responde
- [ ] Ameaça × risco × vulnerabilidade
- [ ] A metáfora do leite no fogão (prevenir × reagir)
- [ ] Por que qualquer item do backlog já é ponto de partida

## Referências oficiais

- [Threat Modeling Manifesto](https://www.threatmodelingmanifesto.org/)
- [Adam Shostack — Threat Modeling](https://shostack.org/books/threat-modeling-book)
- [OWASP Threat Modeling](https://owasp.org/www-community/Threat_Modeling)
