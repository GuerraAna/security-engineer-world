---
sidebar_position: 2
title: "Quiz — 40 Questões"
sidebar_label: "✍️  Quiz — 40 Questões"
description: "Simulado de 40 questões cobrindo o módulo 02 — Segurança no Front-End: CSRF, authentication bypass, session fixation, dados em trânsito (TLS), cookies e local storage, enumeração e ofuscação — com gabarito comentado"
---

# Quiz — 40 Questões

:::note Como usar
40 questões de múltipla escolha cobrindo o **módulo 02 — Segurança no Front-End** do Trained. Responda antes de abrir o gabarito colapsável — as explicações referenciam os conceitos das páginas do módulo.
:::

## CSRF

### 1. Por que um site malicioso consegue fazer o navegador da vítima enviar um request autenticado para uma aplicação onde ela está logada?

- a) Porque o atacante sempre rouba a senha da vítima antes do ataque
- b) Porque o navegador anexa o cookie de sessão automaticamente em requests para aquele domínio — e o servidor não distingue "o usuário clicou" de "outro site submeteu"
- c) Porque cookies de sessão são enviados apenas em texto claro
- d) Porque o certificado TLS da aplicação foi comprometido

<details>
<summary>Gabarito</summary>

**Correta: b** — O mecanismo central do CSRF (CWE-352): anexar cookies ao request do domínio é o comportamento padrão do navegador. Sem verificação de origem/token, o servidor trata o request forjado como legítimo e executa a ação em nome da vítima.

</details>

### 2. Qual CWE cataloga a vulnerabilidade CSRF?

- a) CWE-319 — Cleartext Transmission
- b) CWE-352 — Cross-Site Request Forgery
- c) CWE-384 — Session Fixation
- d) CWE-922 — Insecure Storage

<details>
<summary>Gabarito</summary>

**Correta: b** — CWE-352 é a ausência de verificação suficiente da origem do request. CWE-319 é dado em trânsito sem criptografia; CWE-384 é session fixation; CWE-922 é storage inseguro — todos temas deste módulo, mas de páginas diferentes.

</details>

### 3. No laboratório, a aplicação Flask tinha um "CSRF token" no formulário e ainda assim foi explorada. Quais foram os dois problemas combinados?

- a) Token exposto em texto claro no HTML + não validado de forma robusta no back-end
- b) Cookie sem flag `HttpOnly` + sem flag `Secure`
- c) HTTPS desabilitado + política de CORS aberta
- d) Token randômico por sessão + formulário sem campo hidden

<details>
<summary>Gabarito</summary>

**Correta: a** — O token era fixo e visível no HTML (copiável por qualquer um) e o servidor não verificava de verdade — aceitava o formulário de qualquer origem. A opção d descreve justamente o comportamento *correto* (token por sessão + campo hidden é o padrão do framework).

</details>

### 4. Qual é a abordagem recomendada pela documentação para implementar proteção anti-CSRF?

- a) Gerar os tokens manualmente e armazená-los no `localStorage`
- b) Confiar exclusivamente no cabeçalho `Referer` das requisições
- c) Usar a proteção embutida do framework (ex.: `flask_wtf.CSRFProtect`), que gera token randômico por sessão e valida automaticamente
- d) Renomear as rotas sensíveis com nomes imprevisíveis

<details>
<summary>Gabarito</summary>

**Correta: c** — A regra de ouro: *"a segurança não deve ser manual"*. O framework gera token único e imprevisível por sessão e rejeita requests sem token válido antes de chegar na rota — eliminando token fixo no HTML e check esquecido.

</details>

### 5. Em uma aplicação Flask, qual biblioteca fornece geração e validação automática de tokens CSRF?

- a) `flask-jwt`
- b) `flask-wtf` (via `CSRFProtect`)
- c) `flask-cors`
- d) `flask-login`

<details>
<summary>Gabarito</summary>

**Correta: b** — `from flask_wtf import CSRFProtect` + `CSRFProtect(app)` — o template usa `{{ csrf_token() }}` e todo POST/PUT/DELETE sem token válido retorna 400. Equivalentes: `.NET` (`[ValidateAntiForgeryToken]`), Spring Security (habilitado por padrão), Node (`csurf`), Laravel (automático).

