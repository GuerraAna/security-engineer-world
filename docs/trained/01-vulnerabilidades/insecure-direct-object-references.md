---
sidebar_position: 2
title: "Insecure Direct Object References (IDOR)"
sidebar_label: 🪪  IDOR
description: "Aprofundamento prático em IDOR — Broken Object Level Authorization (BOLA), cenário controlado de API bancária, comparação de código inseguro × seguro com checagem de ownership e roles, boas práticas e checklist de autorização"
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Insecure Direct Object References (IDOR)

:::info Base do Foundation
Os conceitos de **autenticação × autorização** já foram cobertos em [Autenticação e Autorização](/docs/foundation/autenticacao-e-controle-de-acesso/autenticacao-e-autorizacao), e a primeira exploração prática de IDOR apareceu na [Missão 02 — IDOR no Basket](/docs/laboratorio/exercicios/missao-02-idor-no-basket) do laboratório. Aqui aprofundamos a vulnerabilidade como padrão de engenharia: como ela surge no design de APIs, como a autorização segura é implementada em camadas e como revisar código contra ela.
:::

## O que é IDOR

**IDOR (Insecure Direct Object Reference)** é a vulnerabilidade em que o sistema permite o acesso direto a objetos — dados de contas, documentos, arquivos, registros — por meio de identificadores previsíveis e **sem validação de permissão sobre aquele objeto específico**.

O exemplo clássico: um usuário autenticado acessa `/account/2987`, troca o identificador para `/account/2988` na requisição e passa a ler dados de outra conta.

```text
Usuário autenticado ──► GET /account/CA102988
                              │
                              ▼
            servidor valida o token ✓ ... mas confere de quem é a conta? ✗
```

A falha não está em deixar o usuário entrar no sistema — está em não responder à segunda pergunta:

| Checagem | Pergunta | Aplicação vulnerável faz? |
|---|---|---|
| **Autenticação** | Quem é você? | ✅ Sim |
| **Autorização** | Você pode acessar/modificar *esse* objeto? | ❌ Não |

Por isso IDOR viola dois princípios de segurança por design: **autorização completa** (toda ação sobre todo objeto passa por verificação) e **nunca confiar em input do cliente** — o identificador que vem na requisição é controlado pelo requisitante.

## Onde IDOR mora no OWASP

IDOR é a forma mais comum de **broken object level authorization**, e aparece nos dois catálogos principais da OWASP:

| Catálogo | Entrada | Foco |
|---|---|---|
| **OWASP API Security Top 10 (2023)** | **API1 — Broken Object Level Authorization (BOLA)** | Risco nº 1 de APIs: manipulação do identificador do objeto na requisição para acessar dados de terceiros |
| **OWASP Top 10 Web (2021)** | **A01 — Broken Access Control** | Categoria mais comum do ranking web: falhas de controle de acesso em geral (objetos, rotas, funções) |
| **MITRE CWE** | **CWE-639 — Authorization Bypass Through User-Controlled Key** | A fraqueza técnica por trás: a autorização é contornável porque a chave do recurso é controlada pelo usuário |

:::tip IDOR = BOLA
**BOLA** (Broken Object Level Authorization) é o nome que a OWASP deu para IDOR no contexto de APIs — mesmo bug, mesma causa raiz, vocabulário diferente. Ao ler relatórios de SAST/DAST ou advisories, trate os dois termos como sinônimos.
:::

## Cenário prático controlado

Em um laboratório de API bancária com usuários e contas fictícios (`Billy` → conta `CA102987`; `Emily` → conta `CA102988`), o fluxo de demonstração segue dois passos:

1. O usuário autenticado como `Billy` consulta os dados da própria conta — a API responde normalmente, pois ele é um cliente legítimo.
2. Ao **modificar apenas o número da conta na requisição** (`CA102987` → `CA102988`), a API devolve os dados de **outro cliente** (`Emily`) — evidenciando a falha de autorização em nível de objeto.

O laboratório também expõe uma segunda falha na mesma família: `Billy` consegue disparar a ação de **auditoria** — que deveria ser restrita a auditores — inclusive contra a própria conta. Ou seja, além de *object level*, faltava também autorização em **nível de função** (*function level authorization*): quem pode executar cada operação.

## Análise de código — inseguro × seguro

<Tabs>
  <TabItem value="insecure" label="❌ Inseguro" default>

