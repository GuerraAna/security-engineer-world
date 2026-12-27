---
sidebar_position: 6
title: "Cookies e Local Storage"
sidebar_label: "🗄️  Cookies e Local Storage"
description: Storage no navegador (CWE-922) — cookies, localStorage e sessionStorage como superfície de ataque, o caso do preço adulterado no localStorage e a regra "nunca confie no cliente".
---

# Cookies e Local Storage

:::info Base do Foundation e do Trained
Este tema conecta diretamente com o que já foi documentado:

- **[Improper Access Control](/docs/trained/vulnerabilidades/improper-access-control)** — as flags `HttpOnly`, `Secure` e `SameSite` estão explicadas lá; aqui só referenciamos. E o cenário do cookie `view` em Base64 é o primo direto do caso desta página: **dado de permissão manipulável no cliente**.
- **[Session Fixation](/docs/trained/seguranca-no-front-end/session-fixation)** — o `session ID` que aquela página protege mora exatamente nestes storages.
- **[Improper Input Validation](/docs/trained/vulnerabilidades/improper-input-validation-and-sql-injection)** — "nunca confie no cliente" é a mesma família: input é input, venha de form ou de storage.
:::

## O problema: o navegador é território do usuário

Cookies, `localStorage` e `sessionStorage` guardam dados no navegador — e na prática costumam guardar **tokens de acesso, permissões, IDs e e-mails**. Isso amplia a superfície de ataque porque:

- Tudo é **legível no DevTools** (F12) — nada no front-end é secreto.
- Tudo é **manipulável** — o usuário altera o valor antes de ele voltar ao servidor.
- `localStorage`/`sessionStorage` ficam expostos a **qualquer script da página** — um XSS vira exfiltração de storage.

```text
o que o dev imagina:          o que existe de verdade:
localStorage ───────────►     JSON legível/editável
 { "preco": 150000 }          no DevTools de qualquer um
```

## Cookies: as boas práticas (resumo, não repetição)

As flags detalhadas estão em [Improper Access Control](/docs/trained/vulnerabilidades/improper-access-control) — aqui o recorte de storage:

- `HttpOnly` — o cookie não pode ser lido via JavaScript (protege contra XSS).
- `Secure` — só trafega em HTTPS (ver [Dados em Trânsito](/docs/trained/seguranca-no-front-end/protecao-de-dados-em-transito)).
- Frameworks que **criptografam e gerenciam cookies automaticamente** (ASP.NET Data Protection, por exemplo).
- **Evitar dados sensíveis no cookie** — preferir um **token referencial**: o cookie carrega um identificador randômico, e o servidor resolve as permissões/dados por trás dele.

## localStorage e sessionStorage: os riscos

| Risco | Consequência |
|---|---|
| **Sem criptografia por padrão** | O que está lá está em texto claro para qualquer um com acesso ao navegador |
| **Legível por qualquer script** | Um XSS na página lê e exfiltra o storage inteiro |
| **Manipulável antes do envio** | O usuário edita o valor e o back-end recebe o dado adulterado |
| **Persistente (localStorage)** | Sobrevive a fechar o navegador — dispositivo compartilhado mantém o dado |

:::warning A diferença sutil entre os dois
`localStorage` **persiste** (até ser limpo); `sessionStorage` morre ao fechar a aba. Para dado sensível, nenhum dos dois é lugar — mas o `sessionStorage` pelo menos reduz a janela de exposição.
:::

## O caso didático: o e-commerce que confiou no JSON

Cenário de estudo: um e-commerce de personalização de produtos (um carro — cor, motor, acessórios, **preço**). Os dados da personalização eram montados no front, guardados como **JSON no `localStorage`** e enviados ao back-end na compra — que **confiava nos valores sem validar**.

Um usuário abriu o DevTools, editou o preço no `localStorage` e comprou carros com valores adulterados. A fraude correu **por anos** até ser descoberta.

:::danger A lição real
**O problema não era o `localStorage` — era o back-end confiar nele.** Storage no cliente é inevitável em muitos fluxos; o erro é tratar o que volta dele como verdade. Preço, permissão e regra de negócio **vivem no servidor** — o front envia identificadores, o servidor resolve os valores.
:::

## Antes de enviar qualquer dado ao front-end

Duas perguntas de bolso:

1. **Essa informação realmente precisa estar no front-end?** Se não precisa, não vai — menos superfície.
2. **Posso trocar por um token referencial?** Em vez do dado, envie um identificador randômico vinculado à configuração no back-end — e **gere um novo a cada alteração**, mantendo rastreabilidade e integridade.

```text
inseguro:  front envia  { produto: "carro", preco: 999 }
seguro:    front envia  { config_token: "tok_a8f3..." }
           servidor resolve: tok_a8f3 → { carro, preco: 150000 }
           preço NUNCA trafega do cliente
```

## O que anotar depois

- [ ] Storage no navegador = território hostil: legível no DevTools, manipulável, exposto a XSS — CWE-922.
- [ ] Cookies: `HttpOnly`/`Secure` (rever Access Control) + **token referencial** em vez de dados completos.
- [ ] `localStorage` não é criptografado por padrão e qualquer script da página lê — nunca guardar segredo ali.
- [ ] O caso do e-commerce: o erro foi **confiar no cliente**, não o storage em si.
- [ ] As duas perguntas: precisa ir pro front? dá pra ser token referencial?
- [ ] Regra final: **tudo que vai para o front pode ser lido e alterado** — validar no back-end sempre.

## Referências oficiais

- [MITRE CWE-922 — Insecure Storage of Sensitive Information](https://cwe.mitre.org/data/definitions/922.html) — dado sensível armazenado sem proteção adequada.
- [OWASP Cheat Sheet — HTML5 Security](https://cheatsheetseries.owasp.org/cheatsheets/HTML5_Security_Cheat_Sheet.html) — riscos e boas práticas de local/session storage.
- [OWASP Cheat Sheet — Input Validation](https://cheatsheetseries.owasp.org/cheatsheets/Input_Validation_Cheat_Sheet.html) — validação server-side de qualquer dado vindo do cliente.
- [MDN — Web Storage API](https://developer.mozilla.org/docs/Web/API/Web_Storage_API) — comportamento de `localStorage` e `sessionStorage`.