</details>

### 6. Após ativar a proteção do framework, qual é a evidência de que a defesa funcionou quando o `ataque.html` dispara o POST forjado?

- a) O request retorna 200 mas não altera nenhum dado
- b) O request é rejeitado com erro de "token inválido" antes de chegar na rota
- c) O navegador da vítima bloqueia o envio do formulário
- d) O cookie de sessão é removido automaticamente

<details>
<summary>Gabarito</summary>

**Correta: b** — O token copiado do HTML não corresponde ao token da sessão da vítima → `400 Bad Request`. O atacante não consegue capturar nem reutilizar tokens, porque cada sessão tem o seu, gerado de forma randômica e validado no servidor.

</details>

### 7. Qual configuração de token CSRF é INADEQUADA?

- a) Token randômico gerado a cada nova sessão
- b) Token validado no servidor em cada POST sensível
- c) O mesmo token estático compartilhado por todos os usuários da aplicação
- d) Token entregue em campo `hidden` do formulário

<details>
<summary>Gabarito</summary>

**Correta: c** — Um token global é funcionalmente igual ao token fixo do laboratório: o atacante cria uma conta própria, conhece o valor e forja requests em nome de qualquer vítima. As demais opções são exatamente as boas práticas.

</details>

### 8. Por que o ataque CSRF nem sempre exige um clique da vítima?

- a) Porque o navegador bloqueia formulários ocultos automaticamente
- b) Porque JavaScript no `onload` da página maliciosa pode submeter o formulário sem nenhuma interação
- c) Porque o token CSRF se auto-submete
- d) Porque o servidor solicita o formulário diretamente à vítima

<details>
<summary>Gabarito</summary>

**Correta: b** — A variação auto-executável: o form com campos `hidden` é submetido por script assim que a página carrega — abrir o link já basta. Por isso o ataque é silencioso: nada aparece de errado para a vítima.

</details>

### 9. Por que endpoints que alteram estado (transferências, exclusões) não devem aceitar o método GET?

- a) Porque GET exige autenticação mútua via certificado de cliente
- b) Porque GET pode ser disparado automaticamente por tags como `<img>` ou links em páginas de terceiros — virando vetor CSRF sem interação
- c) Porque GET criptografa o corpo da requisição, dificultando o debug
- d) Porque GET consome mais banda que POST

<details>
<summary>Gabarito</summary>

**Correta: b** — `<img src="https://app/transferir?valor=X">` faz o navegador disparar o request — com cookie anexado — só de renderizar a página. GET deve ser safe/idempotent por convenção: mudança de estado vai em POST/PUT/DELETE, protegida por token anti-CSRF.

</details>

### 10. Por que CSRF saiu do OWASP Top 10 em 2021?

- a) Porque a vulnerabilidade deixou de existir na web moderna
- b) Porque frameworks modernos trazem proteção embutida — a falha persiste justamente quando ela existe mas não é ativada/usada
- c) Porque os navegadores passaram a bloquear todos os cookies
- d) Porque foi absorvida pelo item A03 — Injection

<details>
<summary>Gabarito</summary>

**Correta: b** — Em 2017 era A8; saiu em 2021 porque quase ninguém deveria implementar proteção na mão — não porque desapareceu. O cenário do laboratório é exatamente esse: proteção disponível, mas não utilizada.

</details>

### 11. Qual é o papel da flag `SameSite` do cookie na defesa contra CSRF?

- a) Substituir completamente o token anti-CSRF
- b) Impedir que o navegador anexe o cookie em requests cross-site — camada complementar ao token
- c) Criptografar o conteúdo do cookie de sessão
- d) Validar o token CSRF no lado do cliente

<details>
<summary>Gabarito</summary>

**Correta: b** — `SameSite` é defesa nativa do navegador e *complementar*: se o cookie não viaja em requests cross-site, o request forjado chega sem sessão. Mas a defesa principal continua sendo o token por sessão validado no servidor.

</details>

### 12. Além da fraude financeira, qual impacto do CSRF mais complica a investigação forense?

