---
sidebar_position: 3
title: "DAST — Dynamic Application Security Testing"
sidebar_label: 🕷️ DAST
description: Teste dinâmico no post-build — caixa preta via HTTP, autenticação, políticas e perfis, integração com pipeline, particularidades para APIs e DAST × pentest
---

# DAST — Dynamic Application Security Testing

:::note Origem do conteúdo
Notas de estudo — o teste que roda contra a aplicação em execução: como configurar autenticação, perfis e pipeline sem transformar o scanner em um problema de disponibilidade.
:::

## Onde o DAST se encaixa

```text
PRE-BUILD                          POST-BUILD
pre-commit hooks ─┐
IDE / plug-ins ───┤
secret manager ───┼─ protege o código e o dev
SCA (deps) ───────┤
SAST (código) ────┘                DAST (app rodando)
```

**DAST** precisa de uma aplicação **funcionando** — não olha o código-fonte, olha o comportamento em runtime.

:::info Conceito e IAST
A visão conceitual de DAST + IAST (caixa cinza via agente) está no bloco 02: [DAST e IAST](../02-shift-left/llm-dast-e-iast.md). Esta página aprofunda a operação: autenticação, perfis, pipeline e APIs.
:::

## SAST × DAST

| Característica | SAST (estático) | DAST (dinâmico) |
|---|---|---|
| Linguagem | Dependente | Independente (foca em HTTP) |
| Contexto | Código puro | Respostas do servidor |
| Velocidade | Rápido (memória) | Lento (HTTP, crawler, latência) |
| Caixa | White-box | **Black-box** (só URL) |

## Como funciona

Varre microserviços, APIs e websites enviando **requests maliciosos** — a vulnerabilidade é detectada pela **resposta** do servidor.

:::warning Autenticação é pré-requisito
Sem configurar, o scan só enxerga as áreas públicas. Suporte típico: Form Authentication, Basic/NTLM, Header Auth, Client Certificates, OAuth.
:::

## Ferramentas

| Tipo | Ferramenta |
|---|---|
| Enterprise | Acunetix |
| Open source | OWASP ZAP, Arachni |
| Adjacente | Burp Suite — voltado a OAST/teste manual, não é DAST |

## Políticas e perfis

- **Security checks**: SQLi, Command Injection, XSS, CSRF, brute force…
- **Escopo**: domínio inteiro × URLs específicas; exclusões via regex
- **Janela**: rodar só fim de semana/madrugada
- **Rate limit**: requisições por segundo
- **Notificações**: Slack, e-mail

## Integração com pipeline

- Dispara scan automaticamente após deploy (Jenkins, Azure DevOps, GitHub Actions, GitLab, Bamboo)
- Configurável para **quebrar ou não o build** conforme criticidade
- Integra com gestão de vulnerabilidades — abertura automática de issues (ex.: Jira)

## Particularidades para APIs

:::important API não tem crawler
Sem páginas para navegar, o DAST precisa de **documentação estruturada**: Swagger/OpenAPI (YAML/JSON), Postman Collections ou WSDL.
:::

## DAST ≠ pentest

- Pentester **pensa, cria e adapta** o ataque
- DAST segue **padrões pré-definidos** de payloads e assinaturas
- DAST **ajuda** o pentester — não o substitui

## Dicas práticas

- [ ] **Nunca em produção direto** — risco de lentidão ou queda
- [ ] Perfis específicos por parte do sistema (ex.: só checkout)
- [ ] Autenticação correta para cobrir áreas autenticadas
- [ ] DAST + SAST + SCA = camadas diferentes, não concorrentes
- [ ] Automatizar sempre — sem automação, DevSecOps não se sustenta

## Conclusão

O DAST enxerga o que o código parado não mostra: a superfície de ataque real em runtime. Configure bem — escopo, autenticação, janela — mesmo em versões open source, e deixe a automação sustentar o processo.

## O que anotar depois

- [ ] Pre-build × post-build — onde cada ferramenta senta
- [ ] SAST × DAST: linguagem, contexto, velocidade, caixa
- [ ] Por que autenticação é pré-requisito do scan
- [ ] API × site: por que precisa de spec em vez de crawler
- [ ] DAST ajuda o pentester, não o substitui

## Referências oficiais

- [OWASP ZAP](https://www.zaproxy.org/)
- [OWASP DevSecOps Guideline](https://owasp.org/www-project-devsecops-guideline/)
- [OWASP API Security Top 10](https://owasp.org/API-Security/)
