---
sidebar_position: 2
title: "Quiz — 40 Questões"
sidebar_label: "✍️  Quiz — 40 Questões"
description: "Simulado de 40 questões cobrindo o módulo 01 — Vulnerabilidades: CWE×CVE, IDOR, SQL Injection, Business Logic, Access Control, Upload+XSS, CRLF e Mobile Top 10 — com gabarito comentado"
---

# Quiz — 40 Questões

:::note Como usar
40 questões de múltipla escolha cobrindo o **módulo 01 — Vulnerabilidades** do Trained. Responda antes de abrir o gabarito colapsável — as explicações referenciam os conceitos das páginas do módulo.
:::

## CWE × CVE

### 1. Um scanner SAST aponta um achado no código-fonte de uma aplicação interna. Qual identificador esse achado provavelmente carrega?

- a) CVE — porque toda falha recebe um CVE público
- b) CWE — porque código próprio não recebe CVE; o SAST classifica o padrão de fraqueza
- c) CPE — porque identifica o produto afetado
- d) CVSS — porque mede a severidade do achado

<details>
<summary>Gabarito</summary>

**Correta: b** — SAST analisa código proprietário, que não possui CVE público; a ferramenta reporta o padrão de fraqueza (ex.: `CWE-89`, `CWE-79`). CVE é para vulnerabilidades em produtos/bibliotecas de terceiros.

</details>

### 2. Na analogia médica usada na documentação, o CVE corresponde a:

- a) Uma enciclopédia de sintomas e condições
- b) O prontuário com o diagnóstico de um paciente específico
- c) Uma receita de medicamento genérico
- d) Um exame preventivo de rotina

<details>
<summary>Gabarito</summary>

**Correta: b** — CWE é a enciclopédia de fraquezas (padrões de erro); CVE é o prontuário — diagnóstico público e único de uma vulnerabilidade real em um produto, com vendor e versões afetadas.

</details>

### 3. Um SCA alerta sobre o `CVE-2021-44228` em uma dependência do projeto. Qual deve ser a primeira ação na triagem?

- a) Ignorar — dependências transitivas nunca são exploráveis
- b) Procurar o CWE correspondente e corrigir o código-fonte da aplicação
- c) Verificar a aplicabilidade real — se a versão vulnerável é usada em runtime — e então aplicar patch, upgrade ou mitigação
- d) Reescrever a biblioteca vulnerável internamente

<details>
<summary>Gabarito</summary>

**Correta: c** — Em achado de CVE (dependência de terceiro), primeiro verifica-se se a versão vulnerável é realmente alcançável em runtime; depois aplica-se patch/upgrade ou mitigação temporária (WAF, flag de configuração).

</details>

### 4. Qual é a estrutura de um identificador CVE?

- a) `CWE-ANO-NÚMERO`
- b) `CVE-ANO-NÚMERO` — onde o ano indica quando a falha foi atribuída/descoberta
- c) `CVSS-VERSÃO-PRODUTO`
- d) `NVD-SEVERIDADE-VENDOR`

<details>
<summary>Gabarito</summary>

**Correta: b** — Ex.: `CVE-2021-44228`. O registro ainda contém produto afetado (via CPE), descrição técnica, advisories e referências de patch.

</details>

### 5. Um único CVE pode estar associado a mais de um CWE?

- a) Não — a relação entre CWE e CVE é sempre 1:1
- b) Não — CWE e CVE são catálogos concorrentes que não se cruzam
- c) Sim — uma vulnerabilidade real pode combinar múltiplas fraquezas; a relação é N:N
- d) Sim, mas apenas em CVEs publicados antes de 2020

<details>
<summary>Gabarito</summary>

**Correta: c** — Relação muitos-para-muitos: o Log4Shell (`CVE-2021-44228`) se associa a `CWE-20`, `CWE-502`, `CWE-917` e `CWE-400`, enquanto o `CWE-20` aparece em milhares de outros CVEs.