- a) O aumento de falsos positivos no SIEM
- b) A rastreabilidade comprometida — o request forjado carrega o cookie real da vítima e aparece como operação legítima nos logs
- c) A perda de disponibilidade do servidor de aplicação
- d) O vazamento do certificado TLS do servidor

<details>
<summary>Gabarito</summary>

**Correta: b** — Como o request carrega autenticação válida, os registros mostram uma operação "normal" — sem logging estruturado de origem/contexto, a fraude silenciosa não deixa rastro do `ataque.html`. Por isso monitoramento de logs é uma das camadas de defesa.

</details>

## Authentication Bypass

### 13. O que caracteriza um authentication bypass como o demonstrado no módulo?

- a) O atacante descobre a senha de um administrador por brute force
- b) Um recurso que deveria exigir login responde sem verificar se existe uma sessão válida
- c) O token JWT expira antes do tempo esperado
- d) O firewall bloqueia requisições legítimas dos usuários

<details>
<summary>Gabarito</summary>

**Correta: b** — Não é burlar a senha: é não passar pela porta — a rota nunca pergunta "quem é você?". Catalogado como CWE-306 (Missing Authentication for Critical Function) e CWE-862 (Missing Authorization), na família OWASP A01 + A07.

</details>

### 14. No laboratório, qual era a diferença de comportamento entre as rotas `/profile` e `/secrets`?

- a) `/profile` usava HTTPS e `/secrets` usava HTTP
- b) `/profile` verificava `session.user_id` (retornava 403 sem sessão); `/secrets` servia conteúdo sensível a qualquer visitante
- c) `/profile` era pública e `/secrets` exigia autenticação em dois fatores
- d) As duas eram protegidas, mas `/secrets` tinha um bug de SQL Injection

<details>
<summary>Gabarito</summary>

**Correta: b** — Mesma aplicação, padrões diferentes: a rota correta fazia as três perguntas (tem sessão? usuário existe? serve), a vulnerável não fazia nenhuma. Qualquer visitante anônimo lia o conteúdo.

</details>

### 15. Qual é a correção ESTRUTURAL recomendada contra authentication bypass (em vez da correção mínima de replicar o check)?

- a) Copiar o mesmo `if` de verificação manualmente para cada rota nova
- b) Centralizar a guarda em um middleware `requireAuth` aplicado na assinatura das rotas protegidas
- c) Renomear as rotas sensíveis com nomes imprevisíveis
- d) Mover a rota sensível para um servidor separado

<details>
<summary>Gabarito</summary>

**Correta: b** — Um único ponto de verificação: `app.get("/secrets", requireAuth, handler)`. A proteção vira parte da assinatura da rota — a próxima rota criada já nasce coberta. Replicar o check resolve o incidente de hoje, mas o próximo dev que criar `/admin` pode esquecer de novo.

</details>

### 16. O princípio "deny by default" aplicado a rotas significa:

- a) Toda rota é pública, exceto as marcadas individualmente como privadas
- b) Toda rota com dado sensível exige autenticação por padrão — ser pública é a exceção que precisa ser declarada
- c) O firewall nega todo o tráfego externo por padrão
- d) O usuário precisa negar o consentimento de cookies

<details>
<summary>Gabarito</summary>

**Correta: b** — O default seguro inverte a lógica: protegida por padrão, pública por exceção. E complementando: estar autenticado ≠ estar autorizado — depois de "quem é você?" ainda cabe "você pode acessar *isto*?".

</details>

### 17. Falhas de autenticação como a do laboratório raramente nascem de malícia. Qual é a causa mais comum — e qual princípio do tripé já fica comprometido?

- a) Falta de firewall de borda — disponibilidade
- b) Descuido e replicação manual do check (cada rota nova é uma chance de esquecer) — confidencialidade
- c) Criptografia fraca no banco de dados — integridade
- d) Escolha do estilo arquitetural REST — confiabilidade

<details>
<summary>Gabarito</summary>

**Correta: b** — A rota `/secrets` foi criada depois do padrão de validação existir e ninguém aplicou. Sem ponto único de verificação, a consistência depende da memória de quem escreve. No tripé CIA: dado sensível exposto sem controle = confidencialidade comprometida (integridade é a fronteira seguinte, se a rota permitir alterações).

