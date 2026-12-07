---
sidebar_position: 1
title: "Documentação Eficaz em Segurança de Aplicações"
sidebar_label: "📄 Documentação Eficaz"
description: Documentação como ferramenta de segurança — o mínimo viável (objetivo, stack, logs, responsável, DFD), o custo real de não documentar e práticas de documentação contínua
---

# Documentação Eficaz em Segurança de Aplicações

:::note Origem do conteúdo
Notas de estudo — por que documentação é negligenciada, o mínimo que precisa existir, o que a falta dela custa num incidente e como documentar sem burocracia.
:::

## O seguro de carro do software

Documentação é negligenciada porque parece burocrática e não gera valor imediato — **é como seguro: desnecessário até o dia do acidente**. Quando o incidente vem, ela é a diferença entre resposta rápida e caos.

## Por que documentar

**Ninguém sabe tudo** — nem os times mais maduros. Documentar garante:

- Informação acessível a todos
- Conhecimento **independente de indivíduos**
- Em crise, todos sabem **onde buscar** o que precisam

## O mínimo viável

| Item | A pergunta que responde |
|---|---|
| Objetivo | O que a aplicação faz? |
| Stack | Linguagens e frameworks? |
| Hospedagem | Onde roda — servidores, clusters, contas cloud? |
| Logs | Onde estão e que tipo (access, debug, audit)? |
| Responsável | Quem responde — nome, cargo, contato? |
| Integrações | Quais APIs chama? Com quem conversa? |
| Fluxo de dados | DFD simples |

## O custo de não documentar

:::danger
Em incidentes graves, times gastam **2–3 dias** só para descobrir o que a aplicação faz, onde estão os logs, quem é o responsável e do que ela depende. É negligência profissional — um atraso que amplifica o impacto do incidente.
:::

## Boas práticas

### Arquivos simples bastam

| Arquivo | Conteúdo |
|---|---|
| `README.md` | Objetivo, tecnologias, resumo |
| `SECURITY.md` | Logs, conexões, fluxos, responsáveis |

### Não precisa ser sofisticado

Fluxograma básico — até desenhado no papel — já guia investigação e resposta rápida.

### Disciplina contínua

```text
faz → documenta → testa → documenta
        (10–20% da sprint)
```

Documentar no fim do projeto = documentar nunca.

## O papel do AppSec

O time de segurança precisa saber desde o início:

- Onde estão os logs
- A modelagem de ameaças (se houver)
- O que foi — e o que não foi — implementado em segurança

É a mesma lógica do [desenvolvimento seguro do bloco 04](/docs/foundation/politicas-e-praticas-de-seguranca/desenvolvimento-seguro): segurança no processo, não no final.

## Contexto além da própria tarefa

Todo desenvolvedor deve entender o **contexto do sistema** — o propósito geral da aplicação, não só a tela que codifica. Isso influencia qualidade, segurança e usabilidade diretamente.

## Valor estratégico

Documentação serve também para **auditorias**, **revisões de segurança**, **manutenção futura** e **integração entre times** — não só resposta a incidentes.

:::important
Documentar é um **contrato**: ninguém olha até dar problema — mas quando precisa, é o que te protege. Pequenos investimentos hoje evitam grandes desastres amanhã.
:::

## O que anotar depois

- [ ] Os 7 itens do mínimo viável (objetivo → DFD)
- [ ] README.md × SECURITY.md — o que vai em cada um
- [ ] A regra dos 10–20% da sprint para documentação
- [ ] O que o AppSec precisa saber desde o início do projeto

## Referências oficiais

- [GitHub — SECURITY.md](https://docs.github.com/en/code-security/getting-started/adding-a-security-policy-to-your-repository)
- [OWASP — Threat Modeling (DFD)](https://owasp.org/www-community/Threat_Modeling)
- [Write the Docs](https://www.writethedocs.org/)