```ts title="Padrão vulnerável — busca pelo id do request, sem checar dono nem papel"
// GET /accounts/:accountId
function getAccountByID_unsecure(accountId: string) {
  return db.accounts.find(accountId); // qualquer id é aceito
}

// POST /accounts/:accountId/audit
function auditAccount_unsecure(accountId: string) {
  return auditService.run(accountId); // qualquer usuário dispara auditoria
}
```

O método apenas busca o identificador no banco e retorna os dados — **não há validação de quem está solicitando** nem do que esse usuário pode fazer.

  </TabItem>
  <TabItem value="secure" label="✅ Seguro">

```ts title="Correção — autorização explícita antes de qualquer acesso ao objeto"
function getAccountByID_secure(userId: string, accountId: string) {
  const allowed = authorizationService.check(userId, accountId, 'read');
  if (!allowed) throw new ForbiddenError(); // negado por padrão
  return db.accounts.find(accountId);
}

function auditAccount_secure(userId: string, accountId: string) {
  const allowed = authorizationService.check(userId, accountId, 'audit');
  if (!allowed) throw new ForbiddenError();
  return auditService.run(accountId);
}
```

As validações do `authorizationService.check` combinam **posse** e **papel (role)**:

1. **Ownership:** o usuário é o dono da conta solicitada?
2. **Permissão por ação:**
   - `account_holder` — pode **visualizar** a própria conta;
   - `account_audit` — pode **auditar** contas (inclusive de terceiros), mas não dispara auditoria sendo apenas correntista.

Se qualquer verificação falhar, o acesso é negado — mesmo que o usuário seja o dono da conta, quando a ação exige um papel que ele não possui (foi o caso da auditoria bloqueada no laboratório).

  </TabItem>
</Tabs>

:::warning O id não é controle de acesso
Trocar ids sequenciais por UUIDs dificulta a enumeração, mas **não corrige a vulnerabilidade**: um id imprevisível que vaza (em logs, links compartilhados, referências cruzadas) continua acessível se não houver checagem de autorização no servidor. Identificador opaco é *defesa em profundidade*, nunca substituto da validação de permissão.
:::

## Boas práticas e recomendações

**Na identificação de recursos:**

- Evite ids previsíveis ou sequenciais expostos ao cliente — prefira UUIDs ou identificadores não enumeráveis como camada adicional;
- Não exponha chaves primárias internas do banco de dados em URLs, bodies ou respostas de API.

**Na lógica de autorização:**

- Sempre verifique se o usuário autenticado tem permissão **para acessar ou modificar o objeto requisitado** — derive a identidade do token de sessão, nunca de parâmetros da requisição;
- Implemente controles de autorização **em todas as camadas** (controller, serviço e persistência), não apenas no ponto de entrada;
- Modele permissões por **ação** além de por objeto: visualizar × editar × auditar são capacidades diferentes, com papéis diferentes;
- Adote **deny by default**: se nenhuma regra conceder acesso explicitamente, a resposta é negação.

### Checklist rápido contra IDOR

- [ ] A requisição carrega o id de um recurso (path, query, body)?
- [ ] Esse id pode ser manipulado pelo cliente?
- [ ] Existe validação server-side de que o usuário autenticado tem direito sobre *esse* id?
- [ ] A resposta muda conforme a permissão do usuário (objeto de terceiro retorna `403`/`404`, nunca os dados)?
- [ ] A ação em si (ler × modificar × auditar) também passa por verificação de papel?

## O que anotar depois

- [ ] Relação entre IDOR, BOLA (API1:2023) e Broken Access Control (A01) — onde cada termo aparece
- [ ] CWE-639 como a fraqueza técnica por trás — e por que scanners automáticos raramente detectam IDOR
- [ ] Diferença entre autorização em nível de objeto (BOLA) e em nível de função (BFLA/API5)
- [ ] UUID como mitigação parcial — dificulta enumeração, não substitui checagem de permissão
- [ ] Estratégia deny by default e autorização centralizada em um service/middleware

## Referências oficiais

- [OWASP API Security — API1:2023 Broken Object Level Authorization](https://owasp.org/API-Security/editions/2023/en/0xa1-broken-object-level-authorization/)
- [OWASP Top 10 — A01:2021 Broken Access Control](https://owasp.org/Top10/A01_2021-Broken_Access_Control/)
- [OWASP Cheat Sheet — Insecure Direct Object Reference Prevention](https://cheatsheetseries.owasp.org/cheatsheets/Insecure_Direct_Object_Reference_Prevention_Cheat_Sheet.html)
- [OWASP Cheat Sheet — Authorization](https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html)
- [MITRE CWE-639 — Authorization Bypass Through User-Controlled Key](https://cwe.mitre.org/data/definitions/639.html)
