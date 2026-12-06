---
sidebar_position: 8
title: "Missão 08 — Forged Review: assinando como outro"
sidebar_label: "🎯  Missão 08 · Forged Review"
description: "Oitavo exercício do lab — trocar o campo author no PUT /rest/products/reviews para publicar um review assinado por admin@juice-sh.op (BOPLA/API3, autor deve vir do token, não do body)"
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Missão 08 — Forged Review: assinando como outro

:::note Origem do conteúdo
Exercício prático — o request de review leva um campo `author` escrito pelo cliente. Trocando o e-mail pelo de outro usuário, o review sai **assinado por ele**. O JWT no header diz quem você é; o servidor ignora e confia no body.
:::

## Objetivo

Publicar um review de produto **em nome de outro usuário** — editando o campo `author` do request.

**Conceitos envolvidos:** OWASP API Security **API3 — Broken Object Property Level Authorization**, confusão entre identidade autenticada (JWT) e identidade declarada (body), integridade de autoria.

## A ideia em uma frase

É como colocar uma carta no correio **assinando o nome de outra pessoa** — o correio entrega do mesmo jeito. O servidor podia saber quem você é pelo token, mas grava o `author` que você escreveu.

## Passo a passo

1. Na página de um produto, envie um review qualquer pelo formulário
2. Burp → HTTP history → `PUT /rest/products/reviews` → **Send to Repeater**
3. O body traz seu e-mail como autor:

```json title="Body original — author é você"
{"id": "Gn8ooWrBMq6x9rvy4", "message": "seu texto", "author": "anateste@teste.com.br"}
```

4. Troque o autor pelo admin:

```json title="Body forjado — author vira o admin"
{"id": "Gn8ooWrBMq6x9rvy4", "message": "seu texto", "author": "admin@juice-sh.op"}
```

5. **Send** → `201 Created` → recarregue o produto → review aparece assinado por **admin@juice-sh.op** → desafio **Forged Review** resolvido ✓

## Por que funciona

```ts title="Padrão vulnerável — autor declarado pelo cliente"
reviews.update({ id: req.body.id, author: req.body.author, ... })
//                    ↑ quem escreveu vem do REQUEST, não do token
```

```ts title="✅ Correto — autor derivado da sessão"
const author = req.user.email;   // vem do JWT validado — cliente não controla
reviews.update({ id: req.body.id, author, ... });
```

## A família completa

| Missão | Campo abusado | O que o servidor deveria fazer |
|---|---|---|
| M02 (IDOR) | `id` na URL | conferir dono do recurso |
| M06 (Register Admin) | `role` no body | allowlist de campos |
| M07 (Payback Time) | `quantity` no body | validar valor (`> 0`) |
| **M08 (Forged Review)** | `author` no body | derivar do JWT, nunca do request |

Variação do mesmo desafio: **Forged Feedback** — `POST /api/Feedbacks` (formulário `/#/contact`, com CAPTCHA) aceita `"UserId": 1` no body com efeito idêntico.

## O que anotar depois

- [ ] Identidade autenticada (token) × identidade declarada (body) — servidor nunca deve usar a segunda
- [ ] Todo campo "quem fez" no request é candidato a falsificação: `author`, `UserId`, `owner`, `createdBy`
- [ ] Impacto real: reviews/posts falsos em nome de admin, manipulação de reputação, phishing "oficial"

## Referências oficiais

- [OWASP API Security — API3 Broken Object Property Level Authorization](https://owasp.org/API-Security/editions/2023/en/0xa3-broken-object-property-level-authorization/)
- [OWASP Top 10 — A01 Broken Access Control](https://owasp.org/Top10/A01_2021-Broken_Access_Control/)
- [Pwning the Juice Shop — soluções](https://pwning.owasp-juice.shop/companion-guide/latest/appendix/solutions.html)
