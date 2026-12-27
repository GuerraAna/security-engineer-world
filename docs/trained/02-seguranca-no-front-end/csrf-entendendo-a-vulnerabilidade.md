---
sidebar_position: 1
title: "CSRF — Entendendo a Vulnerabilidade"
sidebar_label: "🎭  CSRF — Entendendo a Vulnerabilidade"
description: Cross-Site Request Forgery (CWE-352) — o navegador envia cookies de sessão automaticamente e o atacante forja ações em nome da vítima autenticada.
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# CSRF — Entendendo a Vulnerabilidade

:::info Base do Foundation e do Trained
Este tema conecta diretamente com o que já foi documentado:

- **[Improper Access Control](/docs/trained/vulnerabilidades/improper-access-control)** — a flag de cookie **`SameSite`** explicada lá é uma das defesas nativas do navegador contra CSRF. Aqui ela aparece só como referência, sem repetir o conteúdo.
- **[Autenticação e Autorização](/docs/foundation/autenticacao-e-controle-de-acesso/autenticacao-e-autorizacao)** — CSRF explora exatamente a diferença entre "estar autenticado" e "ter autorizado a ação".
- **[Improper Input Validation](/docs/trained/vulnerabilidades/improper-input-validation-and-sql-injection)** — a raiz é a mesma família: o servidor não valida uma propriedade do request que deveria.
:::

## O que é CSRF?