</details>

## Insecure Direct Object References (IDOR)

### 6. Um usuário autenticado acessa `GET /accounts/CA102987` e troca o identificador para `CA102988`, recebendo dados de outro cliente. Qual checagem a aplicação deixou de fazer?

- a) Autenticação — não validou quem é o usuário
- b) Autorização em nível de objeto — não conferiu se aquele usuário tem direito sobre aquela conta específica
- c) Validação de formato do identificador
- d) Criptografia da resposta

<details>
<summary>Gabarito</summary>

**Correta: b** — A autenticação funcionou (o usuário é legítimo); a falha está na segunda pergunta — "você pode acessar *esse* objeto?". É o princípio da autorização completa violado.

</details>

### 7. No OWASP API Security Top 10 (2023), o IDOR corresponde a qual risco?

- a) API3 — Broken Object Property Level Authorization
- b) API1 — Broken Object Level Authorization (BOLA)
- c) API5 — Broken Function Level Authorization
- d) API6 — Unrestricted Access to Sensitive Business Flows

<details>
<summary>Gabarito</summary>

**Correta: b** — BOLA é o nome que a OWASP deu ao IDOR no contexto de APIs — o risco nº 1 do ranking de APIs. No Top 10 web, mora em A01 — Broken Access Control.

</details>

### 8. Trocar identificadores sequenciais por UUIDs corrige a vulnerabilidade de IDOR?

- a) Sim — identificadores imprevisíveis eliminam a falha
- b) Não — dificulta a enumeração, mas não substitui a checagem de autorização no servidor
- c) Sim — UUIDs são criptograficamente seguros e inacessíveis
- d) Não — UUIDs são mais fáceis de enumerar que sequenciais

<details>
<summary>Gabarito</summary>

**Correta: b** — Um id imprevisível que vaza (logs, links compartilhados) continua acessível sem checagem de permissão. Identificador opaco é defesa em profundidade, nunca substituto da validação server-side.

</details>

### 9. Qual CWE descreve a fraqueza técnica por trás do IDOR?

- a) CWE-89 — SQL Injection
- b) CWE-284 — Improper Access Control
- c) CWE-639 — Authorization Bypass Through User-Controlled Key
- d) CWE-20 — Improper Input Validation

<details>
<summary>Gabarito</summary>

**Correta: c** — CWE-639: a autorização é contornável porque a chave do recurso é controlada pelo usuário. Por ser falha de contexto/negócio, scanners automáticos raramente detectam IDOR.

</details>

### 10. Um correntista consegue disparar a ação de auditoria, que deveria ser restrita a auditores — inclusive contra a própria conta. Além do nível de objeto, qual verificação faltou?

- a) Autenticação multifator
- b) Autorização em nível de função (BFLA) — checar o papel necessário para executar a operação
- c) Rate limiting
- d) Validação de formato da requisição

<details>
<summary>Gabarito</summary>

**Correta: b** — Permissões devem ser modeladas por **ação** além de por objeto: visualizar × auditar são capacidades diferentes com papéis diferentes (`account_holder` × `account_audit`). Corresponde à API5:2023 (BFLA).

</details>

## Improper Input Validation e SQL Injection

### 11. Qual é a relação entre CWE-20 e CWE-89?

- a) CWE-20 é a consequência; CWE-89 é a causa raiz
- b) CWE-20 (Improper Input Validation) é a causa raiz; CWE-89 (SQL Injection) é uma das consequências
- c) São sinônimos usados por scanners diferentes
- d) CWE-89 é a versão atualizada do CWE-20

<details>
<summary>Gabarito</summary>

**Correta: b** — Corrigir "o SQL Injection" sem corrigir "a validação de entrada" é tratar o sintoma: a mesma entrada não validada pode alcançar outra query, comando ou parser amanhã.

</details>

