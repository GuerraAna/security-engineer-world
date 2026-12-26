---
sidebar_position: 5
title: "Improper Access Control"
sidebar_label: 🍪  Access Control
description: "Improper Access Control (Broken Access Control) — CWE-284 e OWASP A01, escalação de privilégio via cookie em Base64 (view: Basic → Admin), por que Base64 não é criptografia, mitigação com ASP.NET Core Data Protection, flags HttpOnly/Secure/SameSite e checklist de autorização"
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Improper Access Control

:::info Base do Foundation
A diferença entre **autenticação** e **autorização** já foi coberta em [Autenticação e Autorização](/docs/foundation/autenticacao-e-controle-de-acesso/autenticacao-e-autorizacao), e a mesma família apareceu no [IDOR](/docs/trained/vulnerabilidades/insecure-direct-object-references) — lá a falha era não checar a permissão sobre o *objeto*. Aqui o vetor é outro: **o próprio usuário carrega sua permissão em dado controlado por ele** (o cookie).
:::

## O que é controle de acesso

**Controle de acesso** é qualquer mecanismo que define *quem pode acessar o quê* — da catraca física ao login, às permissões aplicacionais (`view`, `write`, `admin`).

**Improper Access Control** (CWE-284), o **Broken Access Control** da OWASP, é quando esse mecanismo falha: implementação incorreta, validação negligenciada ou confiança em dado controlado pelo cliente. O impacto pode ser severo mesmo quando a intenção do desenvolvedor era correta — e o cenário clássico é a **escalação de privilégio**: um usuário comum obtém capacidades de admin.

## Onde aparece nos catálogos

| Catálogo | Entrada | Foco |
|---|---|---|
| **OWASP Top 10 Web (2021)** | **A01 — Broken Access Control** | A categoria **nº 1** do ranking web — a falha mais comum e explorada |
| **MITRE CWE** | **CWE-284 — Improper Access Control** | A fraqueza-mãe: restrições de acesso não aplicadas corretamente |
| **MITRE CWE** | **CWE-315 — Cleartext Storage of Sensitive Information in a Cookie** | Dado sensível (permissão!) gravado em claro no cookie |
| **MITRE CWE** | **CWE-1004 — Sensitive Cookie Without 'HttpOnly'** | Cookie de sessão/permissão acessível via `document.cookie` |
| **MITRE CWE** | **CWE-345 — Insufficient Verification of Data Authenticity** | O servidor aceita o valor do cookie sem verificar integridade/autenticidade |

:::tip A01 é a mesma família do IDOR
No [IDOR](/docs/trained/vulnerabilidades/insecure-direct-object-references) a falha era autorização em nível de objeto (`/account/2987` → `/account/2988`). Aqui é autorização em nível de **papel**: o próprio usuário reescreve quem ele é. Ambas moram em A01 — controle de acesso quebrado.
:::

## Cenário prático controlado

Laboratório com aplicação que guarda o nível de permissão do usuário em um cookie chamado `view`, codificado em **Base64**:

```text
Cookie: view=QmFzaWM=     ← Base64 de "Basic"
         │
         ▼  decode trivial — Base64 não é criptografia, só codificação
"Basic"  →  editar para  →  "Admin"  →  encode  →  Cookie: view=QWRtaW4=
```

Aplicação aceita o valor sem verificar nada → **usuário vira admin sem reautenticação**.

:::warning Base64 ≠ segurança
Base64 é **codificação reversível** — qualquer um decodifica e recodifica sem chave. Se um valor define permissão, ele precisa de **integridade** (assinatura) ou **confidencialidade** (criptografia) aplicadas pelo servidor — nunca depender de "ninguém vai perceber o formato".
:::

O bug tem três camadas: permissão sensível em **cookie legível** (CWE-315), valor **aceito sem verificação** de autenticidade (CWE-345) e, se acessível via `document.cookie`, ainda **roubável por XSS** (CWE-1004).

## Análise de código — inseguro × seguro

<Tabs>
  <TabItem value="insecure" label="❌ Inseguro" default>

```csharp title="Padrão vulnerável — permissão em claro, sem integridade"
void setViewModeInCookie_unsecure(HttpResponse res, string role) {
    var value = Convert.ToBase64String(Encoding.UTF8.GetBytes(role));
    res.Cookies.Append("view", value); // legível e editável pelo cliente
}

// leitura: aceita o valor como veio — zero validação
var role = Encoding.UTF8.GetString(Convert.FromBase64String(Request.Cookies["view"]));
```

O servidor confia cegamente no que o cliente devolve — `view=Basic` vira `view=Admin` com um decode/encode de Base64.

  </TabItem>
  <TabItem value="secure" label="✅ Seguro">