**CSRF (Cross-Site Request Forgery)**, mapeado como **[CWE-352](https://cwe.mitre.org/data/definitions/352.html)**, é a vulnerabilidade em que um atacante faz o **navegador da vítima** enviar uma requisição forjada para uma aplicação onde ela está autenticada — executando ações (transferência, troca de e-mail, compra) **sem o consentimento dela**.

O mecanismo é simples e assustador:

```text
1. Usuário faz login no banco → navegador guarda o cookie de sessão
2. Usuário (ainda logado) visita um site malicioso / clica em link
3. O site dispara um request para o banco a partir do navegador do usuário
4. O navegador ANEXA O COOKIE AUTOMATICAMENTE (é o comportamento padrão!)
5. O servidor recebe um request "autenticado" e executa a ação
                              ↑
        O servidor não sabe diferenciar "o usuário clicou no formulário
        legítimo" de "outro site enviou o formulário pelo navegador dele"
```

A gravidade é proporcional ao que a aplicação permite fazer autenticado: em apps bancárias e financeiras, o cenário clássico é uma **transação executada sem o usuário saber**. Vetores comuns de entrega: campanhas de phishing, sites falsos, anúncios maliciosos — e o disparo pode ser automático via JavaScript, **sem clique explícito**.

:::tip Por que CSRF saiu do OWASP Top 10?
Em 2017 era **A8**; em **2021 saiu da lista** — não porque desapareceu, mas porque frameworks modernos já trazem proteção anti-CSRF embutida e quase ninguém deveria implementá-la na mão. A falha ainda aparece exatamente quando essa proteção **existe mas não é ativada/usada** — que é o cenário desta página.
:::

## O cenário: token que existia, mas não protegia

No laboratório, uma aplicação Flask tinha um formulário de envio de valores com um **token CSRF no front-end** — dois problemas fatais:

1. O token estava **escrito em texto claro no HTML** → qualquer um que lesse a página copiava o valor.
2. O token **não era validado de forma robusta no back-end** → o servidor aceitava o formulário de qualquer origem.

O ataque conceitual: o atacante monta uma página `ataque.html` com **os mesmos campos do formulário legítimo** (`hidden` com valores e e-mail já preenchidos) + um isca do tipo *"clique para baixar um Bitcoin"*. A vítima clica — o formulário é submetido para a aplicação onde ela está logada, o navegador anexa o cookie de sessão, e a transação é executada.

```text
ataque.html (site do atacante)          aplicação legítima
┌─────────────────────────────┐         ┌──────────────────────────┐
│ <form action="https://app/  │ ──────► │ POST /transferir         │
│   transferir" method=POST>  │  envia  │ Cookie: session=da-vitima│
│   hidden: valor, destino    │  cookie │ Body: valor=X&destino=..│
│   token copiado do HTML     │         │ ← token "válido", aceita │
└─────────────────────────────┘         └──────────────────────────┘
```

:::warning Por que o ataque funciona?
- O navegador **sempre envia o cookie de sessão** junto com o request para aquele domínio — é assim que a web funciona.
- O servidor **não verifica a origem** do request nem valida o token de verdade — então trata a requisição forjada como legítima.
- Resultado: ação autorizada executada **em nome da vítima**, sem interação real dela com a aplicação.
:::

## Correção: proteção de framework, não manual

A regra de ouro do CSRF: **a segurança não deve ser manual**. Gerar e validar tokens à mão é exatamente o que leva a token fixo, exposto ou não verificado. Frameworks resolvem isso de forma consistente — no Flask, é o `flask-wtf`:

<Tabs>
<TabItem value="vuln" label="Sem mitigação" default>

```python
# Proteção "manual" que não protege:
# - token fixo, hardcoded no template (visível no HTML)
# - ninguém valida de verdade no servidor

@app.route("/transferir", methods=["POST"])
def transferir():
    valor = request.form["valor"]
    destino = request.form["destino"]
    # nenhuma verificação de origem ou token!
    executar_transferencia(valor, destino)
```

</TabItem>
<TabItem value="fixed" label="Com mitigações">

```python
# pip install flask-wtf
from flask_wtf import CSRFProtect

app.config["SECRET_KEY"] = os.environ["SECRET_KEY"]  # segredo no cofre, não no repo
csrf = CSRFProtect(app)  # gera e valida token por sessão automaticamente

# No template (Jinja), basta o campo oculto do framework:
# <input type="hidden" name="csrf_token" value="{{ csrf_token() }}">

# Qualquer POST sem token válido → 400, antes de chegar na rota.
```

</TabItem>
</Tabs>

O que o framework faz que o código manual não fazia:

- **Gera um token randômico por sessão** — único, imprevisível, não reutilizável.
- **Valida automaticamente** em todo `POST`/`PUT`/`DELETE` antes da rota — o `ataque.html` falha porque o token enviado não é válido.
- **Elimina o token hardcoded** — nada de segredo fixo no HTML nem no repositório.

O mesmo padrão existe nos outros ecossistemas: **.NET** (`[ValidateAntiForgeryToken]`), **Java/Spring** (CSRF habilitado por padrão no Spring Security), **Node.js** (`csurf`), **PHP/Laravel** (token automático em formulários).

## Defesas em camadas

| Camada | O que faz | Observação |
|---|---|---|
| **Token anti-CSRF do framework** | Token randômico por sessão, validado no back | Defesa principal — nunca manual |
| **`SameSite` no cookie de sessão** | Navegador não anexa o cookie em requests cross-site | Já coberto em [Improper Access Control](/docs/trained/vulnerabilidades/improper-access-control) — defesa nativa e complementar |
| **`Origin` / `Referer`** | Validar o cabeçalho de origem no servidor | Complementar — headers podem faltar em alguns cenários |
| **Reautenticação** | Pedir senha/2FA para ações sensíveis | Extra para operações críticas (transferências, troca de e-mail) |
| **Monitoramento de logs** | Detectar transações suspeitas/anômalas | Defesa em profundidade — mesmo com prevenção |

:::tip Boas práticas destacadas
- **Zero Trust** — não confie nem no que está no seu próprio repositório: token fixo no código é token comprometido.
- **Segredos em cofre** — `SECRET_KEY` e afins vêm de variável de ambiente/secret vault, nunca hardcoded no Git.
- **Validação em duas pontas** — front-end renderiza o token, back-end valida; as duas camadas importam.
- **Frameworks atualizados** — a proteção embutida evolui junto com a biblioteca.
:::

## O que anotar depois

- [ ] CSRF = request forjado aproveitando que o navegador **anexa cookies automaticamente** — revisitar o diagrama do fluxo.
- [ ] Lembrar: o problema do laboratório era duplo — **token exposto no HTML** + **não validado no servidor**.
- [ ] CSRF saiu do OWASP Top 10 2021 porque frameworks já protegem — mas só se a proteção estiver **ativada**.
- [ ] `pip install flask-wtf` + `CSRFProtect(app)` = geração e validação automáticas por sessão (rever o `<Tabs>`).
- [ ] Conexão: `SameSite` (página Access Control) bloqueia o envio cross-site do cookie — defesa **complementar** ao token.
- [ ] Ações sensíveis pedem reautenticação mesmo com proteção CSRF ativa.

## Referências oficiais

- [MITRE CWE-352 — Cross-Site Request Forgery](https://cwe.mitre.org/data/definitions/352.html) — a entrada do catálogo para a falta de verificação de origem do request.
- [OWASP Cheat Sheet — CSRF Prevention](https://cheatsheetseries.owasp.org/cheatsheets/Cross-Site_Request_Forgery_Prevention_Cheat_Sheet.html) — padrões de defesa: synchronizer token, SameSite, defense in depth.
- [OWASP WSTG — Testing for CSRF](https://owasp.org/www-project-web-security-testing-guide/latest/4-Web_Application_Security_Testing/06-Session_Management_Testing/05-Testing_for_Cross_Site_Request_Forgery) — como o tema é testado em avaliações de segurança.
- [Flask-WTF — CSRF Protection](https://flask-wtf.readthedocs.io/en/stable/csrf.html) — documentação do `CSRFProtect` usado na correção.
- [MDN — SameSite cookies](https://developer.mozilla.org/docs/Web/HTTP/Headers/Set-Cookie#samesitesamesite-value) — comportamento da flag que bloqueia o envio cross-site.
