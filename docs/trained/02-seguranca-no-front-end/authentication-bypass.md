---
sidebar_position: 3
title: "Authentication Bypass"
sidebar_label: "🚪  Authentication Bypass"
description: Authentication bypass (CWE-306/862) — a rota /secrets que respondia sem sessão enquanto /profile validava corretamente, e a defesa via middleware centralizado e deny by default.
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Authentication Bypass

:::info Base do Foundation e do Trained
Este tema conecta diretamente com o que já foi documentado:

- **[Improper Access Control](/docs/trained/vulnerabilidades/improper-access-control)** — mesma família OWASP **A01**: lá a falha era permissão manipulável em cookie; aqui é a **ausência total** da verificação de sessão na rota.
- **[Autenticação e Autorização](/docs/foundation/autenticacao-e-controle-de-acesso/autenticacao-e-autorizacao)** — estar autenticado ≠ estar autorizado: os dois checks importam.
- **[Fundamentos e Práticas Essenciais](/docs/foundation/fundamentos-de-seguranca/fundamentos-e-praticas-essenciais)** — o impacto se mede no tripé confidencialidade, integridade e disponibilidade.
:::

## O que é authentication bypass?

**Authentication bypass** é quando um recurso que deveria exigir login responde **sem verificar se existe uma sessão válida**. Não é burlar a senha — é simplesmente **não passar pela porta**: a rota nunca pergunta "quem é você?".

Nos catálogos:

- **[CWE-306](https://cwe.mitre.org/data/definitions/306.html)** — *Missing Authentication for Critical Function*: a função crítica executa sem autenticação.
- **[CWE-862](https://cwe.mitre.org/data/definitions/862.html)** — *Missing Authorization*: a requisição não passa por nenhuma verificação de permissão.
- **OWASP A01** (Broken Access Control) e **A07** (Identification and Authentication Failures).

## O cenário: duas rotas, dois mundos

Aplicação Node.js com cadastro e login (a demo incluía tentar registrar senha `"1234"` — alerta didático: **política de senha é validação de entrada também**). No código, duas rotas vizinhas com comportamentos opostos:

<Tabs>
<TabItem value="profile" label="/profile (correta)" default>

```javascript
app.get("/profile", async (req, res) => {
  const userId = req.session.user_id;          // 1. quem é você?
  if (!userId) return res.sendStatus(403);     //    sem sessão → 403

  const user = await db.findUser(userId);      // 2. existe?
  if (!user) return res.sendStatus(403);

  res.render("profile", { user });             // 3. ok, serve
});
```

</TabItem>
<TabItem value="secrets" label="/secrets (vulnerável)">

```javascript
app.get("/secrets", (req, res) => {
  // nenhuma verificação de sessão!
  res.render("secrets");                       // conteúdo sensível
});                                            // servido a qualquer um
```

Resultado: `GET /secrets` **logado ou não** retornava informação confidencial do laboratório — qualquer visitante anônimo lia o conteúdo.

</TabItem>
</Tabs>

:::warning Impacto no tripé de segurança
- **Confidencialidade — comprometida**: dado sensível exposto sem controle de acesso. É o impacto direto e já realizado.
- **Integridade — em risco**: se a rota desprotegida permitisse *alterar* ou *excluir* dados, o estrago seria maior.
- **Disponibilidade** — não afetada aqui, mas completa o tripé.
:::

## Por que acontece (e não é malícia)

Falhas de autenticação raramente nascem de intenção — nascem de:

- **Descuido**: a rota `/secrets` foi criada *depois* do padrão de validação existir, e ninguém aplicou.
- **Replicação manual**: cada rota carrega sua própria cópia do check — uma rota nova = uma chance de esquecer.
- **Arquitetura sem padrão**: sem um ponto único de verificação, a consistência depende da memória de quem escreve.

## A correção: do "copiar o check" ao middleware

A correção mínima é replicar a validação de `/profile` em `/secrets` — resolve o incidente. A correção **estrutural** é centralizar a guarda num **middleware** e pendurá-lo nas rotas protegidas:

<Tabs>
<TabItem value="fix1" label="Check replicado" default>

```javascript
app.get("/secrets", async (req, res) => {
  const userId = req.session.user_id;
  if (!userId) return res.sendStatus(403);     // mesma guarda do /profile
  const user = await db.findUser(userId);
  if (!user) return res.sendStatus(403);
  res.render("secrets");
});
```

Funciona — mas o próximo dev que criar `/admin` pode esquecer de novo.

</TabItem>
<TabItem value="fix2" label="Middleware centralizado">

```javascript
function requireAuth(req, res, next) {
  if (!req.session.user_id) return res.sendStatus(403);
  next();                                       // autenticado → segue
}

app.get("/profile", requireAuth, handler);
app.get("/secrets", requireAuth, handler);
app.get("/admin",   requireAuth, handler);      // protegido por padrão
```

Um único ponto de verificação: **evita inconsistência**, reduz falha humana e deixa explícito quais rotas são protegidas — a proteção vira parte da assinatura da rota.

</TabItem>
</Tabs>

:::tip Segurança por padrão (deny by default)
- Toda rota com dado sensível **exige autenticação por padrão** — o público é a exceção declarada, não o contrário.
- Autenticado **não é** autorizado: depois de "quem é você?", ainda cabe "você pode acessar *isto*?" (checagem de permissão por recurso).
- Política de senha no cadastro (`"1234"` não pode) — validação de entrada começa na porta.
:::

## O que anotar depois

- [ ] Authentication bypass = recurso protegido servindo **sem verificação de sessão** — CWE-306/862, OWASP A01+A07.
- [ ] O contraste didático: `/profile` validava (`user_id` → 403), `/secrets` não — mesma app, padrões diferentes.
- [ ] Correção mínima: replicar a guarda. Correção estrutural: **middleware `requireAuth`** nas rotas protegidas.
- [ ] Regra mental: deny by default + autenticado ≠ autorizado.
- [ ] Impacto: confidencialidade já comprometida; integridade é a fronteira seguinte.

## Referências oficiais

- [MITRE CWE-306 — Missing Authentication for Critical Function](https://cwe.mitre.org/data/definitions/306.html) — função crítica executando sem autenticação.
- [MITRE CWE-862 — Missing Authorization](https://cwe.mitre.org/data/definitions/862.html) — nenhuma verificação de permissão na requisição.
- [OWASP Top 10 — A01 Broken Access Control](https://owasp.org/Top10/A01_2021-Broken_Access_Control/) — a família-mãe desta falha.
- [OWASP Top 10 — A07 Identification and Authentication Failures](https://owasp.org/Top10/A07_2021-Identification_and_Authentication_Failures/) — falhas de autenticação e gestão de sessão.
- [Express — Writing middleware](https://expressjs.com/en/guide/writing-middleware.html) — o padrão `requireAuth` usado na correção.
