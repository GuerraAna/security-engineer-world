---
sidebar_position: 1
title: "Resumo — Bloco 02"
sidebar_label: "📝  Resumo (02)"
description: "Revisão do bloco 02 — Segurança no Front-End: CSRF em duas partes, authentication bypass, session fixation, dados em trânsito com HTTPS/TLS, cookies e local storage, enumeração e ofuscação de código"
---

# Resumo — Bloco 02 · Segurança no Front-End

:::note Origem do conteúdo
Resumo e revisão do bloco **02 — Segurança no Front-End** do Trained — os principais temas e pontos de atenção de cada página, com links para aprofundar.
:::

## O mapa do bloco

```text
CSRF (conceito)      →  o navegador anexa o cookie — ação forjada na sessão da vítima
CSRF (exploração)    →  token visível + form hidden + isca = fraude silenciosa
Auth Bypass          →  a rota que esqueceu de perguntar "quem é você?"
Session Fixation     →  o crachá de sessão que não é trocado no login
Dados em Trânsito    →  sem TLS, tudo acima vaza no caminho
Cookies e Storage    →  legível no DevTools, manipulável, exfiltrável
Enumeração           →  999→998→997: descobrir o que existe antes de acessar
Ofuscação            →  dificulta, não impede — obscuridade não é controle
```

O bloco inteiro gira em torno de uma ideia: **o front-end é território hostil** — cookie, storage, session ID, código e até o canal de comunicação vivem onde o usuário (ou o atacante) manda. A verdade mora no back-end; o front carrega referências.

## CSRF — o request que a vítima não pediu

