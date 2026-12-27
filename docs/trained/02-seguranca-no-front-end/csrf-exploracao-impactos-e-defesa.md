---
sidebar_position: 2
title: "CSRF — Exploração, Impactos e Defesa"
sidebar_label: "🪤  CSRF — Exploração, Impactos e Defesa"
description: Aprofundamento em CSRF (CWE-352) — anatomia da exploração no laboratório, impactos (fraude silenciosa, integridade, rastreabilidade) e a defesa comprovada com tokens e rotação de segredos.
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# CSRF — Exploração, Impactos e Defesa

:::info Continuação
Esta página aprofunda **[CSRF — Entendendo a Vulnerabilidade](/docs/trained/seguranca-no-front-end/csrf-entendendo-a-vulnerabilidade)** (o que é, por que o navegador anexa o cookie, correção com `flask_wtf.CSRFProtect`). Aqui o foco muda: **como a exploração acontece na prática**, **o que ela impacta** e **como comprovar que a defesa funcionou**.
:::

## Exploração: anatomia do ataque no laboratório

No cenário controlado, a aplicação Flask tinha um formulário de transferência com um `input hidden` contendo o "CSRF token" — **visível no HTML da página**. Dois ingredientes já bastavam:

1. **Usuário autenticado** (na demo, o usuário fictício "Cássio" logado com sessão ativa).
2. **Token estático copiável** — qualquer um que inspecionasse a página tinha o valor.

O atacante então montou `ataque.html`: uma página própria com os **mesmos campos do formulário legítimo** — `hidden` com valor e e-mail de destino já preenchidos, mais o token copiado — e uma isca ("Download de Bitcoin"). Quando a vítima autenticada abriu a página e clicou, o formulário foi submetido para a aplicação real, o navegador anexou o cookie de sessão e a **transação foi executada sem o conhecimento dela**.

```text
vítima logada              ataque.html                servidor da aplicação
┌──────────────┐   abre   ┌───────────────────┐       ┌────────────────────────┐
│ sessão ativa │ ───────► │ form hidden:      │ POST  │ recebe: cookie válido  │
│ cookie no    │          │  valor, destino,  │ ────► │ + body "válido"        │
│ navegador    │          │  token copiado    │       │ + token que batia      │
└──────────────┘          │ isca: "Download   │       │ → executa transferência│
                          │  de Bitcoin"      │       └────────────────────────┘
                          └───────────────────┘
```

:::warning Pontos de alerta
- **Usuário autenticado + aplicação vulnerável = risco elevado** — a sessão ativa é exatamente o que o ataque precisa.
- **Um clique basta** — e nem sempre: o formulário pode ser submetido **automaticamente via JavaScript no `onload` da página**, sem nenhuma interação do usuário.
- O ataque é **silencioso** — nada aparece de errado para a vítima até a fraude ser descoberta.
:::

## Impactos

| Impacto | Consequência |
|---|---|
| **Fraude financeira silenciosa** | Transações executadas sem ciência da vítima — o cenário mais grave em apps bancárias |
| **Integridade de dados** | Alterações não autorizadas em nome do usuário (troca de e-mail, senha, configurações) |
| **Rastreabilidade comprometida** | Sem logs e monitoramento, a fraude é invisível — a requisição parece legítima até no histórico |
| **Confiança do usuário** | Uma única fraude silenciosa destrói a credibilidade da aplicação |

O terceiro ponto merece atenção: como o request forjado carrega o cookie real da vítima, **os registros do servidor mostram uma operação "normal"** — sem logging estruturado de origem e contexto, a investigação forense não encontra o rastro do `ataque.html`.

## Defesa: o que comprova que funcionou

A página irmã já mostrou a implementação (`CSRFProtect` gerando e validando token por sessão). O que esta adiciona são as **evidências de que a defesa está ativa**:

<Tabs>
<TabItem value="attack" label="Tentativa do ataque" default>

```text
ataque.html → POST /transferir
Cookie: session=<sessão da vítima>
Body: valor=X&destino=Y&csrf_token=<token copiado do HTML>

Resposta: 400 Bad Request — "token inválido"
```

O token copiado do HTML **não corresponde** ao token da sessão da vítima — o framework rejeita antes de chegar na rota.

</TabItem>
<TabItem value="legit" label="Request legítimo">

```text
app real → POST /transferir
Cookie: session=<sessão do usuário>
Body: valor=X&destino=Y&csrf_token={{ token gerado pela sessão }}

Resposta: 200 — transferência processada
```

O atacante não consegue **capturar nem reutilizar** tokens: cada sessão tem o seu, gerado de forma randômica e validada no servidor.

</TabItem>
</Tabs>

:::tip Boas práticas de segredos e tokens
- Tokens **únicos e imprevisíveis** por sessão (ou por requisição), validados no back-end.
- Segredos em **cofre de segredos** — nunca hardcoded, nem em repositório privado.
- **Rotacionar e randomizar** `SECRET_KEY` e afins periodicamente — um segredo antigo vazado continua vazado.
- Frameworks modernos já trazem a proteção, mas **podem precisar ser habilitadas** — confira, não presuma.
:::

:::note Segurança não é confiança, é controle
Mesmo ambientes privados e times internos precisam de práticas de proteção e controle de segredos — Zero Trust aplicado ao próprio código.
:::

## O que anotar depois

- [ ] Anatomia: `input hidden` com token visível + `ataque.html` com campos hidden + isca = transação executada.
- [ ] Lembrar da variação auto-executável: JavaScript no `onload` dispara o form sem clique.
- [ ] Impactos além da fraude: integridade, **rastreabilidade** (request forjado parece legítimo no log), confiança.
- [ ] Evidência de defesa: request externo → **"token inválido"**; token não pode ser capturado/reusado.
- [ ] Boas práticas: tokens imprevisíveis, segredos em cofre, **rotação periódica**, proteção habilitada (não presumida).

## Referências oficiais

- [MITRE CWE-352 — Cross-Site Request Forgery](https://cwe.mitre.org/data/definitions/352.html) — entrada do catálogo para a falta de verificação de origem.
- [OWASP Cheat Sheet — CSRF Prevention](https://cheatsheetseries.owasp.org/cheatsheets/Cross-Site_Request_Forgery_Prevention_Cheat_Sheet.html) — synchronizer token e defense in depth.
- [OWASP Cheat Sheet — Logging](https://cheatsheetseries.owasp.org/cheatsheets/Logging_Cheat_Sheet.html) — a base de rastreabilidade para detectar fraudes silenciosas.
- [Flask-WTF — CSRF Protection](https://flask-wtf.readthedocs.io/en/stable/csrf.html) — geração e validação automática de tokens.
- [PortSwigger — CSRF](https://portswigger.net/web-security/csrf) — labs e explicação dos cenários de bypass.