</details>

## Session Fixation

### 18. O que caracteriza a vulnerabilidade de session fixation (CWE-384)?

- a) O atacante rouba o cookie da vítima exclusivamente via XSS
- b) A aplicação aceita um `session ID` sem garantir que ele pertence ao usuário autenticado — qualquer ID válido serve
- c) O servidor regenera o identificador de sessão a cada requisição
- d) O cookie de sessão expira antes do logout do usuário

<details>
<summary>Gabarito</summary>

**Correta: b** — O `session ID` é o crachá que o navegador apresenta a cada request; se a aplicação não emite um crachá novo no login nem verifica a quem o ID foi emitido, um ID plantado ou reusado funciona — fixar ou reusar são as duas formas de exploração.

</details>

### 19. Na demonstração do laboratório, o que provou que a troca do `JSESSIONID` era o problema?

- a) O usuário admin foi "rebaixado" aos privilégios do usuário `teste` — o servidor assumiu a identidade do ID apresentado
- b) O cookie trocado foi rejeitado pelo navegador
- c) A sessão expirou imediatamente após a troca
- d) O servidor respondeu com erro 500

<details>
<summary>Gabarito</summary>

**Correta: a** — O rebaixamento mostra que o servidor aceitou o ID de outra sessão sem verificar a quem foi emitido. Invertendo os papéis — atacante com o `JSESSIONID` de um admin — o mesmo mecanismo vira sequestro de sessão com privilégios legítimos.

</details>

### 20. Qual é a mitigação central contra session fixation em aplicações Java com Spring Security?

- a) Habilitar a flag `HttpOnly` no cookie de sessão
- b) Usar `sessionFixation().migrateSession()` — novo `session ID` no login, com invalidação do antigo
- c) Configurar `sessionFixation().none()` para simplificar a gestão
- d) Aumentar o tempo de expiração do cookie de sessão

<details>
<summary>Gabarito</summary>

**Correta: b** — `migrateSession()` emite ID novo na autenticação migrando os atributos (`newSession()` cria sessão completamente limpa). O ID fixado/reusado morre no login. Atenção: versões recentes do Spring já aplicam por padrão — verifique, não presuma; `.none()` desativa a proteção.

</details>

### 21. Por que as flags `HttpOnly` e `Secure` NÃO impedem session fixation?

- a) Porque são flags meramente visuais, sem efeito real
- b) Porque protegem o cookie (contra leitura por script e transporte em claro), mas não a validade nem a vinculação do ID — a regeneração no login é uma camada diferente
- c) Porque só funcionam com session IDs curtos
- d) Porque o Spring Security as ignora na configuração padrão

<details>
<summary>Gabarito</summary>

**Correta: b** — São camadas complementares: flags blindam o **cookie**, a regeneração blinda a **sessão**. Detalhe do lab: rodava em HTTP — a flag `Secure` nem entrava em vigor (só funciona em HTTPS), e mesmo assim `HttpOnly` presente não impediu a troca do ID.

</details>

### 22. Quais são os vetores pelos quais um `session ID` pode ser capturado?

- a) Apenas XSS, nenhum outro
- b) Sniffing em HTTP sem TLS, XSS, computador público compartilhado e logs — e o ID pode continuar válido mesmo após o logout
- c) Apenas engenharia social por telefone
- d) Apenas brute force do valor do `JSESSIONID`

<details>
<summary>Gabarito</summary>

**Correta: b** — O ID trafega em claro sem TLS, pode ser lido por script em caso de XSS, fica no dispositivo compartilhado e cai em logs. No laboratório, a sessão permanecia válida em outra aba mesmo após o logout — sessão não invalidada persiste.

</details>

## Dados em Trânsito

### 23. Quais são as três garantias que o canal TLS entrega?

- a) Rápido, barato e escalável
- b) Confidencial, íntegro e autenticado
- c) Comprimido, cacheável e versionado
- d) Anônimo, distribuído e imutável

<details>
<summary>Gabarito</summary>

