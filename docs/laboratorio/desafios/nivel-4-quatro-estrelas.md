---
sidebar_position: 4
title: "Desafios ⭐⭐⭐⭐ — Nível 4 (26 desafios)"
sidebar_label: "🏆  ⭐⭐⭐⭐ Nível 4"
description: Os 26 desafios de quatro estrelas do Juice Shop — cada um com objetivo, conceito em linguagem simples e caminho de resolução
---

# Desafios ⭐⭐⭐⭐ — Nível 4

:::note Como ler este guia
Nível onde as falhas começam a exigir **encadeamento** — duas técnicas juntas ou uma camada a mais de raciocínio. ✅ = missão completa em [Exercícios](/docs/laboratorio/exercicios/).
:::

## ✅ Easter Egg / ✅ Poison Null Byte / ✅ Forgotten Developer Backup / ✅ Misplaced Signature File

Cobertos pela [Missão 04](/docs/laboratorio/exercicios/missao-04-diretorio-exposto) e [Missão 05](/docs/laboratorio/exercicios/missao-05-poison-null-byte) — o diretório `/ftp/` exposto e o bypass de extensão com `%2500` renderam 4 desafios.

## Nested Easter Egg

**O que é:** o arquivo `eastere.gg` que você baixou é **ele mesmo** um puzzle — conteúdo Base64 que decodifica para uma URL secreta.

**Como resolver:**
1. Abra `eastere.gg` — conteúdo é Base64
2. `base64 -d eastere.gg` → revela o path `/the/devs/are/so/funny/they/hid/an/easter/egg/within/the/easter/egg`
3. Acesse `http://localhost:3000` + esse path → resolvido

## Forgotten Sales Backup

**O que é:** outro backup esquecido — `coupons_2013.md.bak` na mesma `/ftp/`.

**Como resolver:** mesmo null byte: `http://localhost:3000/ftp/coupons_2013.md.bak%2500.md` → baixa os cupons antigos → resolvido. (Guarde o conteúdo — cupons são moeda para outros desafios.)

## Access Log

**O que é:** acessar um **arquivo de log** do servidor — logs não deveriam ser públicos.

**Como resolver:** chute o caminho padrão de logs do app: `http://localhost:3000/support/logs/` — a listagem existe (mesmo erro da `/ftp/`); baixe um `.log`. Se mudou de lugar, o ffuf com wordlist acha (`ffuf -u http://localhost:3000/FUZZ -w dirs.txt`).

## Expired Coupon

**O que é:** resgatar um cupom de campanha **expirado**.

**Como resolver:** os cupons de `coupons_2013.md.bak` estão em formato `z85` — decore/decodifique um, intercepte o request de checkout com cupom e troque pelo código antigo. O servidor valida o **formato** mas esqueceu de validar a **data**.

## Allowlist Bypass

**O que é:** forçar redirect para página **fora** da allowlist.

**Como resolver:** o `/redirect?to=` valida destinos por comparação fraca — bypasses clássicos a testar no Repeater:

```text
/redirect?to=https://site-externo.com@allowlisted.com
/redirect?to=https://allowlisted.com.site-externo.com
/redirect?to=https://allowlisted.com%2F@site-externo.com
```

Quando um aceitar → resolvido. Validação de URL por string sempre perde para `new URL()` parseado.

## Steganography

**O que é:** achar dado escondido **dentro de uma imagem** do site.

**Vocabulário:** **esteganografia** = esconder informação dentro de outra (pixels, metadados) — diferente de criptografia (embaralhar).

**Como resolver:** o arquivo suspeito é um `.png`/`.jpg` do app (o bonus content do gato). Ferramentas: `strings`, `exiftool`, ou `zsteg`/`steghide`. O conteúdo escondido é o que resolve.

## Login Cloud Admin

**O que é:** logar como o admin da nuvem — a senha vazou num arquivo de config.

**Como resolver:** o `main.tf` (arquivos IaC da ⭐⭐) ou variáveis de ambiente expostas contêm credenciais cloud — e-mail cloudadmin + senha do arquivo → login normal. IaC com secret inline = senha versionada e distribuída.

## Login Bjoern

**O que é:** logar na conta Gmail do Bjoern — sem trocar senha, sem SQLi, sem hackear Google.

**Como resolver:** Bjoern cadastrou a conta do Juice Shop **com o e-mail do Gmail dele** — e usa login social/SSO ou a conta existe com senha padrão. O caminho oficial: a conta dele existe como `bjoern@gmail.com` no sistema — SQLi mirando esse e-mail (`bjoern@gmail.com'--`) ou o e-mail interno dele. Lição: contas pessoais no ambiente corporativo são superfície. <!-- denylist:allow email — e-mail fictício do Juice Shop -->

## GDPR Data Theft

**O que é:** roubar dados pessoais de outro usuário **sem injection** — a API de exportação GDPR é o caminho.

**Como resolver:** o endpoint de exportação de dados (`/rest/user/data-export` ou similar, usado pela página de privacidade) aceita parâmetro de e-mail/id — peça os dados de **outro** e-mail no Repeater. Mesma falha do IDOR: exporta o que o cliente pedir.

## Ephemeral Accountant

