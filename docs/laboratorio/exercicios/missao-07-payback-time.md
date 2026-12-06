---
sidebar_position: 7
title: "Missão 07 — Payback Time: a loja te deve dinheiro"
sidebar_label: "🎯  Missão 07 · Payback Time"
description: "Sétimo exercício do lab — falha de lógica de negócio: enviar quantity negativa no PUT /api/BasketItems para criar total negativo e receber dinheiro da loja (validação semântica, OWASP A04, CWE-840)"
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Missão 07 — Payback Time: a loja te deve dinheiro

:::note Origem do conteúdo
Exercício prático — a API permite atualizar a quantidade de um item da cesta, mas não valida se o valor é positivo. Enviando `quantity` negativa, o total da compra fica **negativo** e a loja te "paga" em vez de cobrar.
:::

## Objetivo

Finalizar um pedido em que **a loja te deve dinheiro** — corrompendo a quantidade de um item para um valor negativo.

**Conceitos envolvidos:** falha de **lógica de negócio** ([CWE-840](https://cwe.mitre.org/data/definitions/840.html)), OWASP Top 10 **A04 — Insecure Design** / API **API6 — Unrestricted Access to Sensitive Business Flows**, validação semântica vs. sintática.

## A ideia em uma frase

Nenhum payload, nenhum caractere especial — você só manda um **número que a regra de negócio proíbe** (`-10` itens) e o servidor, que valida o *tipo* do dado mas não seu *significado*, aceita. É a falha que nenhum scanner automático pega, porque exige entender **o que o sistema deveria fazer**, não só o que ele faz.

## Passo a passo

1. Adicione um produto à cesta pelo site (logado)
2. Burp → HTTP history → `PUT /api/BasketItems/{id}` → **Send to Repeater**
3. A primeira tentativa ensinou algo importante:

```json title="❌ Errado — campos protegidos no body"
{"BasketId": 6, "ProductId": 1, "quantity": -10}
```

```json title="Resposta 400 — a allowlist funciona para identidade, não para valor"
{"message": "null: `ProductId` cannot be updated due `noUpdate` constraint"}
```

O modelo marca `ProductId` e `BasketId` como `noUpdate` — **não-atualizáveis**. É a allowlist da Missão 06 em ação! O único campo gravável é `quantity`.

4. Envie **só o campo permitido**:

```json title="✅ Correto — só quantity (o campo que o endpoint permite)"
{"quantity": -10}
```

```json title="Resposta 200 — gravou -10 sem validar o valor"
{"status":"success","data":{"ProductId":6,"BasketId":6,"id":9,"quantity":-10}}
```

5. `/#/basket` → o item mostra **-10 unidades** e o **total fica negativo**
6. **Checkout** → finalize o pedido → desafio **Payback Time** resolvido ✓

:::tip Se o checkout travar
O app pode exigir saldo na `/#/wallet` ou recusar botão de checkout com total negativo. Solução: adicione saldo à wallet ou some outro item e repita o `PUT` negativo até o total ficar abaixo de zero.
:::

## Por que funciona

O backend valida a **sintaxe** — `quantity` é número, inteiro, campo existe — mas não a **semântica** — quantidade deve ser `> 0`. A regra de negócio ("não se compra menos de um item") vive só no frontend (o seletor `+`/`-` não desce abaixo de 1), e no servidor ninguém a confere.

<Tabs>
  <TabItem value="exploracao" label="🔬 Exploração — variações" default>

```json title="Outros limites para testar no mesmo endpoint"
{"quantity": 0}          ← item some? total zera?
{"quantity": 1.5}        ← aceita fração? (preço quebra?)
{"quantity": 999999}     ← estouro de estoque? overflow?
{"quantity": "-10"}      ← string que vira número?
{"quantity": true}       ← coerção de tipo?
```

Cada um testa uma fronteira: o que o servidor aceita que o negócio nunca deveria.

  </TabItem>
  <TabItem value="defesa" label="🛡️ Defesa — como corrige">

- **Validação semântica no servidor** — `quantity >= 1`, `preco >= 0`, `total >= 0` (nunca confiar só no frontend)
- Regras de negócio como **constraints no modelo**, não só no seletor da UI
- Teste de caixa-preta focado em lógica: "quais valores fazem sentido? qual é o absurdo aceito?"
- O `noUpdate` já é allowlist de *campos* — falta allowlist de *valores*

```ts title="Defesa em código — validação semântica"
const { quantity } = req.body;
if (!Number.isInteger(quantity) || quantity < 1) {
  return res.status(400).send({ error: "Quantidade inválida" });
}
```

  </TabItem>
</Tabs>

## Conexão com a trilha

- **A04 Insecure Design** — a falha não é no código, é no *desenho*: ninguém definiu "quantidade ≥ 1" como invariante
- É a irmã conceitual da **Missão 06**: lá, campo não-filtrado (`role`); aqui, campo filtrado mas com *valor* não-validado (`quantity`)
- Conecta com o guia de [Negociação](/docs/laboratorio/desafios/nivel-3-tres-estrelas) ⭐⭐⭐ — "Payback Time" está lá junto de outras falhas de lógica

## O que anotar depois

- [ ] Validação sintática (tipo) × semântica (significado) — por que a segunda não é automática
- [ ] Por que falhas de lógica escapam de scanners — precisam de humano que entenda o negócio
- [ ] O padrão "regra só no frontend" — onde mais o app confia que a UI limita o usuário?
- [ ] Checklist de pentest: testar zero, negativo, fração, extremo, tipo errado em todo campo numérico

## Referências oficiais

- [CWE-840 — Business Logic Errors](https://cwe.mitre.org/data/definitions/840.html)
- [OWASP Top 10 — A04 Insecure Design](https://owasp.org/Top10/A04_2021-Insecure_Design/)
- [OWASP API Security — API6 Unrestricted Access to Sensitive Business Flows](https://owasp.org/API-Security/editions/2023/en/0xa6-unrestricted-access-to-sensitive-business-flows/)
- [Pwning the Juice Shop — soluções](https://pwning.owasp-juice.shop/companion-guide/latest/appendix/solutions.html)
