---
sidebar_position: 1
title: "Resumo — Bloco 01"
sidebar_label: "📝  Resumo (01)"
description: "Revisão do bloco 01 — Vulnerabilidades: relação N:N entre CWE e CVE, IDOR/BOLA, validação de entrada e SQLi, business logic, broken access control via cookie, upload em cadeia com XSS, CRLF e OWASP Mobile Top 10"
---

# Resumo — Bloco 01 · Vulnerabilidades

:::note Origem do conteúdo
Resumo e revisão do bloco **01 — Vulnerabilidades** do Trained — os principais temas e pontos de atenção de cada página, com links para aprofundar.
:::

## O mapa do bloco

```text
CWE × CVE        →  o vocabulário: fraqueza-padrão × vulnerabilidade real (N:N)
IDOR             →  autorização no objeto — "de quem é isso?" antes de responder
Input Validation →  a causa raiz (CWE-20) que vira injeção (CWE-89)
Business Logic   →  quando nada quebra — o design da regra é o problema
Access Control   →  o cliente carrega a permissão — cookie é input hostil
Upload + XSS     →  a cadeia: porta de entrada × execução
CRLF             →  metacaractere de estrutura em headers e logs
Mobile Top 10    →  as mesmas fraquezas em "território hostil"
```

O bloco inteiro gira em torno de uma ideia: **toda entrada externa é controlada pelo requisitante** — id na URL, campo de busca, cookie, arquivo enviado, valor que vai para um header ou log. O que muda de página para página é *onde* esse input trai a confiança do sistema.

## CWE × CVE — o vocabulário

| | CWE | CVE |
|---|---|---|
| **O que é** | Taxonomia de **fraquezas** (padrões de erro) | Registro de **vulnerabilidade real** em produto específico |
| **Analogia** | Enciclopédia de sintomas | Prontuário do paciente |
| **Exemplo** | `CWE-89` (SQLi), `CWE-20` (input) | `CVE-2021-44228` (Log4Shell no Log4j2) |
| **Quem reporta** | SAST, DAST, IAST | SCA, container scan |

:::important Relação N:N
Um CWE aparece em N produtos diferentes; um CVE pode combinar N fraquezas (Log4Shell → CWE-20, 502, 917, 400). Na triagem: achado de **CWE** → corrigir o padrão no código e prevenir reincidência; achado de **CVE** → verificar aplicabilidade real, patch/upgrade ou mitigação temporária.
:::

📖 Ver: [CWE vs CVE](/docs/trained/vulnerabilidades/cwe-vs-cve)

## IDOR — autorização no objeto

| Checagem | Pergunta | App vulnerável |
|---|---|---|
| Autenticação | Quem é você? | ✅ |
| Autorização | Você pode *nesse* objeto? | ❌ |

- **IDOR = BOLA** (API1:2023); no web é A01 — Broken Access Control; a fraqueza é **CWE-639** (chave controlada pelo usuário)
- Dois níveis de falha: **objeto** (ler conta alheia) e **função** (disparar auditoria sem papel — BFLA/API5)
- **UUID não corrige** — dificulta enumeração, não substitui checagem; identificador opaco é defesa em profundidade
- Defesa: ownership + papel por ação, checagem em todas as camadas, **deny by default**

📖 Ver: [IDOR](/docs/trained/vulnerabilidades/insecure-direct-object-references)

## Input Validation + SQLi — a causa raiz da família Injection

- **CWE-20 (causa) → CWE-89 (consequência)**: corrigir o sintoma sem a causa deixa a porta aberta para outra query, comando ou parser
- **Os 3 sinais do laboratório**: metacaractere quebra a query → comentário anula o resto → `UNION` ajustando colunas controla a resposta (e expõe `salary`)
- **CWE-209**: cada erro detalhado (stack trace, "nº de colunas", "coluna inexistente") é uma aula gratuita sobre o banco
- Defesa em camadas: **prepared statements** (dado ≠ instrução) + **allowlist** de formato/tamanho/tipo/faixa + **privilégio mínimo** no banco + **erros genéricos** em produção
- O risco é idêntico em API — muda o formato da resposta, não a vulnerabilidade

📖 Ver: [Input Validation e SQLi](/docs/trained/vulnerabilidades/improper-input-validation-and-sql-injection)

## Business Logic — quando nada quebra

:::important Falha de negócio ≠ falha técnica
Cada requisição é válida, cada chamada funciona — e ainda assim é fraude. É a vulnerabilidade do *abuse case*: a funcionalidade legítima usada de forma maliciosa. Por isso scanners SAST/DAST não detectam — depende do contexto da regra.
:::

- Catálogos: **CWE-840**, **A04 Insecure Design**, **API6** (sensitive business flows)
- Laboratório: loop criando 50 contas com o mesmo código de indicação → 1.250 pontos
- **A correção estrutural é a ordem**: verificar identidade **antes** de conceder valor — rate limiting sozinho só deixa a fraude mais lenta
- Prevenção primária: **threat modeling** com abuse cases ("como abusariam disso?") + monitorar métricas de negócio

📖 Ver: [Business Logic Errors](/docs/trained/vulnerabilidades/business-logic-errors)

## Improper Access Control — permissão carregada pelo cliente

- Laboratório: cookie `view` em **Base64** (`Basic` → `Admin`) aceito sem verificação → escalação de privilégio
- Três fraquezas no mesmo cookie: **CWE-315** (sensível em claro), **CWE-345** (sem verificação de autenticidade), **CWE-1004** (sem `HttpOnly`, roubável por XSS) — tudo sob **CWE-284** / A01
- **Base64 é codificação reversível** — obscuridade não é controle; permissão precisa de integridade (assinatura) e/ou confidencialidade
- Correção: Data Protection (`Protect`/`Unprotect`), flags `HttpOnly` + `Secure` + `SameSite`, e papel derivado de **sessão/claims no servidor**