### 12. Num campo de busca, inserir um apóstrofe (`'`) gera erro de sintaxe SQL e a resposta devolve o stack trace completo. Além de confirmar a concatenação, qual fraqueza o erro detalhado evidencia?

- a) CWE-400 — Uncontrolled Resource Consumption
- b) CWE-434 — Unrestricted File Upload
- c) CWE-209 — Error Message Containing Sensitive Information
- d) CWE-117 — Improper Output Neutralization for Logs

<details>
<summary>Gabarito</summary>

**Correta: c** — Erros com stack trace, query ou caminhos ensinam o atacante gratuitamente — cada mensagem mapeia tecnologia, estrutura da query e schema. Erros em produção devem ser genéricos, com detalhes só em log interno.

</details>

### 13. Qual técnica elimina SQL Injection ao separar dados de instrução?

- a) Concatenar a entrada aplicando escape manual de caracteres
- b) Prepared statements / queries parametrizadas — o driver envia estrutura e valores separadamente
- c) Denylist de palavras SQL como `SELECT`, `UNION` e `DROP`
- d) Validar a entrada apenas no front-end

<details>
<summary>Gabarito</summary>

**Correta: b** — Com parametrização, o banco trata a entrada como dado literal — um apóstrofe vira só um caractere. ORMs maduros parametrizam por padrão; o risco retorna em *raw query* com interpolação.

</details>

### 14. Um `UNION SELECT` retorna o erro "diferente número de colunas". O que esse erro significa para o atacante?

- a) Que a aplicação é segura — a injeção falhou
- b) Que o comando injetado está sendo processado — basta ajustar o número de colunas até casar com a query original
- c) Que o banco de dados bloqueou operações UNION
- d) Que a tabela pesquisada não existe

<details>
<summary>Gabarito</summary>

**Correta: b** — O erro confirma que o SQL injetado chegou ao engine. Ajustando a contagem de colunas (no laboratório, 5), o atacante passa a controlar o que volta na resposta — incluindo colunas como `salary`.

</details>

### 15. Por que a validação de entrada continua necessária mesmo com prepared statements?

- a) Não é necessária — parametrização resolve todos os casos
- b) Como defesa em profundidade — validar formato, tamanho, tipo e faixa rejeita entradas inválidas antes de tocarem a lógica
- c) Porque prepared statements degradam a performance sem validação
- d) Porque ORMs não suportam queries parametrizadas

<details>
<summary>Gabarito</summary>

**Correta: b** — Parametrização impede que dado vire código; validação garante que o dado faça sentido para o negócio (allowlist de caracteres, tamanho máximo, faixas válidas). São camadas complementares.

</details>

### 16. Na validação de entradas, por que preferir allowlist a denylist?

- a) Porque denylist é mais lenta de executar
- b) Porque allowlist aceita apenas o formato esperado; denylist tenta bloquear o que parece malicioso — e é sempre incompleta
- c) Porque allowlist dispensa validação no servidor
- d) Porque denylist não funciona em APIs

<details>
<summary>Gabarito</summary>

**Correta: b** — É impossível enumerar tudo que é malicioso; é possível definir tudo que é aceitável. Allowlist falha fechada (rejeita o desconhecido), denylist falha aberta (aceita o que não previu).

</details>

## Business Logic Errors

### 17. O que distingue uma falha de lógica de negócio de uma falha técnica?

- a) Falhas de negócio sempre quebram a sintaxe de queries
- b) Nada "quebra" — cada requisição é válida e funcional; a funcionalidade legítima é usada de forma maliciosa
- c) Falhas de negócio existem apenas em APIs públicas
- d) Falhas técnicas nunca causam prejuízo financeiro

<details>
<summary>Gabarito</summary>

**Correta: b** — É a vulnerabilidade do *abuse case*: o sistema executa exatamente o que foi projetado — o problema é que o projetado pode ser abusado (automação, contas fake, incentivos).

</details>

