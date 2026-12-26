---
sidebar_position: 6
title: "Unrestricted Upload of File with Dangerous Type and XSS"
sidebar_label: 📤  Upload e XSS
description: "Unrestricted file upload (CWE-434) combinado com XSS (CWE-79) — vulnerabilidades em cadeia, upload de HTML executando script no navegador, correções em ASP.NET Core (RequestSizeLimit + allowlist), validação por magic bytes e mitigação estrutural de XSS"
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Unrestricted Upload of File with Dangerous Type and XSS

:::info Base do Foundation e do módulo
Este tema junta duas threads já cobertas: a **validação de entradas** de [Improper Input Validation and SQL Injection](/docs/trained/vulnerabilidades/improper-input-validation-and-sql-injection) e o **XSS** praticado na [Missão 03 — DOM XSS](/docs/laboratorio/exercicios/missao-03-dom-xss) do laboratório — e o roubo de cookie via XSS conversa direto com as flags da página de [Improper Access Control](/docs/trained/vulnerabilidades/improper-access-control). Aqui o foco é a **cadeia**: uma vulnerabilidade abre a porta, outra executa o dano.
:::

## O que é Unrestricted File Upload

**Unrestricted Upload of File with Dangerous Type** (CWE-434) é a falha em que a aplicação aceita o envio de arquivos **sem validar tipo, tamanho ou conteúdo** — e depois os disponibiliza para download ou execução.

O ensinamento central da aula: **vulnerabilidades raramente atuam isoladas**. Um upload sem restrição é a *porta de entrada*; o que entra por ela (script, executável, malware) é a *exploração*. Upload mal implementado + arquivo executável pelo navegador = **XSS entregue como feature**.

## Onde aparece nos catálogos

| Catálogo | Entrada | Foco |
|---|---|---|
| **MITRE CWE** | **CWE-434 — Unrestricted Upload of File with Dangerous Type** | A fraqueza-mãe: upload sem controle de tipo/conteúdo |
| **MITRE CWE** | **CWE-79 — Cross-site Scripting** | A consequência demonstrada: script injetado executa no navegador da vítima |
| **MITRE CWE** | **CWE-400 — Uncontrolled Resource Consumption** | Sem limite de tamanho: uploads gigantes esgotam disco/banda |
| **OWASP Top 10 Web (2021)** | **A03 — Injection** | XSS vive na família Injection — entrada tratada como código |

:::tip XSS via upload é stored XSS
O arquivo malicioso fica **hospedado no próprio servidor** e é servido a qualquer usuário que o acesse — não depende de enganar a vítima com link. É a variante mais persistente do XSS.
:::

## Cenário prático controlado

Laboratório com funcionalidade de upload de arquivos:

1. **Upload de imagem** — comportamento esperado, arquivo salvo e acessível;
2. **Upload de `.html` com script** — o arquivo é aceito e, ao ser acessado, o navegador **executa o JavaScript** (o `alert()` canônico das docs OWASP). A aplicação virou hospedeira de conteúdo ativo malicioso.

| Falha identificada | O que permite |
|---|---|
| Sem restrição de **tipo** (extensão/MIME) | Qualquer arquivo entra — `.html`, `.svg`, executáveis |
| Sem limite de **tamanho** | Consumo de disco/banda — DoS por recursos (CWE-400) |
| Arquivo **executável/servido** sem checagem | Script roda no navegador de quem acessa — XSS |
| Backend **não valida** nada | A porta de entrada fica aberta para a cadeia inteira |

A partir daí o vetor se expande: **XSS** (roubo de cookie/token — ver [Access Control](/docs/trained/vulnerabilidades/improper-access-control) sobre `HttpOnly`), **interfaces falsas** (phishing via iframe simulando a aplicação), **ações em nome do usuário** e, dependendo do tipo aceito e de onde o arquivo cai, até **execução remota de código (RCE)**.

## Análise de código — inseguro × seguro

<Tabs>
  <TabItem value="insecure" label="❌ Inseguro" default>

```csharp title="Padrão vulnerável — aceita tudo, salva e serve"
[HttpPost("upload")]
public IActionResult Upload_unsecure(IFormFile file) {
    var path = Path.Combine("wwwroot/uploads", file.FileName);
    using var stream = System.IO.File.Create(path);
    file.CopyTo(stream);
    return Ok($"/uploads/{file.FileName}"); // servido do mesmo domínio!
}
```

Sem limite de tamanho, sem checagem de tipo, arquivo vai direto para pasta pública — um `.html` enviado passa a ser servido **como página da própria aplicação**.

  </TabItem>
  <TabItem value="secure" label="✅ Seguro">