📖 Ver: [Improper Access Control](/docs/trained/vulnerabilidades/improper-access-control)

## Upload + XSS — a cadeia

- **CWE-434** (upload sem validação) → **CWE-79** (stored XSS: `.html` servido pela própria app) + **CWE-400** (sem limite de tamanho → DoS por recursos)
- Extensão é o que o arquivo *diz ser*; **magic bytes** são o que ele *é* — e sandbox/inspeção para alto risco
- Limites: `RequestSizeLimit` por endpoint + `MaxRequestBodySize` global no Kestrel
- Quebrando a cadeia: **domínio/storage segregado**, `X-Content-Type-Options: nosniff`, `Content-Disposition: attachment`

📖 Ver: [Upload e XSS](/docs/trained/vulnerabilidades/unrestricted-file-upload-and-xss)

## CRLF — metacaractere de estrutura

- Em formatos line-based, **a quebra de linha é a estrutura**: injetar `%0D%0A` = escrever linhas próprias
- Dois vetores: **CWE-113** (HTTP Response Splitting → cookie forjado, XSS, redirect, cache poisoning) e **CWE-117** (log injection → eventos falsos, flood, quebra de SIEM — ferramenta de anti-forense), ambos sob **CWE-93**
- Defesa dupla: sanitizar `\r\n` na **entrada** + escapar na **saída** + headers via **API do framework** (nunca concatenação) + CSP como profundidade
- Rara no dia a dia, frequente em pentests — vetor de **ataque composto**

📖 Ver: [CRLF Injection](/docs/trained/vulnerabilidades/crlf-injection)

## Mobile Top 10 (2024) — as mesmas fraquezas em território hostil

| # | Item | Resumo em uma linha |
|---|---|---|
| M1 | Improper Credential Usage | Credencial hardcoded vaza na descompilação |
| M2 | Inadequate Supply Chain | SDKs de terceiros sem validação (SCA) |
| M3 | Insecure AuthN/AuthZ | Tokens previsíveis, auth fraca |
| M4 | Insufficient Input/Output Validation | O CWE-20 do mobile |
| M5 | Insecure Communication | Sem TLS/validação → MITM |
| M6 | Inadequate Privacy Controls | Dados pessoais mal protegidos |
| M7 | Insufficient Binary Protections | Binário reversível — ofuscação é barreira, não garantia |
| M8 | Security Misconfiguration | Configs inseguras/default |
| M9 | Insecure Data Storage | Sensível local sem criptografia |
| M10 | Insufficient Cryptography | Cripto errada ou inexistente |

:::warning A diferença estrutural
Diferente da API no seu servidor, o app roda **no dispositivo do usuário — e do atacante**. Tudo no binário é potencialmente legível: por isso M1 e M7 são categorias próprias.
:::

📖 Ver: [Weaknesses in Mobile Applications](/docs/trained/vulnerabilidades/weaknesses-in-mobile-applications)

## As linhas que conectam tudo

```text
CWE-20 validação → CWE-89 SQLi → CWE-434 upload → CWE-93 CRLF   (mesma raiz)
Input hostil: parâmetro = cookie = arquivo = header = log       (tudo é input)
Autorização: objeto (BOLA) = função (BFLA) = papel (cookie)     (A01)
Valor concedido → assuma automação                              (API6)
Base64/ofuscação ≠ criptografia — obscuridade não é controle    (cookie + M7)
Servidor confere, sempre: dono, papel, integridade              (deny by default)
```

## O que anotar depois

- [ ] CWE × CVE: enciclopédia × prontuário — e a relação N:N com o exemplo do Log4Shell
- [ ] As duas perguntas do IDOR (autenticação × autorização) e por que UUID não basta
- [ ] Os 3 sinais do SQLi e por que CWE-20 é causa e CWE-89 consequência
- [ ] Business logic: "nada quebra" — verificar antes de conceder, threat modeling com abuse cases
- [ ] O cookie em Base64: CWE-315/345/1004, Base64 ≠ criptografia, flags de cookie
- [ ] A cadeia CWE-434 → CWE-79 → CWE-400 e as camadas de defesa de upload
- [ ] CRLF: CWE-93 → CWE-113 (headers) × CWE-117 (logs)
- [ ] Os 10 itens do Mobile Top 10 e o conceito de "território hostil"
- [ ] Fazer o [quiz de 40 questões](/docs/trained/revisao-e-simulado-01/quiz-40-questoes) mirando 32+ acertos

## Referências oficiais

- [MITRE CWE](https://cwe.mitre.org/) · [CVE Program](https://www.cve.org/) · [NVD](https://nvd.nist.gov/)
- [OWASP Top 10 (2021)](https://owasp.org/Top10/) · [OWASP API Security Top 10 (2023)](https://owasp.org/API-Security/) · [OWASP Mobile Top 10](https://owasp.org/www-project-mobile-top-10/)
- [OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org/) — Input Validation, SQL Injection, File Upload, Session Management, Logging e Authorization
- [OWASP MASVS](https://mas.owasp.org/MASVS/) · [OWASP MASTG](https://mas.owasp.org/MASTG/)
- [Threat Modeling Manifesto](https://www.threatmodelingmanifesto.org/) · [PortSwigger — Business logic vulnerabilities](https://portswigger.net/web-security/logic-flaws)
