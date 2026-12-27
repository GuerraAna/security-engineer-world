---
sidebar_position: 4
title: "Session Fixation"
sidebar_label: "🔑  Session Fixation"
description: Session fixation (CWE-384) — a aplicação aceita o session ID sem re-vinculá-lo ao usuário autenticado, e a defesa com regeneração de ID no login (migrateSession/newSession).
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Session Fixation

:::info Base do Foundation e do Trained
Este tema conecta diretamente com o que já foi documentado:

- **[Authentication Bypass](/docs/trained/seguranca-no-front-end/authentication-bypass)** — mesma família de falhas de sessão: lá a rota não verificava sessão nenhuma; aqui a sessão existe, mas **não é regenerada nem re-vinculada** ao usuário no login.
- **[Improper Access Control](/docs/trained/vulnerabilidades/improper-access-control)** — as flags `HttpOnly` e `Secure` explicadas lá protegem o cookie no transporte e contra XSS — mas, como veremos, **não impedem session fixation**.
- **[Autenticação e Autorização](/docs/foundation/autenticacao-e-controle-de-acesso/autenticacao-e-autorizacao)** — a sessão é a prova de "quem é você?"; se o ID dela pode ser plantado, a prova vale nada.
:::

## O que é session fixation?

**Session fixation** ([CWE-384](https://cwe.mitre.org/data/definitions/384.html)) é a vulnerabilidade em que a aplicação **aceita um `session ID` sem garantir que ele pertence ao usuário autenticado**. O `session ID` é o crachá que o navegador apresenta a cada request — se a aplicação não emite um crachá novo no login, qualquer crachá válido serve.

Duas formas de exploração:

- **Fixar**: o atacante planta um ID conhecido na vítima antes do login — depois do login, usa o mesmo ID para entrar como ela.
- **Reusar**: obtém o ID de sessão dela por outra via e o apresenta como seu.

## O cenário: um `JSESSIONID` que serve para qualquer um

No laboratório (Java/Spring), a demonstração foi direta:

1. Login como usuário básico `teste` → captura o cookie `JSESSIONID`.
2. Em aba anônima, login como `admin` → captura outro `JSESSIONID`.
3. **Troca**: substitui o cookie da sessão de admin pelo da sessão de `teste` e recarrega a página.

```text
aba admin (logada como admin)
Cookie: JSESSIONID=<id-do-teste>   ← trocado
              ↓
resposta: perfil do usuário TESTE — admin "rebaixado" para privilégios básicos
```

O rebaixamento prova o problema: **o servidor aceitou o ID de outra sessão e assumiu a identidade dele**, sem verificar a quem aquele ID foi emitido. Inverta os papéis — um atacante com o `JSESSIONID` de um admin — e o mesmo mecanismo vira **sequestro de sessão** com privilégios legítimos.

:::warning Observações do laboratório
- Os cookies tinham `HttpOnly` e `Secure` — mas o lab rodava em **HTTP**, então `Secure` nem entrava em vigor (a flag só protege em HTTPS).
- Mesmo após logout, o `session ID` podia continuar válido em outra aba/navegador — sessão não invalidada persiste.
:::

## Por que é crítico

O `session ID` pode ser capturado por vários caminhos — sniffing em conexão sem TLS, XSS, computador público compartilhado, histórico/logs. Uma vez com o ID:

- O atacante acessa **com a identidade da vítima** — requests parecem legítimos nos logs (autenticação válida, rastreabilidade enganosa).
- Em sistemas críticos, dados sigilosos ficam expostos **sem levantar alerta** — não há falha de login para detectar.

## A mitigação: regenerar o ID no login

A regra central é simples: **no momento da autenticação, o `session ID` antigo morre e um novo nasce** — vinculado ao usuário que acabou de provar identidade. No Spring Security:

<Tabs>
<TabItem value="vuln" label="Sem regeneração" default>

```text
pré-login:  JSESSIONID=AAA (anônimo)
login:      autenticado — MESMO JSESSIONID=AAA continua valendo
pós-login:  quem tiver AAA entra como o usuário
```

</TabItem>
<TabItem value="fixed" label="Com sessionFixation()">

```java
http.sessionManagement()
    .sessionFixation().migrateSession();
// ou: .sessionFixation().newSession();
```

- **`migrateSession`** — novo `session ID` no login, migrando os atributos da sessão; o antigo é invalidado.
- **`newSession`** — cria uma sessão completamente limpa (sem migrar atributos).

</TabItem>
</Tabs>

:::info Nota honesta sobre o Spring Security
Versões recentes do Spring Security **já aplicam `migrateSession` por padrão** — a vulnerabilidade aparece quando essa proteção é desabilitada, em frameworks que não regeneram o ID, ou em implementações de sessão feitas à mão. A lição vale para todos os stacks: verifique se o seu framework (Django, Express, .NET, Go…) regenera o ID na autenticação — **não presuma**.
:::

## O que as flags NÃO resolvem

| Proteção | O que faz | Cobre fixation? |
|---|---|---|
| `HttpOnly` | Bloqueia leitura do cookie via JavaScript (anti-XSS de roubo de cookie) | ❌ — o atacante pode plantar/fixar o ID sem ler cookie nenhum |
| `Secure` | Cookie só viaja em HTTPS | ❌ — protege transporte, não a validade do ID |
| **Regeneração no login** | ID novo a cada autenticação; antigo invalidado | ✅ — o ID fixado/reusado morre no login |

São camadas complementares: flags blindam o **cookie**, a regeneração blinda a **sessão**.

## O que anotar depois

- [ ] Session fixation = app aceita `session ID` sem re-vincular ao usuário — CWE-384.
- [ ] A demo do cookie trocado: admin rebaixado prova que o ID não é "dono" de ninguém; invertido = sequestro.
- [ ] Vetores de captura: HTTP sem TLS, XSS, PC público, logs — e o ID pode sobreviver ao logout.
- [ ] Mitigação central: **novo ID no login** — `migrateSession` (migra atributos) ou `newSession` (sessão limpa); invalidar o antigo.
- [ ] `HttpOnly`/`Secure` são necessários mas **não substituem** a regeneração — camadas diferentes.
- [ ] Regra mental: verificar no framework se o ID é regenerado na autenticação — defaults nem sempre são seguros.

## Referências oficiais

- [MITRE CWE-384 — Session Fixation](https://cwe.mitre.org/data/definitions/384.html) — a entrada do catálogo para autenticação sem novo identificador de sessão.
- [OWASP Cheat Sheet — Session Management](https://cheatsheetseries.owasp.org/cheatsheets/Session_Management_Cheat_Sheet.html) — ciclo de vida seguro do session ID.
- [OWASP WSTG — Testing for Session Fixation](https://owasp.org/www-project-web-security-testing-guide/latest/4-Web_Application_Security_Testing/06-Session_Management_Testing/09-Testing_for_Session_Fixation) — como o tema é testado em avaliações.
- [Spring Security — Session Management](https://docs.spring.io/spring-security/reference/servlet/authentication/session-management.html) — `migrateSession`, `newSession` e o default moderno.