### 18. Por que scanners SAST/DAST raramente detectam business logic errors?

- a) Porque a falha só existe depois do deploy em produção
- b) Porque a falha depende do contexto da regra de negócio — a ferramenta não sabe o que o fluxo "deveria" permitir
- c) Porque não há código-fonte envolvido
- d) Porque scanners só analisam o frontend

<details>
<summary>Gabarito</summary>

**Correta: b** — Scanners procuram padrões técnicos (concatenação, sanitização ausente). Uma falha de negócio exige entender a intenção do fluxo — só threat modeling ou análise humana a enxerga.

</details>

### 19. No laboratório do programa de indicação, qual foi a correção estrutural mais importante?

- a) Aumentar o rate limiting para 100 requisições por minuto
- b) Verificar a identidade **antes** de conceder os pontos — inverter a ordem da concessão de valor
- c) Trocar o código de indicação por UUID
- d) Adicionar CAPTCHA ao formulário

<details>
<summary>Gabarito</summary>

**Correta: b** — Rate limiting só deixa a fraude mais lenta. A correção real foi fazer a conta nascer "pendente de verificação" e creditar valor só após validar a identidade — deny by default nas transições de estado.

</details>

### 20. Um app concede cupom de desconto a cada nova conta criada. Qual premissa de design torna o fluxo vulnerável a abuso?

- a) O cupom tem valor monetário baixo
- b) O valor é concedido no ato da criação, sem verificação de identidade e sem limites de volume/frequência
- c) O formulário usa POST em vez de GET
- d) O app não utiliza cache nas respostas

<details>
<summary>Gabarito</summary>

**Correta: b** — Incentivos são alvo: pontos, cupons e convites assumem automação desde o dia zero. Sem gate de validação e sem rate limiting por usuário/IP/device, um loop simples escala a fraude.

</details>

### 21. Qual é a prevenção primária contra business logic errors?

- a) WAF com o conjunto completo de regras OWASP
- b) Threat modeling no design — modelar abuse cases além de use cases
- c) Testes de carga antes do release
- d) Ofuscação do código-fonte

<details>
<summary>Gabarito</summary>

**Correta: b** — Falhas de negócio nascem no design e são caras de achar depois. As 4 perguntas de Shostack aplicadas à regra de negócio ("quem pode executar?", "quando o valor é concedido?", "o que pode dar errado?") antecipam o abuso.

</details>

## Improper Access Control

### 22. Um app guarda a permissão do usuário em um cookie `view` codificado em Base64, aceito sem verificação. Quais fraquezas combinadas permitem a escalação de privilégio?

- a) CWE-89 + CWE-20
- b) CWE-93 + CWE-113
- c) CWE-315 (dado sensível em claro no cookie) + CWE-345 (servidor aceita o valor sem verificar autenticidade)
- d) CWE-434 + CWE-79

<details>
<summary>Gabarito</summary>

**Correta: c** — Permissão sensível em cookie legível (CWE-315) + aceitação sem verificação de autenticidade (CWE-345). Se acessível via `document.cookie`, soma-se CWE-1004 (cookie sem `HttpOnly`, roubável por XSS).

</details>

### 23. Codificar o valor de um cookie de permissão em Base64 oferece qual proteção?

- a) Confidencialidade — só o servidor consegue decifrar
- b) Integridade — qualquer adulteração é detectada
- c) Nenhuma — Base64 é codificação reversível, não criptografia
- d) Autenticidade — prova que o valor veio do servidor

<details>
<summary>Gabarito</summary>

**Correta: c** — Qualquer um decodifica e recodifica sem chave. Se o valor define permissão, precisa de integridade (assinatura) e/ou confidencialidade (cifragem) aplicadas pelo servidor — "proteção por obscuridade" não é controle.

</details>

### 24. No ASP.NET Core, qual mecanismo protege um cookie com confidencialidade e integridade?