**Correta: b** — Confidencial (conteúdo cifrado — terceiros leem ruído), íntegro (alterações no caminho são detectadas) e autenticado (o certificado digital prova que o servidor é quem diz ser). HTTPS = HTTP + TLS.

</details>

### 24. Uma aplicação transmite login e senha por HTTP. Qual é o risco imediato, catalogado como CWE-319?

- a) SQL Injection no formulário de login
- b) Sniffing — qualquer ponto na rota (Wi-Fi público, ISP comprometido, roteador) lê senhas e tokens de sessão em texto claro
- c) Session fixation via cookie sem flag
- d) XSS refletido na página de login

<details>
<summary>Gabarito</summary>

**Correta: b** — Cleartext Transmission of Sensitive Information: sem o canal cifrado, ferramentas de captura de pacotes exibem credenciais legíveis sem esforço — e o atacante ainda pode testar o par e-mail/senha em outros sistemas da vítima (reuso de credenciais).

</details>

### 25. Mesmo com HTTPS ativo, qual erro de back-end mantém credenciais expostas?

- a) Usar prepared statements nas queries
- b) Registrar dados sensíveis em logs — violação de privacidade (LGPD/GDPR) e segredo exposto para quem acessar o log
- c) Validar a entrada no servidor
- d) Usar certificado emitido por CA confiável

<details>
<summary>Gabarito</summary>

**Correta: b** — O risco silencioso: se o back-end registra o que recebe sem cuidado, senhas e tokens caem em logs em claro — acessíveis a internos e externos. As demais opções são boas práticas, não erros.

</details>

### 26. A afirmação "TLS protege o caminho, não o destino" significa:

- a) O TLS só funciona em redes locais
- b) O canal cifrado não dispensa validação server-side, storage seguro e logging cuidadoso — ele protege o tráfego, não o que a aplicação faz com o dado
- c) O TLS protege apenas o primeiro hop da conexão
- d) O servidor de destino precisa ter IP fixo

<details>
<summary>Gabarito</summary>

**Correta: b** — Se a aplicação loga a senha recebida, aceita input malicioso ou guarda o segredo em claro, o TLS não ajuda. Criptografia em trânsito é camada obrigatória — não solução completa. Bônus: `Secure` e `SameSite` dependem de contexto seguro — sem HTTPS, as defesas de cookie do módulo desmoronam.

</details>

### 27. Por que um certificado autoassinado não deve ser usado em produção?

- a) Porque torna a conexão mais lenta
- b) Porque não prova a identidade do servidor — quebra a garantia "autenticado" e permite que um atacante apresente outro certificado no meio do caminho (MITM)
- c) Porque os navegadores não conseguem criptografar tráfego com ele
- d) Porque expira automaticamente em 24 horas

<details>
<summary>Gabarito</summary>

**Correta: b** — O tráfego até é cifrado, mas sem CA confiável assinando, o cliente não distingue o servidor real de um MITM com outro certificado autoassinado — a comunicação *parece* segura sem ser confiável. Aceitável apenas em laboratório local.

</details>

## Cookies e Local Storage

### 28. Por que `localStorage` e `sessionStorage` são considerados superfície de ataque (CWE-922)?

- a) Porque são criptografados por padrão e isso deixa a aplicação lenta
- b) Porque tudo ali é legível no DevTools, manipulável pelo usuário e acessível a qualquer script da página — um XSS vira exfiltração do storage inteiro
- c) Porque os dados expiram em 1 minuto, causando perda de sessão
- d) Porque só funcionam quando o navegador está offline

<details>
<summary>Gabarito</summary>

**Correta: b** — Não há criptografia por padrão: o que está lá está em texto claro para quem tem acesso ao navegador. E como qualquer script da página lê o storage, um XSS na aplicação exfiltra tudo que estiver guardado.

</details>

### 29. Qual é a diferença prática entre `localStorage` e `sessionStorage`?

- a) `sessionStorage` é criptografado; `localStorage` não é
- b) `localStorage` persiste até ser limpo (sobrevive a fechar o navegador); `sessionStorage` morre ao fechar a aba — e nenhum dos dois é lugar para segredo
- c) `localStorage` fica no servidor; `sessionStorage` fica no cliente
- d) São idênticos em segurança e ciclo de vida

