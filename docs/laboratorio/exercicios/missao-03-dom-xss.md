---
sidebar_position: 3
title: "Missão 03 — DOM XSS: JavaScript na busca"
sidebar_label: "🎯  Missão 03 · DOM XSS"
description: Terceiro exercício do lab — injetar HTML/JavaScript no campo de busca do Juice Shop e executar código no browser (DOM XSS, CWE-79, OWASP A03) — o primeiro ataque client-side da trilha prática
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Missão 03 — DOM XSS: JavaScript na busca

:::note Origem do conteúdo
Exercício prático — o primeiro ataque **client-side** do lab: em vez de atacar o banco (SQLi) ou a lógica do servidor (IDOR), agora o alvo é o **browser de quem usa a página**.
:::

## Objetivo

Fazer o campo de busca do Juice Shop **executar JavaScript que você escreveu** — provando que a aplicação insere a entrada do usuário na página sem sanitizar. O clássico "popup de alerta" é só a prova de conceito: quem executa `alert()` executa qualquer coisa.

**Conceitos envolvidos:** DOM XSS ([CWE-79](https://cwe.mitre.org/data/definitions/79.html)), OWASP Top 10 **A03 — Injection**, sanitização de saída, execução de JavaScript via URL `javascript:`.

## O que é XSS (em 30 segundos)

**Cross-Site Scripting** = conseguir que a aplicação trate um texto seu como **código**. Você digita uma "busca", o site a imprime na página — e se imprime como HTML em vez de texto puro, seu `<script>`/`<iframe>` vira parte do site.

| Tipo | Onde o payload "vive" |
|---|---|
| **Refletido** | Na URL/request — o servidor devolve e a página executa |
| **Persistente (Stored)** | No banco — executa para **toda vítima** que abre a página |
| **DOM** | Só no browser — a manipulação do DOM no frontend faz a injeção (nosso caso) |

:::info Por que o alert importa
`alert('xss')` é a "hello world" do ataque: se a caixinha abre, você provou que **controla o JavaScript da página** — o próximo passo seria `document.cookie`, keylogger, redirecionamento de sessão...
:::

## Passo a passo

Não precisa de Burp para o ataque em si — mas ligue o proxy para **ver o payload viajando**.

1. **Proxy → Intercept → Open browser** → `http://localhost:3000` (Intercept off)
2. Clique na **lupa 🔍** no topo do Juice Shop
3. No campo de busca, cole exatamente:

```html title="Payload — iframe com URL javascript:"
<iframe src="javascript:alert(`xss`)">
```

4. `Enter` para buscar

## Resultado esperado

- Uma **caixa de alerta "xss"** abre na tela — seu código executou no browser ✅
- O score board marca **DOM XSS** como resolvido
- No Burp, o **HTTP history** mostra o request: `GET /rest/products/search?q=%3Ciframe%20src%3D...` — o payload viajou URL-encoded

## Por que funciona

1. Você digita o texto e o frontend chama `GET /rest/products/search?q=<seu texto>`
2. Ao renderizar o resultado, a página escreve a sua busca no DOM como "**Resultados para: `<q>`**"
3. O erro: ela usa algo equivalente a `innerHTML` em vez de `textContent` — seu texto vira **HTML interpretado**
4. O `<iframe src="javascript:...">` é carregado e a URL `javascript:` **executa o código** dentro do contexto da página

```html title="O que o browser recebe vs. o que deveria receber"
<!-- ❌ Recebido: seu texto vira marcação -->
Resultados para: <iframe src="javascript:alert(`xss`)">

<!-- ✅ Correto: texto escapado, inofensivo -->
Resultados para: &lt;iframe src=&quot;javascript:alert(`xss`)&quot;&gt;
```

## A perícia — por que o servidor não viu seu payload

Ao refazer a busca, a URL do browser fica `http://localhost:3000/#/search?q=%3Ciframe...`, mas no HTTP history do Burp aparecem apenas linhas `GET /rest/products/search?q=` **vazias**. Não é bug — é a essência do DOM XSS:

- Tudo depois de **`#` (fragment)** é 100% client-side: o browser **nunca envia** ao servidor. O router do Angular lê o `q` do fragment e injeta na página — o payload **nunca passou pelo servidor**
- As linhas `/rest/products/search?q=` vazias são o carregamento da lista de produtos (os `304` são o cache `ETag`/`If-None-Match` agindo), não a sua busca

| Camada | O que aconteceu | Quem viu o payload |
|---|---|---|
| Fragment `#/search?q=` | Payload viajou na URL | **Só o browser** |
| API `/rest/products/search` | Pediu dados ao servidor | Servidor (q vazio) |
| DOM da página | Angular escreveu `<iframe>` como HTML | Browser → **executou** |

:::important
**DOM XSS é invisível para logs de servidor e WAFs** — o ataque acontece inteiro no browser da vítima. Por isso ele exige o olho do Security Engineer no *frontend*, não só na API.
:::

<Tabs>
  <TabItem value="exploracao" label="🔬 Exploração — variações" default>

```html title="Outros payloads clássicos (teste no mesmo campo)"
<iframe src="javascript:alert(`xss`)">   ← o que funciona no Juice Shop
<img src=x onerror="alert('xss')">      ← tag quebrada dispara onerror
<svg onload="alert('xss')">             ← evento de carregamento
```

```js title="Do alert ao impacto real — ler a sessão da vítima"
<iframe src="javascript:alert(sessionStorage.getItem('token'))">
// mostra o JWT — lembra da Missão 01? XSS + sessionStorage = token roubado
```

  </TabItem>
  <TabItem value="defesa" label="🛡️ Defesa — como corrige">

- **Escapar a saída** por contexto (HTML, atributo, JS, URL) — causa raiz
- No Angular: deixar o **sanitizador padrão** trabalhar — `bypassSecurityTrustHtml()` desliga a proteção e é red flag em code review/SAST
- **CSP** (`Content-Security-Policy`) como segunda camada: `script-src 'self'` bloqueia `javascript:` inline mesmo se a injeção passar
- Cookie `HttpOnly` protege token em cookie — mas **não** o sessionStorage (o Juice Shop guarda o JWT ali, alcance total do XSS)

```ts title="✅ Escreva texto, não HTML"
elemento.textContent = valorDoUsuario;   // nunca innerHTML com input
```

  </TabItem>
</Tabs>

## Conexão com a trilha

- XSS é Injection — mesma família A03 do SQLi da Missão 01, mas **no cliente**. Ver [OWASP Top 10](https://owasp.org/Top10/A03_2021-Injection/)
- Por que SAST pega: `innerHTML = variavel` é padrão que Semgrep/ESLint sinalizam — ver [SAST](/docs/foundation/shift-left/llm-sast-static-applications-security-testing)
- Combina com Missão 01: XSS lê `sessionStorage.token` → mesmo impacto do token roubado, agora roubado **da vítima** remotamente

## O que anotar depois

- [ ] Refletido × Persistente × DOM — quem guarda o payload em cada tipo
- [ ] `innerHTML` × `textContent` — por que um executa e outro não
- [ ] O que é CSP e por que é "segunda camada", nunca a defesa principal
- [ ] Por que token em `sessionStorage` é legível pelo XSS (e cookie `HttpOnly` não)
- [ ] O desafio **Bonus Payload** do score board — mesma falha, payload mais elaborado

## Referências oficiais

- [CWE-79 — Improper Neutralization of Input During Web Page Generation](https://cwe.mitre.org/data/definitions/79.html)
- [OWASP — Cross Site Scripting (XSS)](https://owasp.org/www-community/attacks/xss/) e [XSS Prevention Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Cross_Site_Scripting_Prevention_Cheat_Sheet.html)
- [PortSwigger — DOM-based XSS](https://portswigger.net/web-security/cross-site-scripting/dom-based)
- [OWASP Top 10 — A03 Injection](https://owasp.org/Top10/A03_2021-Injection/)
- [Pwning the Juice Shop — soluções](https://pwning.owasp-juice.shop/companion-guide/latest/appendix/solutions.html)