- a) `Convert.ToBase64String`
- b) Data Protection API — `Protect`/`Unprotect`
- c) `Response.Cookies.Append` com `Secure=false`
- d) `Session.Timeout` configurado para 5 minutos

<details>
<summary>Gabarito</summary>

**Correta: b** — `Protect` cifra e assina o valor no servidor; `Unprotect` valida a autenticidade — qualquer adulteração falha na verificação. Sem a chave, não se lê nem se forja o cookie.

</details>

### 25. Qual flag de cookie impede a leitura via `document.cookie`, mitigando o roubo por XSS?

- a) `Secure`
- b) `SameSite`
- c) `HttpOnly`
- d) `Path`

<details>
<summary>Gabarito</summary>

**Correta: c** — `HttpOnly` torna o cookie inacessível a JavaScript (CWE-1004). O trio completo: `HttpOnly` (anti-XSS), `Secure` (só HTTPS) e `SameSite` (anti-CSRF).

</details>

### 26. De qual fonte o servidor deve derivar a permissão de um usuário autenticado?

- a) Do cookie `role` enviado pelo cliente
- b) De um campo hidden do formulário
- c) Do parâmetro `role` na query string
- d) Da sessão ou de claims validadas no servidor

<details>
<summary>Gabarito</summary>

**Correta: d** — Cookie, hidden field e localStorage são storage controlado pelo cliente = input hostil. Autorização real só existe server-side, derivada de sessão/claims assinadas, com deny by default.

</details>

## Unrestricted File Upload e XSS

### 27. Um app aceita upload de arquivo `.html` contendo script e o serve no mesmo domínio da aplicação. Qual é a consequência?

- a) O arquivo é apenas baixado — sem risco real
- b) Stored XSS — o script hospedado no próprio servidor executa no navegador de quem acessa
- c) SQL Injection no banco de arquivos
- d) CRLF Injection nos headers de resposta

<details>
<summary>Gabarito</summary>

**Correta: b** — É a variante mais persistente do XSS: o conteúdo malicioso fica servido pela própria aplicação a qualquer visitante — não depende de enganar a vítima com link. CWE-434 (porta de entrada) → CWE-79 (execução).

</details>

### 28. Por que validar apenas a extensão do arquivo não é suficiente?

- a) Porque extensões são case-sensitive
- b) Porque o atacante pode renomear o arquivo — é preciso verificar os magic bytes, a assinatura real do conteúdo
- c) Porque extensões mudam a cada sistema operacional
- d) Porque arquivos sem extensão são sempre bloqueados

<details>
<summary>Gabarito</summary>

**Correta: b** — Extensão é o que o arquivo *diz ser*; magic bytes (ex.: `FF D8` = JPEG) são o que ele *é*. Camadas: allowlist de extensão → verificação de magic bytes → sandbox/inspeção para alto risco.

</details>

### 29. No ASP.NET Core, quais mecanismos limitam o tamanho de uploads?

- a) Apenas o firewall de rede
- b) `RequestSizeLimit` por endpoint + `MaxRequestBodySize` global no Kestrel
- c) `HttpOnly` + `SameSite` nos cookies
- d) Content-Security-Policy

<details>
<summary>Gabarito</summary>

**Correta: b** — Limite por requisição (atributo `[RequestSizeLimit]`) e limite global (`ConfigureKestrel → Limits.MaxRequestBodySize`). Sem isso, uploads gigantes esgotam disco e banda — CWE-400.

</details>

### 30. Qual combinação quebra a cadeia upload → XSS mesmo se um arquivo malicioso passar pelas validações?

- a) Servir o arquivo no mesmo domínio da aplicação, sem headers
- b) Domínio/storage segregado + `X-Content-Type-Options: nosniff` + `Content-Disposition: attachment`
- c) Comprimir o arquivo e renomeá-lo para `.txt`
- d) Criptografar o banco de dados da aplicação

<details>
<summary>Gabarito</summary>