<details>
<summary>Gabarito</summary>

**Correta: b** — A diferença é a janela de exposição: `localStorage` persiste (dispositivo compartilhado mantém o dado), `sessionStorage` é mais curto. Para dado sensível, nenhum é adequado — o `sessionStorage` apenas reduz o tempo de exposição.

</details>

### 30. No caso do e-commerce que guardava a personalização (com preço) como JSON no `localStorage`, qual foi o erro real que permitiu anos de fraude?

- a) Usar `localStorage` em vez de cookie de sessão
- b) O back-end confiar nos valores vindos do cliente sem validar — preço e regra de negócio deveriam viver no servidor
- c) Não minificar o JSON antes de armazenar
- d) Usar HTTP em vez de HTTPS no checkout

<details>
<summary>Gabarito</summary>

**Correta: b** — A lição central da página: *"o problema não era o localStorage — era o back-end confiar nele"*. Storage no cliente é inevitável em muitos fluxos; o erro é tratar o que volta dele como verdade. Regra final: tudo que vai para o front pode ser lido e alterado — validar no back-end sempre.

</details>

### 31. O que é um "token referencial" e como ele protege o fluxo?

- a) Um token que contém todos os dados do usuário criptografados
- b) O front carrega apenas um identificador randômico; o servidor resolve permissões e valores por trás dele — o dado real nunca sai do ambiente controlado
- c) Um JWT assinado pelo próprio cliente
- d) Um cookie de sessão sem nenhuma flag

<details>
<summary>Gabarito</summary>

**Correta: b** — Em vez de `{"preco": 150000}` no front, vai `{"config_token": "tok_a8f3..."}` — o servidor resolve o valor. O preço nunca trafega do cliente. Gerar um novo token a cada alteração mantém rastreabilidade e integridade.

</details>

### 32. Qual flag de cookie impede leitura via JavaScript — e qual é a sua limitação em relação ao storage?

- a) `Secure` — protege também o conteúdo do `localStorage`
- b) `HttpOnly` — impede que scripts leiam o cookie, mas não protege nada guardado em `localStorage`/`sessionStorage`, que são sempre acessíveis a scripts da página
- c) `SameSite` — criptografa o storage do navegador
- d) `Path` — esconde o cookie da aba Application do DevTools

<details>
<summary>Gabarito</summary>

**Correta: b** — `HttpOnly` blinda o cookie contra exfiltração por XSS, mas o storage continua legível por qualquer script — por isso tokens de acesso não devem morar em `localStorage`. As duas perguntas de bolso: o dado precisa ir pro front? dá pra ser token referencial?

</details>

## Enumeração

### 33. O que é um ataque de enumeração?

- a) Criptografar identificadores sequenciais do banco de dados
- b) Descobrir quais usuários ou recursos existem no sistema por meio de identificadores previsíveis — a fase de reconhecimento do ataque
- c) Ordenar logs de segurança por severidade
- d) Listar as dependências vulneráveis de um projeto

<details>
<summary>Gabarito</summary>

**Correta: b** — Enumeração mapeia o que existe antes de explorar: se `/api/users/999` sou eu, o atacante testa 998, 997… e cada resposta diferente (200 vs 404, mensagem, tempo) vaza informação — CWE-204, *Observable Response Discrepancy*.

</details>

### 34. Um atacante descobre que `/api/pedidos/1042` retorna um pedido válido. O que torna esse endpoint enumerável?

- a) O uso de HTTPS na API
- b) O identificador sequencial e previsível — basta iterar 1043, 1044…; o mesmo vale para formatos como `ABC1`, `ABC2`
- c) O uso de UUIDs nos identificadores
- d) A presença de rate limiting na rota

<details>
<summary>Gabarito</summary>

**Correta: b** — Um número isolado não diz nada; dentro de uma sequência, "1042" significa "existe o 1043 e o 1041". Qualquer recurso com ID previsível é enumerável — usuários, pedidos, documentos, tickets, aprovações.

</details>

### 35. Qual é a relação entre enumeração e IDOR?