```csharp title="Correção — cookie protegido + flag HttpOnly (ASP.NET Core)"
void setViewModeInCookie_secure(HttpResponse res, string role) {
    var protector = _dataProtectionProvider.CreateProtector("ViewMode");
    var value = protector.Protect(role); // cifrado + assinado no servidor
    res.Cookies.Append("view", value, new CookieOptions {
        HttpOnly = true,   // inacessível via document.cookie
        Secure = true,     // só via HTTPS
        SameSite = SameSiteMode.Strict
    });
}

// leitura: Unprotect valida autenticidade — valor adulterado falha
var role = protector.Unprotect(Request.Cookies["view"]);
```

Com **Data Protection**, o cookie fica **inacessível e ininteligível** fora do servidor: sem a chave, não se lê nem se forja — e qualquer adulteração é detectada na verificação de integridade do `Unprotect`.

  </TabItem>
</Tabs>

:::important O princípio por trás do fix
Cookie é **storage controlado pelo cliente** — trate-o como input hostil, igual a qualquer parâmetro de requisição. Permissão real deve vir da **sessão/claims validadas no servidor**; se algo precisa ir ao cliente, vá cifrado e assinado.
:::

## Flags de cookie — o cinto de segurança

| Flag | Protege contra | Efeito |
|---|---|---|
| **`HttpOnly`** | Roubo via XSS / `document.cookie` | JavaScript não acessa o cookie (CWE-1004) |
| **`Secure`** | Interceptação em HTTP | Cookie só trafega via HTTPS |
| **`SameSite=Strict/Lax`** | Envio cross-site (CSRF) | Restringe envio em requisições de terceiros |

## Boas práticas e recomendações

- **Autorização sempre no servidor** — derive papel/permissão de sessão ou claims assinadas, nunca de cookie/parâmetro editável;
- **Nunca confie em dados client-side** — cookie, hidden field, localStorage: tudo é input hostil;
- **Valores emitidos ao cliente**: cifre e/ou assine — integridade primeiro (HMAC, Data Protection, JWT assinado);
- **Base64 não é defesa** — nem hash sem sal, nem "formato obscuro": obscuridade não é controle;
- **Flags completas** em todo cookie sensível: `HttpOnly` + `Secure` + `SameSite`;
- **Deny by default** em checagens de papel: se a permissão não puder ser provada, nega.

### Checklist rápido contra Broken Access Control

- [ ] Algum dado de autorização trafega no cliente (cookie, token, campo)? É verificado no servidor?
- [ ] Valores client-side têm integridade/autenticidade verificadas (assinatura/criptografia)?
- [ ] Cookies sensíveis carregam `HttpOnly`, `Secure` e `SameSite`?
- [ ] O servidor deriva permissões de fonte confiável (sessão/claims), não do input?
- [ ] Mudança de papel exige reautenticação ou validação server-side?
- [ ] Checagem de papel é deny by default?

## O que anotar depois

- [ ] A01 Broken Access Control como nº 1 do OWASP Top 10 — e a ligação com o IDOR (mesma família)
- [ ] CWE-284 × CWE-315 × CWE-1004 × CWE-345 — quatro fraquezas no mesmo cookie
- [ ] Base64 é codificação, não criptografia — o mito da "proteção por obscuridade"
- [ ] Data Protection (ASP.NET Core): Protect/Unprotect = confidencialidade + integridade
- [ ] HttpOnly bloqueia `document.cookie` — primeira linha contra roubo de cookie via XSS
- [ ] Cookie é input hostil — autorização real só existe no servidor

## Referências oficiais

- [OWASP Top 10 — A01:2021 Broken Access Control](https://owasp.org/Top10/A01_2021-Broken_Access_Control/) — a categoria nº 1 do ranking web
- [OWASP Cheat Sheet — Session Management](https://cheatsheetseries.owasp.org/cheatsheets/Session_Management_Cheat_Sheet.html) — cookies seguros, flags e gestão de sessão
- [MITRE CWE-284 — Improper Access Control](https://cwe.mitre.org/data/definitions/284.html) — a fraqueza-mãe
- [MITRE CWE-315 — Cleartext Storage of Sensitive Information in a Cookie](https://cwe.mitre.org/data/definitions/315.html) — permissão em claro no cliente
- [MITRE CWE-1004 — Sensitive Cookie Without 'HttpOnly' Flag](https://cwe.mitre.org/data/definitions/1004.html) — cookie acessível a scripts
- [MITRE CWE-345 — Insufficient Verification of Data Authenticity](https://cwe.mitre.org/data/definitions/345.html) — aceitar o valor sem verificar origem
- [Microsoft Learn — ASP.NET Core Data Protection](https://learn.microsoft.com/aspnet/core/security/data-protection/introduction) — API de proteção de dados (Protect/Unprotect)
- [MDN — Set-Cookie (HttpOnly, Secure, SameSite)](https://developer.mozilla.org/docs/Web/HTTP/Headers/Set-Cookie) — referência das flags de cookie