**Correta: b** — Domínio segregado impede que o script rode no contexto (e nos cookies) da app; `nosniff` impede o navegador de "adivinhar" o tipo; `attachment` força download em vez de renderizar.

</details>

### 31. Além do CWE-434, upload sem limite de tamanho expõe a aplicação a qual outra fraqueza?

- a) CWE-79 — Cross-site Scripting
- b) CWE-400 — Uncontrolled Resource Consumption
- c) CWE-639 — Authorization Bypass
- d) CWE-117 — Log Injection

<details>
<summary>Gabarito</summary>

**Correta: b** — Sem limite de tamanho, uploads gigantes consomem disco e banda até o DoS por recursos. Vulnerabilidades raramente atuam isoladas — o upload irrestrito é a porta de entrada da cadeia.

</details>

## CRLF Injection

### 32. O que é CRLF e por que é perigoso em formatos line-based?

- a) Um algoritmo de criptografia fraco que deve ser substituído
- b) Carriage Return + Line Feed — em HTTP, SMTP e logs, a quebra de linha É a estrutura; injetá-la equivale a injetar uma nova linha de estrutura
- c) Um tipo de encoding que corrompe caracteres acentuados
- d) Um header de segurança que protege respostas HTTP

<details>
<summary>Gabarito</summary>

**Correta: b** — `\r\n` marca fim de linha em protocolos e logs. Injetar `%0D%0A` onde não devia permite escrever linhas próprias — header falso, log falso ou uma segunda resposta inteira. Mesmo princípio do `'` em SQL: metacaractere de estrutura.

</details>

### 33. `%0D%0A` injetado em um valor que compõe um header HTTP pode causar:

- a) Apenas erro de encoding na resposta
- b) HTTP Response Splitting (CWE-113) — cookie forjado, XSS, redirecionamento malicioso e cache poisoning
- c) SQL Injection no backend
- d) Session fixation no navegador

<details>
<summary>Gabarito</summary>

**Correta: b** — A quebra de linha divide a resposta em duas: o atacante injeta `Set-Cookie` arbitrário, `Location` forjado ou HTML/script — e a resposta envenenada pode ser cacheada e servida a outros usuários.

</details>

### 34. CRLF em um campo gravado em arquivo de log permite:

- a) Criptografar automaticamente os registros
- b) Log injection/forging (CWE-117) — fabricar eventos falsos, ocultar rastros, floodar ruído e quebrar parsers/SIEM
- c) Melhorar a indexação do SIEM
- d) Compactar os arquivos de log

<details>
<summary>Gabarito</summary>

**Correta: b** — Uma entrada vira duas linhas: a legítima e a forjada. É ferramenta de anti-forense — eventos falsos desviam a análise e linhas fora de formato desestruturam Elasticsearch/Splunk, cegando o monitoramento.

</details>

### 35. Qual é a defesa em camadas recomendada contra CRLF Injection?

- a) Apenas habilitar HTTPS
- b) Sanitizar `\r\n` na entrada + escapar na saída + montar headers via API do framework (nunca concatenação) + CSP como defesa em profundidade
- c) Apenas instalar um WAF
- d) Apenas criptografar os arquivos de log

<details>
<summary>Gabarito</summary>

**Correta: b** — Defesa dupla: rejeitar/escapar `\r` e `\n` na entrada e neutralizar quebras ao escrever em logs/headers. Frameworks HTTP modernos rejeitam CRLF em headers por design; CSP limita o estrago se o splitting injetar script.

</details>

## OWASP Mobile Top 10 (2024)

### 36. Credenciais (senhas, API keys, tokens) hardcoded no código do APK correspondem a qual item do ranking?

- a) M7 — Insufficient Binary Protections
- b) M1 — Improper Credential Usage
- c) M9 — Insecure Data Storage
- d) M3 — Insecure Authentication & Authorization

<details>
<summary>Gabarito</summary>