```csharp title="Correção — limite + allowlist de extensão (ASP.NET Core)"
private static readonly HashSet<string> Allowed = [".jpg", ".png"];

[HttpPost("upload")]
[RequestSizeLimit(1024 * 1024)] // 1 MB por requisição
public IActionResult Upload_secure(IFormFile file) {
    if (file is null || file.Length == 0) return BadRequest();
    var ext = Path.GetExtension(file.FileName).ToLowerInvariant();
    if (!Allowed.Contains(ext)) return Unauthorized();
    // ... salvar em storage segregado, servir com headers de bloqueio
    return Ok();
}
```

E o limite **global** no `Program.cs`, para todo endpoint:

```csharp
builder.WebHost.ConfigureKestrel(o =>
    o.Limits.MaxRequestBodySize = 1024 * 1024);
```

  </TabItem>
</Tabs>

## Por que extensão não basta — defesa em profundidade

| Camada | O que faz | Limite |
|---|---|---|
| **Extensão/allowlist** | Barra `.html`, `.exe`, `.svg` | Trivial burlar renomeando o arquivo |
| **Magic bytes / MIME sniffing** | Lê a assinatura real do conteúdo (`FF D8` = JPEG) | Verifica o que o arquivo **é**, não o que diz ser |
| **Sandbox / inspeção** | Isola e analisa o arquivo antes de processar | Camada mais forte — antivírus, content scanning |

E para quebrar a cadeia com o XSS mesmo se algo escapar:

- **Nunca servir uploads do mesmo domínio** da aplicação — domínio/CDN segregado impede que o script rode no contexto (e nos cookies) da app;
- **`X-Content-Type-Options: nosniff`** — o navegador não "adivinha" o tipo e não executa `.txt` como HTML;
- **`Content-Disposition: attachment`** — força download em vez de renderizar.

## Boas práticas e recomendações

- **Nunca executar nem servir como conteúdo ativo** o que o usuário enviou;
- Validar **no servidor**: extensão (allowlist) + magic bytes + tamanho — cliente nunca é garantia;
- Limitar **tamanho por requisição e globalmente** (RequestSizeLimit + Kestrel);
- **Escapar e sanitizar** qualquer dado renderizado — regra geral anti-XSS;
- Bibliotecas especializadas de upload/scanning **automatizam** parte das validações;
- Tratar upload como **input hostil** — mesmo princípio do [Input Validation](/docs/trained/vulnerabilidades/improper-input-validation-and-sql-injection).

### Checklist rápido contra file upload perigoso

- [ ] Allowlist de tipos (extensão **e** magic bytes), não denylist?
- [ ] Limite de tamanho por endpoint e global?
- [ ] Arquivos servidos de domínio/storage segregado — nunca como página da app?
- [ ] `nosniff` + `Content-Disposition` nas respostas de download?
- [ ] Nada do que foi enviado é executado (navegador ou servidor)?
- [ ] Inspeção/sandbox para arquivos de maior risco?

## O que anotar depois

- [ ] CWE-434 × CWE-79 × CWE-400 — a cadeia upload → XSS → consumo de recursos
- [ ] Por que upload de `.html` é stored XSS — hospedado e servido pela própria app
- [ ] Extensão ≠ conteúdo — magic bytes e sandbox como camadas reais
- [ ] Domínio segregado + `nosniff` + `attachment` quebram a execução do XSS
- [ ] XSS via upload: roubo de cookie (conexão com `HttpOnly` do Access Control), phishing por iframe, ações em nome do usuário
- [ ] "A segurança não está só no código funcional — está no controle do que é permitido e como é tratado"

## Referências oficiais

- [MITRE CWE-434 — Unrestricted Upload of File with Dangerous Type](https://cwe.mitre.org/data/definitions/434.html) — a fraqueza-mãe do upload irrestrito
- [MITRE CWE-79 — Cross-site Scripting](https://cwe.mitre.org/data/definitions/79.html) — a consequência executada no navegador
- [MITRE CWE-400 — Uncontrolled Resource Consumption](https://cwe.mitre.org/data/definitions/400.html) — upload sem limite de tamanho
- [OWASP Cheat Sheet — File Upload](https://cheatsheetseries.owasp.org/cheatsheets/File_Upload_Cheat_Sheet.html) — validações e proteções de upload
- [OWASP Cheat Sheet — XSS Prevention](https://cheatsheetseries.owasp.org/cheatsheets/Cross_Site_Scripting_Prevention_Cheat_Sheet.html) — sanitização e escape de saída
- [OWASP Top 10 — A03:2021 Injection](https://owasp.org/Top10/A03_2021-Injection/) — a família Injection
- [Microsoft Learn — File uploads no ASP.NET Core](https://learn.microsoft.com/aspnet/core/mvc/models/file-uploads) — RequestSizeLimit, limites do Kestrel e boas práticas
