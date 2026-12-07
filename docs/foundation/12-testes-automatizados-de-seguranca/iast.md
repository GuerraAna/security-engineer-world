---
sidebar_position: 4
title: "IAST — Interactive Application Security Testing"
sidebar_label: 🩻 IAST
description: Teste interativo — agente no servidor monitorando a execução real durante o QA; caixa cinza, menos falsos positivos e descoberta de superfícies não exercitadas
---

# IAST — Interactive Application Security Testing

:::note Origem do conteúdo
Notas de estudo — o teste que roda **dentro** da aplicação enquanto o QA a exercita: como o agente funciona, o que ele enxerga e por que é o elo entre SAST e DAST.
:::

## O que é IAST

**Interactive Application Security Testing** — testa **durante a execução**, unindo elementos de SAST e DAST. Integra-se aos testes de homologação/QA no CI/CD — **nunca em produção**.

## Como funciona

- **Scanner passivo** — diferente do DAST, que interage ativamente
- **Agente no servidor** intercepta requests/responses em tempo real enquanto os testes rodam (ex.: Selenium)
- Acesso a stack trace, bibliotecas, DLLs, mensagens de erro → **caixa cinza**

## SAST × DAST × IAST

| Característica | SAST | DAST | IAST |
|---|---|---|---|
| Caixa | Branca | Preta | **Cinza** |
| Linguagem | Alta dependência | Nenhuma | Alta (Java, .NET, Node.js) |
| Contexto | Nenhum | Parcial | **Rico** — executa junto |
| Velocidade | Muito rápido | Lento (crawling) | Variável (execução real) |
| Acesso ao código | Sim | Não | Não — mas acesso ao **runtime** |
| Uso ideal | Build | Pós-deploy (pré-prod) | **QA / validação funcional** |

## Integração com QA

:::tip Segurança sem atrito
O IAST monitora as interações dos **testes funcionais** — manuais ou automatizados (Selenium). O QA valida a aplicação; o IAST captura os riscos no mesmo passeio. Nenhuma ação extra do time de segurança.
:::

## Benefícios

- **Alta precisão** — menos falsos positivos
- **Contexto enriquecido**: fluxo de execução + stack trace ajudam o dev a corrigir
- **Descoberta de superfícies**: rotas e APIs não exercitadas pelos testes → reduz superfície de ataque
- Detecta: XSS, SQLi, insecure cookies, file inclusion, login sem auditoria
- **Complementa** SAST e DAST — defesa em profundidade, não substituição

## Limitações

- **Linguagens limitadas** (na ferramenta de referência): Java, .NET, Node.js
- **Nunca em produção** — o agente impacta performance e adiciona risco
- Precisa de **interações reais** — não testa sozinho

## Na prática

Em apps de treino como WebGoat e Benchmark, o painel mostra em tempo real: vulnerabilidades por criticidade, request/response, stack trace, APIs descobertas e dados de SCA.

## Posição no ciclo

```text
build → deploy em homologação → QA testa (IAST observa) → deploy em produção
```

## Conclusão

IAST = **contexto de execução + precisão + zero atrito com o dev**. Usar junto com SAST, DAST e SCA para cobertura completa — em ambientes com testes bem estruturados, excelente retorno de investimento em segurança.

## O que anotar depois

- [ ] Por que IAST é caixa cinza e scanner passivo
- [ ] A tabela SAST × DAST × IAST — caixa, contexto, momento de uso
- [ ] Como a integração com QA elimina atrito
- [ ] As 3 limitações (linguagem, produção, dependência de interação)

## Referências oficiais

- [OWASP DevSecOps Guideline](https://owasp.org/www-project-devsecops-guideline/)
- [OWASP WebGoat](https://owasp.org/www-project-webgoat/)
- [NIST SAMATE — Tool Taxonomy](https://samate.nist.gov/)
