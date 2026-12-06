---
sidebar_position: 6
title: "Desafios ⭐⭐⭐⭐⭐⭐ — Nível 6 (12 desafios)"
sidebar_label: "🏆  ⭐⭐⭐⭐⭐⭐ Nível 6"
description: Os 12 desafios de seis estrelas do Juice Shop — o topo do score board — cada um com objetivo, conceito em linguagem simples e caminho de resolução
---

# Desafios ⭐⭐⭐⭐⭐⭐ — Nível 6

:::note Como ler este guia
O chefão final: ataques que normalmente exigem pesquisa — SSTi, SSRF, RCE, JWT forjado com chave real. Aqui vai o **mapa** de cada um; os payloads exatos estão no [companion guide oficial](https://pwning.owasp-juice.shop/).
:::

## Forged Signed JWT

**O que é:** forjar um JWT **realmente assinado** — o auge da trilogia do token.

**Como resolve-se:** lembra que o app expõe chaves? O JWT usa RS256 — o servidor **aceita também HMAC** (confusão de algoritmo): baixe a **chave pública** em `/encryptionkeys/jwt.pub`, assine um JWT com `alg: HS256` usando a chave pública como segredo → o servidor valida pensando ser RSA. Ferramentas: `jwt.io`, `jwt_tool`, ou script com `jsonwebtoken`.

## SSTi

**O que é:** **Server-Side Template Injection** — injetar código no motor de templates do servidor.

**Vocabulário:** **SSTi** = o template engine (Pug/EJS/etc.) interpreta input do usuário como template → vira execução de código. É o SQLi dos templates.

**Como resolver:** o app renderiza perfil com template — injete sintaxe de template (ex.: `#{...}`/`{{...}}`) no nome do usuário → avalia e executa no servidor. Payload clássico Pug: `#{global.process.mainModule.require('child_process').execSync('id')}`.

## SSRF

**O que é:** **Server-Side Request Forgery** — fazer o **servidor** acessar recursos que você não alcança.

**Como resolver:** endpoint que busca imagem/URL remota (upload por URL, fetch de imagem de perfil) — aponte para `http://localhost:3000/...` interno ou metadados/`169.254.169.254` → o servidor busca por você, vazando o que responder.

## Arbitrary File Write

**O que é:** **escrever** arquivo arbitrário no servidor.

**Como resolver:** o upload/deserialização aceita caminho controlado — path traversal no nome do arquivo (`../../../../tmp/x`) ou payload que escreve em local sensível (`.ssh/authorized_keys`, arquivo de app). É o irmão destrutivo do Local File Read.

## Successful RCE DoS

**O que é:** a versão **funcionante** do Remote Code Execution via desserialização — derrubar o processo de verdade.

**Como resolver:** objeto serializado com `$$ND_FUNC$$` cuja função serializada **crasha o processo** (ex.: throw/exit) — o app morre/reinicia → prova de código executado no servidor. Versão mais leve do Blocked RCE DoS (o outro exige contornar uma proteção específica).

## Imaginary Challenge

**O que é:** o desafio "impossível" — meta-desafio que só resolve hackeando o próprio score board.

**Como resolver:** o score board/endpoint de challenges marca resolvido por flag — o caminho é forjar a resolução (request ao endpoint interno de solução ou manipulação do state). É literalmente "hackear o sistema de pontuação".

## Forged Coupon

**O que é:** forjar um cupom de **80%+** — criptografia de verdade.

**Como resolver:** os cupons são `z85` com estrutura data+desconto — a "proteção" é a codificação z85 que qualquer um decodifica. Decodifique um cupom (`z85` lib), entenda o formato, gere um com desconto absurdo e re-codifique → aplique no checkout.

## Premium Paywall

**O que é:** passar pelo paywall premium — o Deluxe Member só checa token client-side.

**Como resolver:** a checagem de "deluxe" lê o `deluxeToken` do JWT/sessionStorage — forje o campo deluxeToken (HMAC com chave em `/encryptionkeys/premium.key` exposta) → assine um token com a chave vazada → acesso premium.

## Multiple Likes

**O que é:** dar like **várias vezes** no mesmo review — race condition.

**Vocabulário:** **race condition** = enviar vários requests simultâneos antes do servidor checar "já curtiu?" — todos passam.

**Como resolver:** envie o POST de like múltiplas vezes **em paralelo** (Burp Intruder ou loop com `&` no shell) — os likes contam todos antes da checagem.

## Wallet Depletion

**O que é:** esvaziar a wallet digital da loja — lógica de negócio on-chain.

**Como resolver:** explore o contrato/endpoint web3 — a "carteira" paga recompensas sem validar saldo/duplicidade; repita a chamada de resgate até zerar. Falha de regra de negócio, não de código.

## Login Support Team

**O que é:** logar como a equipe de suporte — o mais hard dos logins.

**Como resolver:** combina pistas de tudo: a conta suporte tem senha derivada de dados internos vazados ao longo dos desafios (IaC files, logs, package.json). O caminho envolve achar a credencial nos artefatos vazados — ou SQLi avançado no login com UNION construindo a resposta.

## Video XSS

**O que é:** XSS persistente injetado **num vídeo** — o payload viaja em legenda/thumbnail.

**Como resolver:** o app renderiza vídeo com legendas (`<track>`) — upload de arquivo `.vtt` (legenda) com payload no texto ou no nome do arquivo; quando o vídeo toca na página, executa. Mídia também é vetor.

## O que anotar depois

- [ ] Alg confusion RS256→HS256 — o servidor aceita o algoritmo **do header**, não o esperado
- [ ] SSTi: `{{7*7}}`/`#{7*7}` como sonda — se voltar `49`, há template injection
- [ ] SSRF: `169.254.169.254` — por que cloud metadata é o alvo clássico
- [ ] Race condition: a checagem existe — a janela entre checar e gravar é o bug
- [ ] Paywall client-side: se a decisão mora no token/sessão, quem controla o cliente decide

## Referências oficiais

- [Pwning the Juice Shop — soluções](https://pwning.owasp-juice.shop/companion-guide/latest/appendix/solutions.html)
- [PortSwigger — SSTi](https://portswigger.net/web-security/server-side-template-injection) · [SSRF](https://portswigger.net/web-security/ssrf) · [JWT attacks](https://portswigger.net/web-security/jwt) · [Race conditions](https://portswigger.net/web-security/race-conditions)
- [jwt_tool](https://github.com/ticarpi/jwt_tool) · [RFC 7519 — JWT](https://www.rfc-editor.org/rfc/rfc7519)