- **[CWE-352](https://cwe.mitre.org/data/definitions/352.html)**: o navegador **anexa o cookie de sessão automaticamente** em requests cross-site — o servidor não diferencia "o usuário clicou" de "outro site submeteu"
- Cenário: token fixo **exposto no HTML** + não validado no servidor → `ataque.html` com campos hidden + isca = transação executada; auto-submit via JavaScript no `onload` nem precisa de clique
- Correção: **`flask_wtf.CSRFProtect`** (ou equivalente do framework) — token randômico **por sessão**, validação automática; request externo falha com **"token inválido"**; o atacante não captura nem reuso
- CSRF saiu do OWASP Top 10 2021 porque frameworks já protegem — **mas só se a proteção estiver ativada**
- Camadas: token anti-CSRF (principal) + `SameSite` + `Origin`/`Referer` + reautenticação em ações críticas + logs
- Impactos: fraude financeira silenciosa, integridade de dados, **rastreabilidade comprometida** (request parece legítimo), confiança do usuário
- Lema: *"segurança não é confiança, é controle"*

📖 Ver: [CSRF — Entendendo a Vulnerabilidade](/docs/trained/seguranca-no-front-end/csrf-entendendo-a-vulnerabilidade) · [CSRF — Exploração, Impactos e Defesa](/docs/trained/seguranca-no-front-end/csrf-exploracao-impactos-e-defesa)

## Authentication Bypass — a rota que não perguntou

- **[CWE-306](https://cwe.mitre.org/data/definitions/306.html)** / **[CWE-862](https://cwe.mitre.org/data/definitions/862.html)**: recurso protegido respondendo **sem verificação de sessão** — OWASP A01 + A07
- O contraste: `/profile` validava (`user_id` → 403), `/secrets` servia conteúdo a qualquer um — mesma app, padrões diferentes
- Não é malícia: **descuido** — rota criada depois do padrão, check replicado à mão, sem ponto único de verificação
- Correção mínima: replicar a guarda. Correção estrutural: **middleware `requireAuth`** — proteção na assinatura da rota
- **Deny by default** + autenticado ≠ autorizado; impacto no tripé: confidencialidade já comprometida

📖 Ver: [Authentication Bypass](/docs/trained/seguranca-no-front-end/authentication-bypass)

## Session Fixation — o crachá que não é trocado

- **[CWE-384](https://cwe.mitre.org/data/definitions/384.html)**: app aceita `session ID` sem re-vincular ao usuário — plantar ou reusar o ID de outra sessão funciona
- A demo: `JSESSIONID` de `teste` no lugar do de `admin` → admin rebaixado; invertido = **sequestro de sessão** com privilégios legítimos
- Vetores de captura: HTTP sem TLS, XSS, PC público, logs — e o ID pode sobreviver ao logout
- Mitigação central: **novo `session ID` no login** — `migrateSession()` (migra atributos) ou `newSession()`; invalidar o antigo
- `HttpOnly`/`Secure` blindam o **cookie**, a regeneração blinda a **sessão** — camadas diferentes, nenhuma substitui a outra
- Spring Security recente regenera por padrão — **verifique, não presuma**

📖 Ver: [Session Fixation](/docs/trained/seguranca-no-front-end/session-fixation)

## Dados em Trânsito — o canal é a base

- **[CWE-319](https://cwe.mitre.org/data/definitions/319.html)**: HTTPS = HTTP + TLS; as três garantias: **confidencial, íntegro, autenticado** (certificado digital)
- Riscos do texto claro: **sniffing** na mesma rede (senhas/tokens legíveis), **credenciais em logs** (LGPD/GDPR + segredo exposto), **reuso de credenciais**
- TLS protege o **caminho**, não o **destino** — validação server-side e storage seguro continuam necessários
- `Secure` e `SameSite` **dependem de HTTPS** — sem o canal cifrado, as defesas de cookie do módulo desmoronam
- Certificado autoassinado não autentica — só para laboratório local

📖 Ver: [Proteção de Dados em Trânsito](/docs/trained/seguranca-no-front-end/protecao-de-dados-em-transito)

## Cookies e Local Storage — onde a sessão mora

- **[CWE-922](https://cwe.mitre.org/data/definitions/922.html)**: tudo no navegador é legível no DevTools, manipulável e exposto a XSS — `localStorage`/`sessionStorage` **não têm criptografia por padrão**
- Cookies: `HttpOnly`/`Secure` + **token referencial** (o cookie carrega um ID, o servidor resolve o resto)
- O caso do e-commerce: JSON com preço no `localStorage` + back-end que **confiou** = fraude de anos — o erro não era o storage, era **confiar no cliente**
- As duas perguntas: *precisa ir pro front?* / *dá pra ser token referencial?*
- Regra final: **tudo que vai para o front pode ser lido e alterado** — validar no back-end sempre

📖 Ver: [Cookies e Local Storage](/docs/trained/seguranca-no-front-end/cookies-e-local-storage)

## Enumeração — descobrir antes de acessar

- **[CWE-204](https://cwe.mitre.org/data/definitions/204.html)**: fase de **reconhecimento** — descobrir quais usuários/recursos existem por identificadores previsíveis (`999` → `998` → `997`…)
- Não é só usuário: pedidos, documentos, aprovações — qualquer ID com padrão (`001`, `ABC1`) é enumerável; respostas diferentes para "existe × não existe" vazam informação
- Habilita **IDOR**, bypass de acesso e mapeamento interno — porta de entrada, não o ataque final
- Defesa: **GUID/hash/IDs NoSQL** + referência indireta + respostas uniformes
- **GUID ≠ autorização** — dificulta a descoberta, não impede o acesso; a dupla real é ID imprevisível **+** verificação de ownership

📖 Ver: [Ataques de Enumeração](/docs/trained/seguranca-no-front-end/ataques-de-enumeracao)

## Ofuscação — dificulta, não impede

- **[CWE-656](https://cwe.mitre.org/data/definitions/656.html)**: minificação (performance) × ofuscação (ilegibilidade) × criptografia (segredo matemático) — três coisas diferentes
- **Quase toda ofuscação é reversível** — usar para esconder segredo no front é "tapar o sol com a peneira"; HTML nem pode ser ofuscado
- Se precisa esconder, **não deveria estar no front** — lógica de negócio mora no back-end
- Onde vale: **binários distribuídos** (APK — M7, DLLs, executáveis) e strings pontuais
- Chave de API em app? **Proxy intermediário** — a chave nunca sai do seu servidor

📖 Ver: [Ofuscação de Código](/docs/trained/seguranca-no-front-end/ofuscacao-de-codigo)

## As linhas que conectam tudo

```text
Território hostil: cookie = storage = session ID = código = canal
Cookie anexado sozinho → CSRF | ID não regenerado → fixation | rota sem guarda → bypass
Sem TLS → sniffing + flags mortas + session ID à vista            (CWE-319)
Dado manipulável no front → preço, permissão, session ID          (cliente hostil)
Segredo no cliente: ofuscar < criptografar < NUNCA COLOCAR        (proxy/back)
Previsibilidade: ID sequencial → enumeração → IDOR                (recon → acesso)
Servidor decide, sempre: sessão, permissão, valor, sessão nova    (deny by default)
```

## O que anotar depois

- [ ] CSRF: cookie anexado automaticamente + token por sessão validado pelo framework — CWE-352
- [ ] Authentication bypass: `/profile` × `/secrets`, middleware `requireAuth`, deny by default — CWE-306/862
- [ ] Session fixation: novo `session ID` no login (`migrateSession`/`newSession`) — CWE-384; flags não substituem
- [ ] TLS: três garantias, sniffing, credenciais em logs (LGPD), canal ≠ destino — CWE-319
- [ ] Storage: sem criptografia, manipulável, token referencial, "nunca confie no cliente" — CWE-922
- [ ] Enumeração: reconhecimento × IDOR, GUID ≠ autorização, respostas uniformes — CWE-204
- [ ] Ofuscação: ≠ criptografia, só onde o binário mora no cliente, proxy de API — CWE-656
- [ ] Quiz do bloco 02 — [40 questões com gabarito comentado](/docs/trained/revisao-e-simulado-02/quiz-40-questoes) na position 2 deste simulado

## Referências oficiais

- [MITRE CWE](https://cwe.mitre.org/) — CWE-352, 384, 306/862, 319, 922, 204, 656
- [OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org/) — CSRF Prevention, Session Management, TLS, HTML5 Security, Logging, Input Validation, IDOR Prevention
- [OWASP Top 10](https://owasp.org/Top10/) — A01 Broken Access Control, A07 Identification and Authentication Failures
- [OWASP MASVS — Resilience](https://mas.owasp.org/MASVS/10-MASVS-RESILIENCE/) · [OWASP MASTG](https://mas.owasp.org/MASTG/)
- [PortSwigger — CSRF](https://portswigger.net/web-security/csrf) · [MDN — TLS](https://developer.mozilla.org/docs/Web/Security/Transport_Layer_Security) · [MDN — Web Storage API](https://developer.mozilla.org/docs/Web/API/Web_Storage_API)
