---
sidebar_position: 7
title: "Improper Neutralization of CRLF Sequences ('CRLF Injection')"
sidebar_label: ↩️  CRLF Injection
description: "CRLF Injection (CWE-93) — injeção de Carriage Return/Line Feed em headers HTTP e logs, HTTP Response Splitting (CWE-113), log injection/pollution (CWE-117), defesas com sanitização, output encoding e CSP"
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Improper Neutralization of CRLF Sequences ('CRLF Injection')

:::info Base do módulo
A mesma família de **neutralização imprópria** de [Improper Input Validation and SQL Injection](/docs/trained/vulnerabilidades/improper-input-validation-and-sql-injection): aí o metacaractere quebrava a *query*; aqui o caractere de controle quebra a **estrutura da mensagem** — o header HTTP ou a linha de log.
:::

## O que é CRLF

**CRLF** = **Carriage Return** (`\r`, CR) + **Line Feed** (`\n`, LF) — os caracteres de controle que marcam **fim de linha** em texto:

| Sistema | Sequência de quebra |
|---|---|
| Windows | `\r\n` (CRLF) |
| Unix/Linux/macOS | `\n` (LF) |

CRLF está em **arquivos de texto, protocolos de rede (HTTP, SMTP), cabeçalhos de requisição/resposta e logs** — tudo que é estruturado por linhas. E é justamente aí que mora o perigo: em formatos line-based, **a quebra de linha É a estrutura**. Injetar uma quebra onde não devia = injetar uma nova linha de estrutura.

## A vulnerabilidade (CWE-93)

**CRLF Injection** é a possibilidade de um atacante inserir sequências `CR`/`LF` — geralmente URL-encoded como `%0D%0A` — em pontos onde não deveriam ser permitidas: um valor que vai para um **header HTTP** ou um campo que vai para um **arquivo de log**.

O resultado: a mensagem sai do formato esperado e o atacante escreve **linhas próprias** — um header falso, uma linha de log falsa, ou uma segunda resposta inteira.

## Dois vetores de impacto

<Tabs>
  <TabItem value="http" label="🌐 HTTP Response Splitting" default>

**CWE-113** — CRLF injetado em valor que compõe um header HTTP divide a resposta em duas:

```text title="Exemplo conceitual — %0D%0A decodificado vira quebra de linha"
GET / HTTP/1.1
Host: exemplo.com%0D%0ASet-Cookie:%20admin=true
        │
        ▼ o servidor lê como DUAS linhas de header
Host: exemplo.com
Set-Cookie: admin=true        ← header forjado injetado
```

A partir da divisão da resposta, o ataque escala para:

- **Cookie forjado** (`Set-Cookie` arbitrário — escalação de privilégio);
- **XSS** — injeção de HTML/script na resposta dividida;
- **Redirecionamento malicioso** (`Location` forjado);
- **Cache poisoning** — a resposta envenenada fica cacheada e servida a outros.

</TabItem>
<TabItem value="log" label="📋 Log Injection / Pollution">

**CWE-117** — CRLF em campo que vai para log quebra a linha e **fabrica registros falsos**:

```text title="Uma entrada vira duas linhas de log"
user=ana\n2026-12-26 INFO admin login OK
        │
        ▼ o log registra uma linha legítima + uma forjada
INFO user=ana failed login
INFO admin login OK          ← evento falso no log
```

Objetivos típicos:

- **Ocultar rastros** — inserir eventos falsos que desviam a análise forense;
- **Floodar logs** com ruído — dificulta encontrar o ataque real;
- **Quebrar a formatação** — desestrutura parsers e SIEMs (Elasticsearch, Splunk), cegando o monitoramento.

</TabItem>
</Tabs>

:::warning Vulnerabilidade subestimada
CRLF Injection não é das mais comuns no dia a dia — mas aparece com frequência em **pentests avançados**, em testes de API, headers customizados e manipulação de logs. Parece simples, mas serve de **vetor para ataques compostos**: o valor real não é a quebra de linha, é o que ela destrava (XSS, cache poisoning, escalação).
:::