**Correta: b** — M1 é o caso mais comum de segredo mal guardado: credencial no código-fonte que vaza na descompilação do APK. Correção: keystore/secret vault do SO — nunca hardcoded.

</details>

### 37. Tokens de sessão sequenciais e facilmente previsíveis violam qual item do Mobile Top 10?

- a) M1 — Improper Credential Usage
- b) M10 — Insufficient Cryptography
- c) M3 — Insecure Authentication & Authorization
- d) M8 — Security Misconfiguration

<details>
<summary>Gabarito</summary>

**Correta: c** — Token previsível = autenticação fraca: o atacante forja o próximo token da sequência e assume sessões. Correção: tokens fortes/aleatórios e padrões robustos como OAuth 2.0.

</details>

### 38. Por que "ofuscação não é garantia" no contexto do M7 (Insufficient Binary Protections)?

- a) Porque ofuscação é proibida nas app stores
- b) Porque ofuscação e anti-tampering são barreiras de custo — dificultam, mas não impedem engenharia reversa; segredos não podem depender delas
- c) Porque ofuscação corrompe o binário em runtime
- d) Porque ofuscação só funciona em iOS

<details>
<summary>Gabarito</summary>

**Correta: b** — M7 trata do binário sem proteção contra análise; a defesa (ofuscação + anti-tampering) eleva o custo do ataque, mas um binário suficientemente motivado é sempre reversível — por isso M1 existe como categoria própria.

</details>

### 39. Qual diferença estrutural justifica o mobile ter categorias próprias como M1 e M7?

- a) Apps mobile não utilizam rede
- b) O app roda no dispositivo do usuário (e às vezes do atacante) — tudo que está no binário é potencialmente legível, diferente de uma API que roda no seu servidor
- c) Plataformas mobile não suportam criptografia
- d) As lojas de aplicativos proíbem mecanismos de segurança

<details>
<summary>Gabarito</summary>

**Correta: b** — O app roda em "território hostil": pode ser perdido, rootado, descompilado ou conviver com apps maliciosos. O dono não controla totalmente o ambiente — e a responsabilidade final é do desenvolvedor.

</details>

### 40. Tráfego entre app e servidor sem TLS ou sem validação de certificado expõe a aplicação a qual item do ranking?

- a) M2 — Inadequate Supply Chain Security
- b) M5 — Insecure Communication
- c) M6 — Inadequate Privacy Controls
- d) M4 — Insufficient Input/Output Validation

<details>
<summary>Gabarito</summary>

**Correta: b** — M5 cobre dados em trânsito expostos a interceptação (MITM). Defesa: HTTPS/TLS sempre, certificados válidos e certificate pinning quando cabível.

</details>

## O que anotar depois

- [ ] Refazer o simulado marcando apenas os temas errados para revisão dirigida nas páginas do módulo
- [ ] Associar cada questão ao CWE/catálogo correspondente (CWE-89, CWE-639, CWE-840, CWE-284, CWE-434, CWE-93, Mobile M1–M10)
- [ ] Cruzar os temas com os laboratórios do Juice Shop ([missões 01–10](/docs/laboratorio/exercicios/missao-01-intercept-e-sqli)) para fixar a parte prática

## Referências oficiais

- [MITRE CWE](https://cwe.mitre.org/) · [CVE Program](https://www.cve.org/) · [NVD](https://nvd.nist.gov/)
- [OWASP Top 10 (2021)](https://owasp.org/Top10/) · [OWASP API Security Top 10 (2023)](https://owasp.org/API-Security/) · [OWASP Mobile Top 10](https://owasp.org/www-project-mobile-top-10/)
- [OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org/) — Input Validation, SQL Injection, File Upload, Session Management, Logging e Authorization
- [OWASP MASVS](https://mas.owasp.org/MASVS/) · [OWASP MASTG](https://mas.owasp.org/MASTG/)
