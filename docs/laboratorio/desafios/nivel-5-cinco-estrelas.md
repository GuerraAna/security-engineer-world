---
sidebar_position: 5
title: "Desafios ⭐⭐⭐⭐⭐ — Nível 5 (21 desafios)"
sidebar_label: "🏆  ⭐⭐⭐⭐⭐ Nível 5"
description: Os 21 desafios de cinco estrelas do Juice Shop — os mais difíceis antes do nível máximo — cada um com objetivo, conceito em linguagem simples e caminho de resolução
---

# Desafios ⭐⭐⭐⭐⭐ — Nível 5

:::note Como ler este guia
Território avançado: RCE, desserialização, typosquatting, supply chain. Alguns desafios exigem estudo adicional — apontei o caminho; o [companion guide](https://pwning.owasp-juice.shop/) tem o payload exato quando o espaço aqui não basta.
:::

## Unsigned JWT

**O que é:** forjar um JWT **sem assinatura** — o algoritmo `none`.

**Vocabulário:** **alg:none** = JWT com header `"alg":"none"` e assinatura vazia — a biblioteca vulnerável aceita e pula a verificação.

**Como resolver:** pegue seu JWT (sessionStorage), decodifique, monte `{"alg":"none"}` + payload com role admin + assinatura vazia `header.payload.` → use o token forjado num request a área protegida. O servidor que não impõe `alg` esperado aceita. (Aquecimento para o Forged Signed JWT do ⭐⭐⭐⭐⭐⭐.)

## Two Factor Authentication

**O que é:** burlar o 2FA de uma conta que o tem habilitado.

**Vocabulário:** **2FA/TOTP** = segundo fator (código de 6 dígitos gerado por app) — só é forte se o servidor **exigir** a verificação.

**Como resolver:** a conta do Wurst-Brot (wurstbrot) tem 2FA — mas o endpoint de login 2FA pode ser chamado de forma incompleta ou o token é previsível. Tente o login normal → ele pede o código → mande o request de verificação com body manipulado/vazio, ou use SQLi na query do login 2FA. A falha: 2FA implementado mas não obrigatório de verdade.

## Reset Bjoern's Password / Reset Morty's Password / Change Bender's Password

**O que é:** resets via forgot-password OSINT de nível hard — as respostas exigem investigar contas/personas do universo Juice Shop (reviews antigos, fotos, posts).

**Como resolver:** mesmo fluxo (`/#/forgot-password` → pergunta → resposta), mas as respostas estão enterradas fundo: Morty → resposta em seus reviews espalhados; Bjoern → email interno `bjoern@juice-sh.op` responde algo ligado ao gato/OWASP; Change Bender's → mude a senha sem saber a atual via o endpoint de change-password sem verificação da senha antiga.

## Passkey Hijack / Passkey Bypass

**O que é:** subverter a autenticação por **passkey** (WebAuthn) — o desafio mais moderno do app.

**Vocabulário:** **passkey/WebAuthn** = login sem senha via chave criptográfica no dispositivo. Seguro se implementado direito — aqui, a configuração permite registrar/abusar chaves alheias.

**Como resolver:** na área de passkeys do perfil, o endpoint de registro/verificação aceita parâmetros manipulados — registre sua passkey na conta de outro (hijack) ou autentique sem a cerimônia correta (bypass). Observe os requests WebAuthn no Burp.

## Extra Language

**O que é:** carregar um **idioma escondido** que o app não oferece oficialmente.

**Como resolver:** os arquivos de idioma ficam em `assets/i18n/` — chute um código de idioma existente mas não listado (ex.: `?lang=tlh` Klingon, ou acesse o JSON de tradução extra `/assets/i18n/…json`). O app carrega → resolvido.

## Cross-Site Imaging

**O que é:** usar imagens do Juice Shop em outro site — **hotlinking** como vetor.

**Como resolver:** hospede/referencie as fotos da loja numa página de origem externa — a app serve imagens com permissividade. Demonstre a imagem carregando a partir de origem diferente.

## Blockchain Hype

**O que é:** encontrar o "banco de dados" (baleia) escondido atrás do hype blockchain.

**Como resolver:** a página NFT/Web3 tem referências a uma base on-chain — a resposta real é um endpoint/arquivo da "blockchain" de mentira do app. Explore os requests da página NFT e a api web3 — o "DB" responde num path tipo `/rest/web3/…` ou `/api/…` com a chave/valor esperada.

## Email Leak

**O que é:** obter e-mails internos — o vazamento está numa resposta de API com dados além do necessário.

**Como resolver:** inspect as respostas JSON em endpoints de perfil/review/admin — alguma devolve campos `email` de usuários sem filtrar. (Mesma falha do Password Hash Leak: serialização completa do modelo.)

## Leaked API Key

**O que é:** achar a **API key** exposta do app.

**Como resolver:** chaves vazam em código cliente: grep no `main.js`/bundle por `apiKey`, `key`, `token` — ou em respostas de endpoints de integração. A chave está lá esperando ser usada.

## Retrieve Blueprint

**O que é:** roubar o **blueprint** (design/propriedade intelectual) da empresa.

**Como resolver:** o blueprint é um arquivo servido em path esquecido — recon na `/ftp/`/`/assets/` ou referências no bundle. Caminho conhecido das versões atuais: o arquivo está em `/assets/public/images/products/` ou rota dedicada — procure por `blueprint` no código-fonte do frontend.

## Leaked Access Logs

**O que é:** logs de acesso vazados — versão mais profunda do Access Log: copiar os logs para a própria pasta pública.

**Como resolver:** o desafio envolve fazer o servidor **servir os logs** por path público — explorando o suporte/logs ou path traversal no nome de arquivo. Observe onde o app guarda `support/logs` e se há parâmetro de arquivo que você controla.

## Local File Read

**O que é:** ler arquivo arbitrário do servidor (LFI — Local File Inclusion).

**Como resolver:** um endpoint aceita nome/caminho de arquivo do cliente (assets, uploads, download) — path traversal `../../../../etc/passwd` nele. Candidatos: endpoints de assets/uploads que montam caminho com input.

## Frontend Typosquatting / Legacy Typosquatting / Supply Chain Attack / Vulnerable Library

**O que é:** a família **supply chain** — a loja foi vítima de pacotes com nome trocado.

**Como resolver:**
- **Typosquatting (front/legacy):** identifique no `package.json.bak`/`bower.json`/bundle o pacote com nome quase-correto → informe pela página de contato o nome exato da lib maliciosa
- **Vulnerable Library:** informe a biblioteca com CVE conhecido usada pelo app (achada nas dependências)
- **Supply Chain Attack:** o passo além — a lib maliciosa existe em produção; relatar a execução/comprometimento observável (seguir o rastro do typosquat)

## Blocked RCE DoS / Memory Bomb / Successful RCE DoS (⭐⭐⭐⭐⭐⭐)

**O que é:** **desserialização insegura** — enviar objeto serializado malicioso que vira código no servidor.

**Vocabulário:** **insecure deserialization** = o servidor `eval`/carrega objeto vindo do cliente — JavaScript/Node com `serialize-javascript` é o vetor clássico: função serializada executa.

**Como resolver:**
- O endpoint de desserialização (o app aceita objeto serializado, ex.: no swag/deluxe flow ou feature específica) recebe um payload tipo `{"rce":"_$$ND_FUNC$$_function(){...}()"}` que executa no Node — variants fazem o processo dormir (DoS) ou inflar memória (Memory Bomb)
- O payload exato depende da versão — companion guide lista. Expectativa: o app "congela"/reinicia → desafio conta

## XXE DoS

**O que é:** derrubar o servidor com XML — *Billion Laughs* (entidades recursivas que explodem memória).

**Como resolver:** no endpoint que aceita XML (B2B `/b2b/v2`), envie o clássico billion laughs: entidades `&lol9;` expandindo exponencialmente → memória do processo explode → DoS. ⚠️ Derruba o container de verdade — `docker restart juice-shop` depois.

## NoSQL Exfiltration

**O que é:** extrair dados via NoSQL injection — escalação do NoSQL Manipulation.

**Como resolver:** injetar operadores/`$where` no endpoint de reviews para despejar dados além do esperado — exfiltração campo a campo ou em massa conforme o endpoint permite.

## O que anotar depois

- [ ] `alg:none` e confusão de algoritmo — por que servidor deve impor o `alg` esperado
- [ ] Passkey/WebAuthn: a cerimônia é criptograficamente forte — a falha está na **implementação**
- [ ] Insecure deserialization: objeto do cliente vira código — a regra "nunca deserialize input não confiável"
- [ ] Billion Laughs — por que parsers XML precisam desligar entidades externas por padrão

## Referências oficiais

- [Pwning the Juice Shop — soluções](https://pwning.owasp-juice.shop/companion-guide/latest/appendix/solutions.html)
- [OWASP — Insecure Deserialization](https://owasp.org/www-community/vulnerabilities/Deserialization_of_untrusted_data)
- [PortSwigger — JWT attacks](https://portswigger.net/web-security/jwt) · [WebAuthn](https://webauthn.guide/)
- [Billion Laughs attack](https://en.wikipedia.org/wiki/Billion_laughs_attack)
