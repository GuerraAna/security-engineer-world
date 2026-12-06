---
sidebar_position: 2
title: "Missão 02 — IDOR: a cesta de outro usuário"
sidebar_label: "🎯  Missão 02 · IDOR no Basket"
description: Segundo exercício do lab — reusar o fluxo HTTP history → Repeater para trocar o id do recurso no path e ler a cesta de compras de outro usuário (IDOR, OWASP A01 Broken Access Control, CWE-639)
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Missão 02 — IDOR: a cesta de outro usuário

:::note Origem do conteúdo
Exercício prático — o mesmo fluxo da Missão 01 (HTTP history → Repeater), mas com um conceito novo: o servidor valida **quem você é**, porém esquece de validar **se o recurso pedido é seu**.
:::

## Objetivo

Ler a cesta de compras de **outro usuário** trocando apenas um número no path do request — e entender por que isso é a falha nº 1 do OWASP Top 10.

**Conceitos envolvidos:** IDOR (Insecure Direct Object Reference), OWASP Top 10 **A01 — Broken Access Control**, [CWE-639](https://cwe.mitre.org/data/definitions/639.html), autorização × autenticação.

## O que é IDOR

**IDOR = Insecure Direct Object Reference**: a aplicação expõe o identificador de um objeto (id na URL, parâmetro, campo do body) e **confia que o cliente só vai pedir o que é seu**.

```text
GET /rest/basket/6   ← "me dê a cesta de id 6"
                         servidor: valida o JWT ✓ ... mas confere se a cesta 6 é SUA? ✗
```

Repare na diferença que o backend deveria fazer e não faz:

| Checagem | Pergunta | Juice Shop faz? |
|---|---|---|
| **Autenticação** | Quem é você? (token válido?) | ✅ Sim |
| **Autorização** | Você pode acessar *esse* objeto? | ❌ Não |

## Passo a passo

1. Logado no Juice Shop (sua conta de teste), clique em **Your Basket** no menu
2. Burp → **Proxy → HTTP history** → ache a linha `GET /rest/basket/N` (N = o id da *sua* cesta — filtre por `basket`)

:::info Curiosidade do app
Você pode ver `GET /rest/basket/NaN` no history — o frontend dispara o request antes de carregar o id da cesta, e `NaN` (Not a Number) "vaza" para a URL. O tráfego no proxy mostra até os bugs do frontend. O id da sua cesta está no seu JWT, no campo `bid`.
:::
3. Botão direito → **Send to Repeater**
4. No Repeater, observe que o request leva seu JWT no header `Authorization: Bearer eyJ...` — é o que te autentica
5. Troque o número no path por outro id:

```text title="Única mudança — o id do recurso"
GET /rest/basket/1 HTTP/1.1     ← se a sua cesta não é a 1, você está pedindo a de outra pessoa
```

6. **Send** → a resposta volta `200 OK` com os **itens da cesta de outro usuário**

```json title="Resposta — dados que não são seus"
{"id": 1, "Products": [{"id": 8, "name": "...", "BasketItem": {...}}]}
```

7. Tente outros ids (`/rest/basket/2`, `/3`...) — a enumeração funciona para todos

O score board marca **"View another user's shopping basket"** como resolvido ✓

## Por que funciona

O backend recebe `GET /rest/basket/1` com um token válido e executa mais ou menos:

```ts title="Padrão vulnerável — busca pelo id do path, sem checar dono"
Basket.findByPk(req.params.id)   // id vem direto da URL
```

O correto seria cruzar o id pedido com o **dono do token**:

```ts title="✅ O que faltou — o JWT diz quem você é (bid), o servidor deveria usar isso"
const bid = req.auth.data.bid;            // basket id ligado ao SEU token
if (Number(req.params.id) !== bid) return res.status(403).send();
```

<Tabs>
  <TabItem value="exploracao" label="🔬 Exploração — variações" default>

```bash title="Enumeração via terminal — varre as cestas com o seu token"
for i in $(seq 1 10); do
  curl -s -H "Authorization: Bearer $TOKEN" http://localhost:3000/rest/basket/$i \
    | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['id'], [p['name'] for p in d.get('Products',[])])"
done
```

Outros lugares para caçar IDOR no Juice Shop e em apps reais: `id` em query strings (`?userId=`), ids em bodies de PUT/POST, endpoints de perfil, downloads de arquivos por nome/número sequencial.

```js title="Caminho alternativo — a associação mora no cliente"
// DevTools → Console: o id da cesta também fica no sessionStorage ('bid').
// Trocando ele e recarregando, o FRONTEND pede a cesta alheia e renderiza na tela.
sessionStorage.setItem('bid', '1')   // depois F5 e abra "Your Basket"
```

  </TabItem>
  <TabItem value="defesa" label="🛡️ Defesa — como corrige">

```ts title="✅ Autorização por dono — regra de ouro do A01"
// nunca confie no id vindo do cliente; derive do token
app.get('/rest/basket/:id', (req, res) => {
  if (Number(req.params.id) !== req.auth.data.bid) {
    return res.status(403).json({ error: 'Forbidden' });
  }
  // ...
});
```

Defesa em camadas: **checagem de ownership server-side** (causa raiz) + ids não sequenciais (UUID reduz enumeração, mas **não substitui** a checagem) + middleware de autorização centralizado + testes de autorização no CI (SAST/semgrep pega padrões de `findByPk(req.params)` sem validação).

  </TabItem>
</Tabs>

## Conexão com a trilha

- É o **A01 do Top 10** — a falha mais comum do ranking inteiro — ver [CVSS](/docs/foundation/fundamentos-de-seguranca/cvss) para pensar a severidade: CV do atacante baixo × impacto em confidencialidade
- Scanners automáticos **quase não pegam IDOR**: exige entender a regra de negócio — é exatamente o tipo de falha que só o teste manual (ou um pentester) encontra, ver [Pentest](/docs/foundation/testes-de-penetracao/pentest)
- Mesma família do que você já viu: **forçar navegação** para `/#/administration` também é access control — só que do lado da rota, não do objeto

## O que anotar depois

- [ ] Autenticação × autorização — qual pergunta cada uma responde
- [ ] Por que IDOR/BOLA é quase invisível para DAST/SAST e depende de teste manual
- [ ] UUID × id sequencial: dificulta enumeração, mas não corrige a falha — por quê?
- [ ] Onde mais procurar IDOR: query params, body de PUT, exports/downloads, WebSockets
- [ ] BOLA (Broken Object Level Authorization) na OWASP API Security Top 10 — mesmo bug, nome outro

## Referências oficiais

- [OWASP Top 10 — A01 Broken Access Control](https://owasp.org/Top10/A01_2021-Broken_Access_Control/)
- [CWE-639 — Authorization Bypass Through User-Controlled Key](https://cwe.mitre.org/data/definitions/639.html)
- [OWASP API Security — API1 BOLA](https://owasp.org/API-Security/editions/2023/en/0xa1-broken-object-level-authorization/)
- [PortSwigger — IDOR](https://portswigger.net/web-security/access-control/idor)
- [Pwning the Juice Shop — soluções](https://pwning.owasp-juice.shop/companion-guide/latest/appendix/solutions.html)
