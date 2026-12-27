---
sidebar_position: 7
title: "Ataques de Enumeração"
sidebar_label: "🔢  Enumeração"
description: Enumeração (CWE-204) — descobrir usuários e recursos por identificadores previsíveis, a fase de reconhecimento que prepara IDOR e bypass de acesso, e a defesa com identificadores randômicos + autorização.
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Ataques de Enumeração

:::info Base do Foundation e do Trained
Este tema conecta diretamente com o que já foi documentado:

- **[IDOR](/docs/trained/vulnerabilidades/insecure-direct-object-references)** — enumeração e IDOR são fases diferentes do mesmo ataque: a enumeração **descobre** os IDs que existem, o IDOR os **acessa** sem autorização. Aqui cobrimos a descoberta; o acesso já está lá.
- **[Cookies e Local Storage](/docs/trained/seguranca-no-front-end/cookies-e-local-storage)** — o **token referencial** (o front carrega um identificador, o servidor resolve o valor) é a mesma ideia aplicada a URLs.
- **[Authentication Bypass](/docs/trained/seguranca-no-front-end/authentication-bypass)** — enumeração bem-sucedida + rota sem guarda = acesso direto.
:::

## O que é enumeração?

**Enumeração** é o processo de **descobrir quais usuários ou recursos existem** em um sistema — sem necessariamente acessá-los ainda. É uma técnica simples, negligenciada e quase sempre presente na fase de **reconhecimento** de um ataque: antes de explorar, o atacante mapeia o que existe.

O mecanismo clássico: **identificadores previsíveis**.

```text
GET /api/users/999  → 200 (eu)
GET /api/users/998  → 200 (outro usuário?)
GET /api/users/997  → 200 (e mais outro?)
        ↓
script automático: for id in 1..999 → mapa completo de usuários
```

Se o meu ID é `999`, o atacante testa `998`, `997`… — cada resposta (200, 404, diferença de mensagem, tempo de resposta) vaza informação. Mapeado como **[CWE-204](https://cwe.mitre.org/data/definitions/204.html)** (*Observable Response Discrepancy*) quando a resposta difere entre "existe" e "não existe".

## Vetores e padrões exploráveis

Não são só usuários — **qualquer recurso com identificador previsível** é enumerável:

| Recurso | Vetor típico |
|---|---|
| Usuários | `/users/{id}`, perfis públicos, mensagens de "usuário já existe" no cadastro |
| Pedidos/compras | `/orders/{id}`, número de nota |
| Documentos | `/files/{id}`, links de download |
| Registros internos | aprovações, tickets, servidores |

Padrões que facilitam (e muito) a enumeração:

- **Sequenciais**: `001`, `002`, `003` — tentativa e erro trivial.
- **Com formato previsível**: `ABC1`, `ABC2` — o atacante só varia o sufixo.
- **Listas visíveis**: endpoints que retornam coleções, interfaces que exibem IDs na URL ou no HTML.

:::tip A lógica de endereçamento
Um número isolado não é vulnerabilidade — `20` sozinho não diz nada. O problema é o **contexto**: dentro de um sistema com IDs sequenciais, `20` significa "existe o 19 e o 21". Quanto mais contexto e aleatoriedade o identificador carrega, mais cara fica a enumeração.
:::

## O que a enumeração habilita

Enumeração raramente é o ataque final — é a **porta de entrada**:

- **IDOR facilitado** — com o mapa de IDs válidos, o acesso indevido vira um `for` loop.
- **Bypass de controle de acesso** — se a validação de permissão for falha (ver [Authentication Bypass](/docs/trained/seguranca-no-front-end/authentication-bypass)), enumerar é o suficiente para entrar.
- **Mapeamento interno** — a estrutura lógica do sistema fica exposta (quantos pedidos por dia, quantos usuários, crescimento).

## Prevenção: matar a previsibilidade

<Tabs>
<TabItem value="seq" label="ID sequencial" default>

```text
GET /api/orders/1042
GET /api/orders/1043   ← previsível, enumerável
GET /api/orders/1044
```

O atacante sabe que `1043` provavelmente existe — basta iterar.

</TabItem>
<TabItem value="rand" label="Identificador randômico">

```text
GET /api/orders/9f2c-4b7a-8e1d-...
GET /api/orders/???          ← espaço de busca astronômico
```

GUID/UUID, hash ou ID gerado por banco NoSQL: sem padrão, não há "próximo" para testar.

</TabItem>
</Tabs>

Boas práticas:

- **Identificadores randômicos** — GUIDs, hashes, IDs de bancos NoSQL (já geram randômicos por padrão).
- **Referências indiretas** — o mesmo token referencial da página de [Cookies e Local Storage](/docs/trained/seguranca-no-front-end/cookies-e-local-storage): a URL carrega um identificador, o servidor resolve o objeto.
- **Autorização independente do ID** — verificar permissão antes de devolver o recurso, qualquer que seja o identificador.
- **Respostas uniformes** — mesmo status/mensagem para "não existe" e "não é seu" (não vazar a diferença).

:::warning GUID não é autorização
Identificador randômico **dificulta** a enumeração (não dá para adivinhar o próximo), mas **não impede** o acesso indevido: se o atacante obtém o GUID por outra via (log, URL compartilhada, print) e a rota não checa permissão, entra do mesmo jeito. A dupla real é **identificador imprevisível + verificação de ownership** — exatamente como na página de [IDOR](/docs/trained/vulnerabilidades/insecure-direct-object-references).
:::

## O que anotar depois

- [ ] Enumeração = descobrir **o que existe** via identificadores previsíveis — fase de reconhecimento, CWE-204.
- [ ] Não é só usuário: pedidos, documentos, aprovações — qualquer ID previsível (`001`, `ABC1`) é enumerável.
- [ ] "20" sozinho é inútil; no contexto da sequência vira vetor — aleatoriedade mata a previsibilidade.
- [ ] Habilita IDOR, bypass de acesso e mapeamento interno — é porta de entrada, não o ataque final.
- [ ] Defesa: GUID/hash/IDs NoSQL + referência indireta + autorização independente + respostas uniformes.
- [ ] Lembrar sempre: **GUID ≠ autorização** — os dois juntos, nunca um substituindo o outro.

## Referências oficiais

- [MITRE CWE-204 — Observable Response Discrepancy](https://cwe.mitre.org/data/definitions/204.html) — respostas que vazam "existe × não existe".
- [OWASP Cheat Sheet — IDOR Prevention](https://cheatsheetseries.owasp.org/cheatsheets/Insecure_Direct_Object_Reference_Prevention_Cheat_Sheet.html) — referências indiretas e a conexão enumeração→IDOR.
- [MITRE CWE-639 — IDOR](https://cwe.mitre.org/data/definitions/639.html) — a vulnerabilidade que a enumeração prepara.
- [OWASP WSTG — Information Gathering](https://owasp.org/www-project-web-security-testing-guide/latest/4-Web_Application_Security_Testing/01-Information_Gathering/) — a fase de reconhecimento onde a enumeração vive.