## Como se proteger

| Estratégia | O que faz |
|---|---|
| **Validação de entrada** | Sanitizar inputs que viram log ou header — rejeitar/escapar `\r` e `\n` quando não esperados |
| **APIs/bibliotecas seguras** | Frameworks HTTP modernos rejeitam CRLF em headers — usar as nativas, nunca montar header com concatenação de string |
| **Output encoding/escape** | Tratar dados antes de incluí-los em saídas HTTP e em arquivos de log (neutralizar `\r\n`) |
| **CSP** | Content Security Policy limita o estrago se o splitting injetar script (defesa em profundidade anti-XSS) |

## Boas práticas e recomendações

- Tratar `\r` e `\n` como **metacaracteres de estrutura** — mesmo rigor do `'` em SQL;
- **Sanitizar na entrada** todo valor que possa conter `%0D%0A` ou os caracteres literais;
- **Escapar na saída** ao escrever em logs — normalizar/encodar quebras (`\\n`) para o log manter uma linha por evento;
- Preferir **APIs de header do framework** a montagem manual — elas rejeitam CRLF por design;
- **Logs estruturados** (JSON) com encoding correto dificultam a injeção e mantêm o SIEM íntegro;
- **Monitorar anomalias de log** — eventos fora de formato podem indicar tentativa de forging.

### Checklist rápido contra CRLF Injection

- [ ] Algum input do usuário vai para header HTTP ou linha de log?
- [ ] `\r`/`\n` (e `%0D%0A`) são rejeitados ou escapados antes de compor a saída?
- [ ] Headers são montados via API do framework — nunca por concatenação?
- [ ] Logs são estruturados/escapados para manter uma linha por evento?
- [ ] CSP configurada como defesa em profundidade contra XSS via splitting?
- [ ] SIEM/parsers resistem a linhas fora de formato?

## O que anotar depois

- [ ] CRLF = `\r\n` — por que em formatos line-based a quebra de linha **é** a estrutura
- [ ] CWE-93 (mãe) × CWE-113 (HTTP headers) × CWE-117 (logs) — três entradas da mesma fraqueza
- [ ] HTTP Response Splitting: `%0D%0A` dividindo resposta → cookie forjado, XSS, cache poisoning
- [ ] Log injection: linhas falsas, flood, quebra de SIEM — e por que é ferramenta de anti-forense
- [ ] Defesa dupla: sanitizar na entrada + escapar na saída + API segura de headers
- [ ] Contexto real: rara no dia a dia, frequente em pentests — vetor de ataque composto

## Referências oficiais

- [MITRE CWE-93 — Improper Neutralization of CRLF Sequences ('CRLF Injection')](https://cwe.mitre.org/data/definitions/93.html) — a fraqueza-mãe
- [MITRE CWE-113 — Improper Neutralization of CRLF Sequences in HTTP Headers](https://cwe.mitre.org/data/definitions/113.html) — HTTP Response Splitting
- [MITRE CWE-117 — Improper Output Neutralization for Logs](https://cwe.mitre.org/data/definitions/117.html) — log injection/forging
- [OWASP Cheat Sheet — Logging](https://cheatsheetseries.owasp.org/cheatsheets/Logging_Cheat_Sheet.html) — logs seguros e neutralização de saída
- [OWASP WSTG — Testing for HTTP Splitting/Smuggling](https://owasp.org/www-project-web-security-testing-guide/latest/4-Web_Application_Security_Testing/02-Configuration_and_Deployment_Management_Testing/15-Testing_for_HTTP_Splitting_Smuggling) — guia de teste oficial
- [OWASP Cheat Sheet — Content Security Policy](https://cheatsheetseries.owasp.org/cheatsheets/Content_Security_Policy_Cheat_Sheet.html) — CSP como defesa em profundidade
