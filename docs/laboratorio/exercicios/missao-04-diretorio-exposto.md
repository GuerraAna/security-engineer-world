---
sidebar_position: 4
title: "Missão 04 — Confidential Document: o diretório esquecido"
sidebar_label: "🎯  Missão 04 · Diretório Exposto"
description: Quarto exercício do lab — encontrar a pasta /ftp/ sem link no site, explorar o directory listing e baixar documentos confidenciais (forced browsing, CWE-548, OWASP A05 Security Misconfiguration) — o primeiro exercício de recon da trilha prática
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Missão 04 — Confidential Document: o diretório esquecido

:::note Origem do conteúdo
Exercício prático — o primeiro de **recon**: até aqui atacamos requests que o app mostrava; agora o alvo é algo que ele **esconde**. Uma pasta que existe no servidor, não tem link nenhum, mas lista seus arquivos para qualquer visitante.
:::

## Objetivo

Encontrar um diretório "confidencial" do Juice Shop chutando caminhos na URL — e baixar um documento interno. De quebra, aprender a metodologia de **descoberta de conteúdo** que abre todo pentest web.

**Conceitos envolvidos:** Forced browsing, directory listing ([CWE-548](https://cwe.mitre.org/data/definitions/548.html)), OWASP Top 10 **A05 — Security Misconfiguration**, sensitive data exposure.

## A ideia em uma frase

**Security by obscurity não é segurança.** A pasta `/ftp/` existe no servidor e não aparece em link nenhum do site — "ninguém vai achar". Achamos. É como um armário de arquivo destrancado no corredor: ninguém te apontou, mas está aberto.

## Passo a passo

### 1. Chute caminhos na URL

No browser, teste nomes de pasta comuns direto no endereço — o primeiro já é o alvo:

```text
http://localhost:3000/ftp/
```

### 2. A listagem é a vulnerabilidade

O servidor responde com um **índice da pasta** — como um explorador de arquivos:

```text
Index of /ftp
├── acquisitions.md      ← documento "confidencial"
├── legal.md             ← documento "confidencial"
├── eastere.gg           ← bloqueado (403)
├── package.json.bak     ← bloqueado (403)
├── quarantine/          ← subpasta com mais arquivos
└── ...
```

**Um servidor bem configurado jamais lista o conteúdo de uma pasta** — a resposta correta seria `403` ou `404`.

### 3. Baixe um documento

Clique em `acquisitions.md` ou `legal.md` → o arquivo abre/baixa → desafio **Confidential Document** resolvido no score board ✓

### 4. A perícia — quem abre e quem bloqueia

- `eastere.gg` e `package.json.bak` retornam `403` com a mensagem *"only .md and .pdf files are allowed"*
- Existe um **filtro por extensão** — e filtro ≠ permissão. É a semente da próxima missão
- No **HTTP history** do Burp: `GET /ftp/` e os downloads — o recon também gera rastro

## Recon de diretórios — o que chutar em sistemas diversos

Ninguém memoriza wordlist — mas o **raciocínio** é sempre o mesmo: "o que esse tipo de sistema esqueceria exposto?". Tabela de partida:

| Categoria | Caminhos para testar |
|---|---|
| **Arquivos/backups** | `/ftp/`, `/backup/`, `/backups/`, `/old/`, `/archive/`, `/files/`, `/uploads/`, `/download/`, `/documents/`, `/tmp/` |
| **Admin/painéis** | `/admin/`, `/administrator/`, `/manage/`, `/console/`, `/dashboard/`, `/cpanel/` |
| **Dev/debug** | `/debug/`, `/test/`, `/dev/`, `/staging/`, `/api/`, `/graphql/`, `/api-docs/` |
| **Monitoramento/info** | `/metrics/`, `/health/`, `/status/`, `/info/`, `/version/` |
| **Arquivos de controle** | `/robots.txt`, `/sitemap.xml`, `/.well-known/security.txt`, `/crossdomain.xml` |
| **Código-fonte vazado** | `/.git/`, `/.svn/`, `/.env`, `/.DS_Store`, `/composer.json`, `/package.json` |
| **WordPress** | `/wp-admin/`, `/wp-login.php`, `/wp-content/uploads/`, `/xmlrpc.php`, `/?author=1` |
| **Spring Boot (Java)** | `/actuator/`, `/actuator/env`, `/actuator/heapdump`, `/actuator/beans` |
| **Apache** | `/server-status/`, `/server-info/` |
| **.NET** | `/elmah.axd`, `/trace.axd` |
| **PHP** | `/phpmyadmin/`, `/phpinfo.php`, `/info.php` |
| **Bancos/admin de dados** | `/phpmyadmin/`, `/adminer.php`, `/pgadmin/` |

:::tip Comece pelos legítimos
`robots.txt` e `sitemap.xml` são **feitos para serem lidos** — e frequentemente listam caminhos "proibidos" que o dono não queria indexados. Todo recon começa por eles.
:::

<Tabs>
  <TabItem value="exploracao" label="🔬 Exploração — automatizando" default>

```bash title="ffuf — brute force de diretórios (wordlist mínima para o lab)"
printf "ftp\nbackup\nadmin\ndocs\nassets\nsupport\nmetrics\napi\n.git\n.env\n" > /tmp/dirs.txt
ffuf -u http://localhost:3000/FUZZ -w /tmp/dirs.txt -mc 200,301,302
```

```bash title="Para labs maiores — wordlist de verdade"
brew install seclists   # ~1GB, a coleção padrão da indústria
ffuf -u http://localhost:3000/FUZZ \
     -w /opt/homebrew/share/seclists/Discovery/Web-Content/common.txt \
     -mc 200,301,302
```

Achado extra: `/ftp/quarantine/` tem mais arquivos — e `/metrics/` também responde (outro desafio do score board).

  </TabItem>
  <TabItem value="defesa" label="🛡️ Defesa — como corrige">

```text title="✅ Deny by default — o servidor só expõe o que precisa"
- Desligar directory listing (Express: remover serve-index / Nginx: autoindex off)
- Arquivos sensíveis fora do webroot — ou atrás de autenticação
- /ftp/ só deveria existir se fosse um serviço deliberado, com ACL
- Filtrar extensão NÃO é autorização — é rate-limit cosmético
```

A falha é de **configuração**, não de código — por isso SAST não pega: quem pega é DAST, scan de configuração (Checkov/IaC) e pentest. Outra prova de que as disciplinas se complementam.

  </TabItem>
</Tabs>

## Conexão com a trilha

- **A05 Security Misconfiguration** — a categoria "configuração errada" do Top 10, diferente de bug no código: ver [OWASP Top 10](https://owasp.org/Top10/A05_2021-Security_Misconfiguration/)
- Conecta com [DAST](/docs/foundation/shift-left/llm-dast-e-iast) — scanners dinâmicos fazem exatamente esse brute force de caminhos
- O filtro de extensão que você viu (`403` nos `.bak`/`.gg`) é o gancho da **Missão 05**: bypassar filtros frágeis

## O que anotar depois

- [ ] Directory listing × 403 por extensão — dois controles diferentes (um faltando, um frágil)
- [ ] `robots.txt` como fonte de recon — por que "proibido de indexar" ≠ "inacessível"
- [ ] Os endpoints "esquecidos" do seu stack: o que `/actuator`, `/elmah` ou `/server-status` expõem em cada tecnologia
- [ ] `.git/` exposto = código-fonte inteiro para download — testar sempre
- [ ] Diferença entre esconder (obscurity) e proteger (autorização real)

## Referências oficiais

- [CWE-548 — Exposure of Information Through Directory Listing](https://cwe.mitre.org/data/definitions/548.html)
- [OWASP Top 10 — A05 Security Misconfiguration](https://owasp.org/Top10/A05_2021-Security_Misconfiguration/)
- [OWASP WSTG — Enumerate Applications (forced browsing)](https://owasp.org/www-project-web-security-testing-guide/stable/4-Web_Application_Security_Testing/02-Configuration_and_Deployment_Management_Testing/04-Review_Old_Backup_and_Unreferenced_Files_for_Sensitive_Information)
- [PortSwigger — Information disclosure](https://portswigger.net/web-security/information-disclosure)
- [ffuf — documentação](https://github.com/ffuf/ffuf) · [SecLists](https://github.com/danielmiessler/SecLists)
- [Pwning the Juice Shop — soluções](https://pwning.owasp-juice.shop/companion-guide/latest/appendix/solutions.html)