- a) São dois nomes para o mesmo ataque
- b) A enumeração é a fase de descoberta (mapear os IDs válidos); o IDOR é o acesso indevido desses objetos — uma prepara a outra
- c) O IDOR é a fase de reconhecimento; a enumeração é a exploração final
- d) Não há relação entre as duas técnicas

<details>
<summary>Gabarito</summary>

**Correta: b** — Fases diferentes do mesmo ataque: a enumeração descobre o que existe, o IDOR acessa sem autorização. Com o mapa de IDs válidos, o acesso indevido vira um `for` loop — e enumeração + rota sem guarda = acesso direto.

</details>

### 36. O que significa a afirmação "GUID não é autorização"?

- a) GUIDs nunca devem ser usados como identificadores
- b) Identificador randômico dificulta a descoberta, mas não impede o acesso indevido — é preciso verificar ownership independentemente do formato do ID
- c) GUIDs são sempre gerados em sequência previsível
- d) Verificar autorização dispensa qualquer identificador

<details>
<summary>Gabarito</summary>

**Correta: b** — Se o atacante obtém o GUID por outra via (log, URL compartilhada, print) e a rota não checa permissão, ele entra do mesmo jeito. A dupla real é identificador imprevisível + verificação de ownership — além de respostas uniformes (mesmo status para "não existe" e "não é seu").

</details>

## Ofuscação

### 37. Qual é a diferença correta entre minificação, ofuscação e criptografia?

- a) São três nomes para a mesma técnica de proteção
- b) Minificação reduz bytes (performance); ofuscação dificulta a leitura (reversível); criptografia exige uma chave (segredo matemático)
- c) Minificação é irreversível; criptografia é apenas cosmética
- d) Ofuscação oferece proteção matemática superior à criptografia

<details>
<summary>Gabarito</summary>

**Correta: b** — Três coisas diferentes que se confundem: minificar serve para trafegar menos bytes e qualquer beautifier reverte em segundos; ofuscar deixa propositalmente ilegível, mas ainda reversível; criptografar depende de um segredo matemático — sem a chave, não há leitura.

</details>

### 38. Por que ofuscar lógica de negócio no front-end é "tapar o sol com a peneira"?

- a) Porque ofuscação é proibida pelas lojas de aplicativos
- b) Porque é quase sempre reversível e o segredo continua entregue ao cliente — se algo precisa ser escondido, provavelmente não deveria estar no front (CWE-656)
- c) Porque aumenta demais o tamanho do bundle
- d) Porque invalida o certificado TLS da aplicação

<details>
<summary>Gabarito</summary>

**Correta: b** — CWE-656 (*Reliance on Security Through Obscurity*): ofuscação dificulta, não impede — e HTML nem pode ser ofuscado, pois o navegador precisa renderizá-lo. A resposta arquitetural: lógica de negócio e dados sensíveis moram no back-end; o front recebe resultados.

</details>

### 39. Em qual contexto a ofuscação tem valor real como mitigação?

- a) No HTML renderizado pelo navegador
- b) Em binários distribuídos (APK — M7 do Mobile Top 10, DLLs, executáveis) e em ofuscação pontual de strings
- c) Em código que executa apenas no servidor
- d) Em repositório privado no GitHub

<details>
<summary>Gabarito</summary>

**Correta: b** — Onde o código mora no dispositivo do usuário (APK, executável, JAR), a engenharia reversa é dada — ofuscar encarece a análise. É o cenário do M7 (Insufficient Binary Protections). No front web, o ganho é ilusório: tudo já está entregue.

</details>

### 40. Um app mobile precisa chamar uma API externa que exige chave. Qual é a arquitetura recomendada?

- a) Embutir a chave ofuscada diretamente no código do app
- b) Intermediar com um proxy no seu back-end — o app fala com o seu servidor, o seu servidor fala com a API; a chave nunca sai do ambiente controlado
- c) Distribuir a chave aos usuários por push notification
- d) Guardar a chave no `localStorage` do WebView do app

<details>
<summary>Gabarito</summary>

**Correta: b** — Chave no app = chave vazada (mesmo ofuscada — basta descompilar o APK). Com o proxy, o cliente fala com o seu servidor e só o seu servidor conhece a credencial: ela nunca sai do ambiente que você controla.

</details>