**O que é:** logar como a contadora **inexistente** `acc0unt4nt@juice-sh.op` — sem registrar.

**Como resolver:** SQLi UNION no login — criar o usuário "na resposta" da query:

```json
{"email":"' UNION SELECT * FROM (SELECT 15) AS acc0unt4nt JOIN (SELECT 'acc0unt4nt@juice-sh.op')... --","password":"x"}
```

Varia pela versão — a ideia: o `UNION SELECT` fabrica uma linha de usuário que nunca existiu no banco. Consulte o companion guide para o payload exato da sua versão.

## Christmas Special

**O que é:** pedir a **oferta de Natal de 2014** — produto deletado que continua no banco.

**Como resolver:** SQLi UNION na busca de produtos para listar itens com `deletedAt` preenchido — `qwert')) UNION SELECT id, name, description, price, image, deletedAt, 7, 8, 9 FROM Products--` → ache o produto natalino → adicione-o à cesta pelo `POST /api/BasketItems` (o ID dele não aparece na vitrine) → checkout.

## NoSQL DoS / NoSQL Manipulation

**O que é:** injeção em **NoSQL** (reviews usam Mongo-like) — operadores especiais no JSON.

**Vocabulário:** **NoSQL injection** = em vez de `' OR 1=1`, operadores tipo `{$gt: ""}` (greater than = sempre verdadeiro) ou `$where` com JavaScript.

**Como resolver:**
- **Manipulation:** `PUT /rest/products/reviews` com body contendo `$where` ou id de review de outro — atualiza reviews em massa
- **DoS:** injetar `"$where": "sleep(2000)"` ou query que trava o worker — ⚠️ pode derrubar o container (reinicie com `docker restart juice-shop`)

## HTTP-Header XSS

**O que é:** XSS persistente injetado por um **header HTTP** (não por campo do body).

**Como resolver:** a página de "last login IP" guarda seu IP — que vem do header `X-Forwarded-For`. No login POST, adicione `X-Forwarded-For: <iframe src="javascript:alert('xss')">` → o "IP" gravado é seu payload → executa ao exibir. Headers são input também.

## CSP Bypass

**O que é:** burlar a **Content Security Policy** de uma página legada e executar `<script>alert('xss')</script>`.

**Vocabulário:** **CSP** = header que limita de onde scripts podem vir — segunda camada de defesa do XSS.

**Como resolver:** a página legada tem CSP permissiva (ex.: `script-src 'unsafe-inline'` parcial ou domínio aberto). Payload aproveita a brecha — o desafio está na página de perfil/upload antiga. Estude a CSP no response header antes de montar o payload.

## Server-side XSS Protection

**O que é:** XSS persistente passando por **sanitização no servidor** (não no cliente como o ⭐⭐⭐).

**Como resolver:** o servidor sanitiza o campo — bypasses comuns: quebrar o parser com HTML malformado, encoding misto, ou campo alternativo que não passa pelo sanitizador (ex.: `captcha`/`UserId` forjado ou unicode). O objetivo: `<iframe src="javascript:alert('xss')">` sobreviver ao filtro e executar na visualização admin.

## Reset Uvogin's Password / Reset Bender's Password

**O que é:** resetar senha via forgot-password com resposta original — OSINT aprofundado.

**Como resolver:** Uvogin → resposta ligada a fã clube Star Wars/filme favorito dele, encontrada nos reviews/posts; Bender → resposta sobre a empresa Stop'n'Drop dele (nos dados dele/imagens). Fluxo: `/#/forgot-password` → e-mail → pergunta → resposta OSINT.

## Leaked Unsafe Product

**O que é:** achar um produto **retirado do ar** por ser perigoso e informar os ingredientes perigosos.

**Como resolver:** produto deletado (`deletedAt`) listável via SQLi UNION — mesmo truque do Christmas Special → ache o produto removido por segurança → envie os ingredientes perigosos pela página de contato.

## Legacy Typosquatting

**O que é:** informar sobre um **typosquat** do qual a loja foi vítima no passado.

**Vocabulário:** **typosquatting** = pacote com nome quase igual ao legítimo (`epxress` em vez de `express`) — supply chain attack por digitação.

**Como resolver:** no `package.json.bak` / histórico de dependências, um pacote tem nome quase-correto (a lib conhecida de debug/epf). Informe o nome exato pela página de contato.

## O que anotar depois

- [ ] UNION injection exige descobrir o **número de colunas** — por que `ORDER BY n--` ajuda
- [ ] NoSQL injection: `{$gt:""}`, `$where` — diferente de SQL mas mesma alma
- [ ] XSS via header (`X-Forwarded-For`) — qualquer valor refletido/armazenado é vetor
- [ ] CSP é camada — bypassada por permissividade, não substitui sanitização

## Referências oficiais

- [Pwning the Juice Shop — soluções](https://pwning.owasp-juice.shop/companion-guide/latest/appendix/solutions.html)
- [PortSwigger — File path traversal](https://portswigger.net/web-security/file-path-traversal) · [CSP](https://portswigger.net/web-security/cross-site-scripting/content-security-policy)
- [OWASP — XXE](https://owasp.org/www-community/vulnerabilities/XML_External_Entity_(XXE)_Processing)
