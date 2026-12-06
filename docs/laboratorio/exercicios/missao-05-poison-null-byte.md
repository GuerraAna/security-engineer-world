---
sidebar_position: 5
title: "Missão 05 — Poison Null Byte: enganando o filtro"
sidebar_label: "🎯  Missão 05 · Null Byte"
description: Quinto exercício do lab — bypassar o filtro de extensão da pasta /ftp/ injetando %2500 (null byte) na URL e baixar arquivos bloqueados (CWE-626, validação por string × sistema de arquivos) — dois desafios com uma técnica
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Missão 05 — Poison Null Byte: enganando o filtro

:::note Origem do conteúdo
Exercício prático — o filtro "só .md e .pdf" da Missão 04 existia, era código funcionando, e ainda assim caiu. A lição: **validação baseada em string é frágil** quando camadas diferentes interpretam o mesmo input de jeitos diferentes.
:::

## Objetivo

Baixar os arquivos bloqueados da pasta `/ftp/` (`package.json.bak`, `eastere.gg`) contornando o filtro de extensão com um **byte nulo** na URL.

**Conceitos envolvidos:** Poison Null Byte ([CWE-626](https://cwe.mitre.org/data/definitions/626.html)), divergência de interpretação entre camadas, double URL-encoding (`%25`), bypass de filtro por extensão.

## O que existia de defesa

A Missão 04 mostrou: `GET /ftp/package.json.bak` → `403` *"only .md and .pdf files are allowed"*. O servidor tinha um filtro — algo como:

```ts title="O filtro — validação por terminação de string"
if (!file.endsWith('.md') && !file.endsWith('.pdf')) {
  return res.status(403).send('only .md and .pdf files are allowed');
}
```

Existe — só que **confere a string da URL, não o arquivo que será aberto**.

## O truque, passo a passo

### 1. A aritmética do encoding

`%25` é a codificação URL do próprio caractere `%`. Então:

```text
GET /ftp/package.json.bak%2500.md
                          ↑
       o servidor decodifica %25 → %
       a string vira: package.json.bak%00.md
```

Você **contrabandeou um `%00`** — o *null byte* — para dentro da string, na posição que quis.

### 2. Cada camada lê uma coisa diferente

```text
URL enviada:      /ftp/package.json.bak%2500.md

Filtro lê:        "package.json.bak%00.md"
                  → termina em ".md"? SIM ✓ passa

Filesystem lê:    "package.json.bak" + NULO + ".md"
                  → null byte = FIM da string → abre  package.json.bak
```

O filtro disse "ok, é markdown". O disco abriu o `.bak`. **Duas camadas, duas verdades** — e é nesse gap que o ataque mora.

### 3. Os requests

```text
http://localhost:3000/ftp/package.json.bak%2500.md   → baixa o .bak  ✓
http://localhost:3000/ftp/eastere.gg%2500.md         → baixa o .gg   ✓
```

### 4. Resultado

- **`package.json.bak`** baixado → desafio **Forgotten Developer Backup** ✓ (backup de dependências esquecido em produção — mais um finding: `.bak` em webroot)
- **`eastere.gg`** baixado → desafio **Easter Egg** ✓

:::tip O ovo dentro do ovo
O conteúdo do `eastere.gg` é Base64. Decodificando (`base64 -d`), vira uma URL escondida: `/the/devs/are/so/funny/they/hid/an/easter/egg/within/the/easter/egg` — acesse-a e resolve o **Nested Easter Egg**, outro desafio. Trilha de pistas dentro de trilha.
:::

## Por que é uma classe de bug importante

O null byte é só a forma clássica do padrão: **duas camadas interpretam o mesmo input diferente**. Aparece em:

| Onde | O par de interpretações |
|---|---|
| Path traversal | URL normaliza `../` diferente do filesystem |
| WAF bypass | WAF vê payload ofuscado, app decodifica |
| Upload de arquivo | Extensão verificada no nome × MIME × conteúdo real |
| HTTP request smuggling | Proxy e backend discordam de onde o request termina |

<Tabs>
  <TabItem value="exploracao" label="🔬 Exploração — variações" default>

```text title="Outras formas de null byte para testar"
%00            ← null byte direto (alguns servidores bloqueiam na URL)
%2500          ← double-encoded, passa por um decode (usado aqui)
..%00/         ← null byte em tentativa de path traversal
```

Teste também os arquivos de `/ftp/quarantine/` — a subpasta guarda mais desafios e mais arquivos protegidos pelo mesmo filtro.

  </TabItem>
  <TabItem value="defesa" label="🛡️ Defesa — como corrige">

- Validar **o path resolvido** (após todos os decodes), nunca a string crua
- **Allowlist de arquivos permitidos** > filtro de extensão — e arquivos sensíveis nem deveriam estar no webroot (vide Missão 04)
- Rejeitar `%00`/bytes de controle no input — servidor bem configurado já retorna 400

```ts title="✅ Valide o caminho resolvido, não a string do request"
const safe = path.resolve(FTP_DIR, filename);      // resolve %00, ../, encoding
if (!safe.startsWith(FTP_DIR + path.sep)) return res.sendStatus(403);
if (!ALLOWED.has(safe)) return res.sendStatus(403); // allowlist de ARQUIVOS
```

  </TabItem>
</Tabs>

## Conexão com a trilha

- É a continuação direta da Missão 04: o diretório exposto **+** o filtro frágil = duas falhas empilhadas numa pasta
- Divergência de interpretação entre camadas é tema central em [testes de penetração](/docs/foundation/testes-de-penetracao/pentest) — scanners raramente acham sozinhos
- A defesa mora em código, mas a **exposição** mora em configuração — cobre os dois mundos da [análise de vulnerabilidades](/docs/foundation/politicas-e-praticas-de-seguranca/analise-de-vulnerabilidades-em-aplicacoes)

## O que anotar depois

- [ ] `%25` decodifica para `%` — por isso `%2500` vira `%00` (double encoding)
- [ ] Null byte = terminador de string em C — e por que filesystems respeitam
- [ ] Path traversal (`../`) como primo do null byte — testar `/ftp/../` e `%2e%2e%2f`
- [ ] Onde null bytes aparecem hoje: strings em C/C++, parsing de certificados, logs
- [ ] Allowlist × denylist — por que "proibir o ruim" sempre perde para "permitir só o bom"

## Referências oficiais

- [CWE-626 — Null Byte Interaction Error (Poison Null Byte)](https://cwe.mitre.org/data/definitions/626.html)
- [OWASP — Embedding Null Code](https://owasp.org/www-community/attacks/Embedding_Null_Code)
- [PortSwigger — File path traversal](https://portswigger.net/web-security/file-path-traversal)
- [Pwning the Juice Shop — soluções](https://pwning.owasp-juice.shop/companion-guide/latest/appendix/solutions.html)
