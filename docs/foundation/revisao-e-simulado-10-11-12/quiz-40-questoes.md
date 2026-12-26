---
sidebar_position: 2
title: "Quiz de Revisão — 40 Questões"
sidebar_label: "✍️  Quiz — 40 Questões"
description: Simulado de 40 questões cobrindo os blocos 10–12 — Validação de Entrada, Criptografia e Testes Automatizados de Segurança (SAST, presets, DAST, IAST) — com gabarito comentado
---

# Quiz de Revisão — 40 Questões

:::note Como usar
40 questões de múltipla escolha cobrindo três blocos da Foundation: **Validação de Entrada (10)**, **Criptografia (11)** e **Testes Automatizados de Segurança (12)**. Responda antes de abrir o gabarito colapsável — quem acerta a maioria aqui passa tranquilo em avaliações sobre o mesmo conteúdo.
:::

## Bloco 10 — Validação de Entrada

### 1. No modelo universal `Entrada → Processamento → Saída`, onde acontecem a maioria dos ataques?

- a) Na entrada, com dados corrompidos por ruído de rede
- b) No processamento, quando entradas maliciosas alteram o comportamento esperado
- c) Na saída, quando o sistema exibe dados demais
- d) Na rede, durante a transmissão do pacote

<details>
<summary>Gabarito</summary>

**Correta: b** — O modelo vale de uma função simples a sistemas complexos: a entrada maliciosa só causa dano quando o **processamento** a transforma em query, script, código ou caminho.

</details>

### 2. SQL Injection, XSS, RCE e Path Traversal têm qual ponto em comum?

- a) Todos exploram falhas de rede
- b) Todos são ataques de força bruta
- c) Todos acontecem quando uma entrada maliciosa vira algo executável — query, script, código ou caminho de arquivo
- d) Todos exigem acesso físico ao servidor

<details>
<summary>Gabarito</summary>

**Correta: c** — A entrada deixa de ser dado e vira instrução: query no banco, script na tela, código no servidor, caminho no filesystem. É por isso que validar a entrada é a defesa primária.

</details>

### 3. Quais são os três tipos de validação de entrada?

- a) Manual, automática e híbrida
- b) Semântica, formato/tamanho e de negócio
- c) Estática, dinâmica e interativa
- d) Local, remota e distribuída

<details>
<summary>Gabarito</summary>

**Correta: b** — Semântica ("o dado faz sentido?"), formato ("a estrutura está correta?") e de negócio ("a regra do domínio permite?") — três camadas complementares de checagem.

</details>

### 4. Situação: um sistema permite agendar uma transferência para uma **data que já passou**. Que tipo de validação está faltando?

- a) Validação de negócio
- b) Nenhuma — data passada é aceitável
- c) Validação de formato/tamanho — a estrutura da data está correta, mas o conteúdo não
- d) Autenticação multifator

<details>
<summary>Gabarito</summary>

**Correta: c** — A data veio bem formatada, mas não passa no teste de estrutura coerente (ex.: data final ≥ inicial, data futura). Compare: "é um e-mail?" seria semântica; "tem saldo?" seria negócio.

</details>

### 5. Qual é a diferença fatal entre validação e sanitização?

- a) São sinônimos usados em linguagens diferentes
- b) Validação ajusta o dado; sanitização interrompe o fluxo
- c) Validação interrompe o fluxo e pede correção; sanitização ajusta o dado sem parar o processamento
- d) Sanitização só existe no back-end

<details>
<summary>Gabarito</summary>

**Correta: c** — Validar = "isso pode passar? não → para tudo". Sanitizar = "vou limpar isso" (remover espaços, acentos). Sanitizar payload malicioso e deixá-lo seguir é limpeza de graça pro atacante — **não substitui validação**.

</details>

### 6. Qual destes é um exemplo clássico de sanitização?

- a) Rejeitar um CPF com dígito verificador inválido
- b) Remover espaços no início e no fim de um texto, ou tirar acentos
- c) Bloquear a conta após três senhas erradas
- d) Criptografar o campo de senha

<details>
<summary>Gabarito</summary>

**Correta: b** — Sanitização **ajusta** o dado para torná-lo adequado — trim de espaços e remoção de acentos são os exemplos diretos. Rejeitar CPF inválido seria validação.

</details>

### 7. Situação: um desenvolvedor implementa toda a validação de entrada usando **apenas regex**. Essa abordagem cobre a necessidade?

- a) Sim — regex é a técnica mais robusta que existe
- b) Não — regex é uma técnica entre várias (condicionais, allowlists/denylists) e não cobre validação semântica nem de negócio
- c) Sim, desde que a regex tenha mais de 50 caracteres
- d) Não — regex deve ser completamente evitada

<details>
<summary>Gabarito</summary>

**Correta: b** — Regex verifica padrão/formato com eficiência, mas não responde "o dado faz sentido?" nem "a regra de negócio permite?". É ferramenta da caixa — não a caixa inteira.

</details>

### 8. Qual é a divisão correta de responsabilidade entre validação no front-end e no back-end?

- a) O front valida por segurança; o back só confere performance
- b) O front valida para UX (e é burlável por qualquer script); o back revalida tudo, sempre — é onde mora a segurança real
- c) Basta validar no front, que o back herda os resultados
- d) Cada camada valida só o que o outro não viu

<details>
<summary>Gabarito</summary>

**Correta: b** — A regra de ouro: **front valida para experiência; back valida para segurança**. Qualquer cliente pode contornar o front — por isso o back nunca confia no que recebe.

</details>

### 9. Quais destes são exemplos de "inputs não-óbvios" que também precisam de validação?

- a) Apenas campos de formulário
- b) Arquivos lidos no servidor, logs, configurações carregadas, dados de APIs externas e de outros métodos internos
- c) Somente cookies de terceiros
- d) Apenas o que o usuário digita manualmente

<details>
<summary>Gabarito</summary>

**Correta: b** — Input é **tudo que o sistema processa**, não só formulário. Dados vindos de outros métodos internos habilitam *second order attacks* — "validate all inputs" significa todos.

</details>

### 10. Situação: uma aplicação carrega automaticamente arquivos de configuração externos na inicialização. Qual é a conduta segura?

- a) Confiar nos arquivos, pois são da própria infraestrutura
- b) Validar o conteúdo dos arquivos antes de usá-los
- c) Parar de usar arquivos de configuração
- d) Apenas registrar em log que o arquivo foi lido

<details>
<summary>Gabarito</summary>

**Correta: b** — Arquivo de configuração é input não-óbvio: se estiver comprometido ou malformado, vira vetor de ataque. Fonte interna não elimina a obrigação de validar.

</details>

### 11. O que o princípio "assume breach" determina sobre dados vindos de fontes confiáveis (API parceira, banco interno)?

- a) Que sejam processados sem validação, por serem confiáveis
- b) Que sejam tratados como input e validados mesmo assim — a fonte "confiável" pode estar comprometida
- c) Que sejam criptografados duas vezes
- d) Que só passem por sanitização

<details>
<summary>Gabarito</summary>

**Correta: b** — Assume breach: a API parceira ou o banco podem já estar comprometidos quando entregam o dado. Confiança na fonte não é garantia sobre o conteúdo.

</details>

### 12. Por que validação de entrada é considerada a camada de defesa "mais barata"?

- a) Porque dispensa todas as outras camadas de segurança
- b) Porque bloqueia ataques (segurança) e erros lógicos (negócio) antes que causem dano — e custa pouco implementar perto da entrada
- c) Porque não precisa de manutenção
- d) Porque roda inteiramente no navegador do usuário

<details>
<summary>Gabarito</summary>

**Correta: b** — Uma condicional bem colocada impede injeção antes do processamento — protege negócio e segurança ao mesmo tempo, sem infraestrutura extra. Barata ≠ dispensável: é a **primeira** camada, não a única.

</details>

## Bloco 11 — Criptografia

### 13. Qual é a "regra número um" ao implementar criptografia em uma aplicação?

- a) Escolher sempre o algoritmo mais novo
- b) Nunca inventar a própria criptografia — aplicar soluções homologadas via bibliotecas prontas, com orientação do time de segurança
- c) Criptografar todos os campos sem exceção
- d) Escrever os algoritmos em Assembly para máxima performance

<details>
<summary>Gabarito</summary>

**Correta: b** — Algoritmos criptográficos são trabalho de especialistas e pesquisadores. "Embaralhar dados manualmente" é obfuscação, não segurança — o papel do dev é aplicar corretamente o que já foi validado e aprovado.

</details>

### 14. O que define se um dado deve ser criptografado?

- a) O tamanho do campo no banco de dados
- b) Se o dado é pessoal ou sensível — incluindo quando o **contexto** o torna identificável (LGPD norteia a obrigação)
- c) Se o dado é numérico
- d) Se o dado é antigo

<details>
<summary>Gabarito</summary>

**Correta: b** — Nem todo dado precisa de criptografia: "100" isolado não identifica nada, mas nome, CPF e senha são pessoais — e "R$ 100" atrelado a pagador e recebedor vira sensível pelo contexto.

</details>

### 15. Um número "1000" sozinho em um banco de dados precisa de criptografia?

- a) Sim — todo número é sensível
- b) Não — sem contexto, o número isolado não identifica nada; a sensibilidade nasce quando ele se associa a pessoas ou operações
- c) Sim, mas só se for maior que 999
- d) Depende da fonte do número

<details>
<summary>Gabarito</summary>

**Correta: b** — O exemplo clássico do bloco: "R$ 100" sem dono é neutro; atrelado a quem pagou e quem recebeu, vira dado sensível. Contexto cria sensibilidade.

</details>

### 16. Quais são os dois momentos críticos em que a criptografia é essencial?

- a) Durante a compilação e a instalação
- b) Em trânsito (dado viajando de A para B) e em descanso (dado armazenado)
- c) Apenas no login e no logout
- d) Durante testes e deploys

<details>
<summary>Gabarito</summary>

**Correta: b** — Trânsito: impedir que terceiros interceptem e leiam (API, formulário, PIX). Descanso: banco, arquivos e **backups** — backup antigo vazado ainda contém dados reais e válidos.

</details>

### 17. Qual é a diferença entre criptografia reversível e irreversível (hash)?

- a) Reversível é mais antiga; hash é mais moderno
- b) Reversível cifra e decifra (dados que precisam ser lidos, ex.: prontuário); hash não volta ao original (senhas — compara-se hash × hash)
- c) Hash serve para arquivos grandes; reversível só para textos curtos
- d) São a mesma técnica com nomes diferentes

<details>
<summary>Gabarito</summary>

**Correta: b** — Prontuário médico precisa ser legível de volta → reversível. Senha nunca precisa ser lida → hash irreversível; o login compara o hash do digitado com o armazenado.

</details>

### 18. Situação: um site "recupera" sua senha e a envia em texto claro por e-mail. O que isso indica?

- a) Excelente usabilidade
- b) Que o site usa criptografia reversível corretamente
- c) Que a senha não estava protegida como deveria — senha bem guardada é hash e não pode ser "recuperada" em texto claro
- d) Que o e-mail é um canal criptografado

<details>
<summary>Gabarito</summary>

**Correta: c** — Se a senha pôde ser lida de volta, não era hash (ou estava em texto puro). O correto é redefinir a senha, nunca recuperá-la.

</details>

### 19. Situação: um desenvolvedor propõe criar uma "função própria de embaralhamento" para proteger senhas. Qual deve ser a resposta do time de segurança?

- a) Aprovar — soluções personalizadas são mais seguras por serem desconhecidas
- b) Aprovar se for mais rápida que bcrypt
- c) Rejeitar e exigir função de hash homologada (bcrypt, Argon2, PBKDF2)
- d) Pedir que ele publique o algoritmo para revisão pública

<details>
<summary>Gabarito</summary>

**Correta: c** — Segurança por obscuridade não é segurança: um embaralhamento caseiro é trivialmente revertido. Hash de senha homologado é testado, validado e intencionalmente lento contra brute force.

</details>

### 20. Situação: uma auditoria encontra todas as senhas armazenadas em **texto puro** no banco. Qual é a ação correta?

- a) Criptografar as senhas com AES
- b) Mascarar as senhas nas consultas
- c) Migrar para hash com função adequada e forçar redefinição conforme necessário
- d) Nada — o acesso ao banco já é restrito

<details>
<summary>Gabarito</summary>

**Correta: c** — AES é **reversível**: quem roubar a chave recupera tudo. Senha exige irreversível — hash com salt e fator de trabalho. "Acesso restrito" ignora o cenário que o hash existe para cobrir: o vazamento do banco.

</details>

### 21. Como funciona a verificação de senha em um sistema que armazena hash?

- a) O sistema descriptografa a senha e compara com a digitada
- b) O sistema gera o hash do que o usuário digitou e compara com o hash armazenado — a senha original nunca é recuperada
- c) O sistema pergunta a senha ao banco de dados
- d) O sistema envia a senha para um validador externo

<details>
<summary>Gabarito</summary>

**Correta: b** — Hash × hash: o que viaja na verificação é a saída da função, não a senha. Por isso não existe "descriptografar senha" — existe comparar resultados.

</details>

### 22. O que diz a regra de seleção de campos para criptografia?

- a) Em trânsito, tudo passa pelo mesmo canal criptográfico; em descanso, a escolha é granular — só senhas, documentos e campos regulados
- b) Em trânsito escolhe-se campo a campo; em descanso criptografa-se o banco inteiro
- c) A seleção é igual nos dois momentos
- d) Só existe seleção de campos no trânsito

<details>
<summary>Gabarito</summary>

**Correta: a** — O canal de transporte criptografa a conexão inteira (TLS), sem seletividade. Já no armazenamento, criptografar campo a campo é uma decisão consciente — proteger o que é sensível sem pagar custo no dado neutro.

</details>

### 23. Qual é a sequência correta de conduta para um desenvolvedor que precisa aplicar criptografia?

- a) Inventar o algoritmo → testar → publicar
- b) Consultar o time de segurança (padrões já definidos) → usar biblioteca pronta da linguagem → nunca criar método próprio
- c) Copiar código de fórum → adaptar → usar
- d) Escolher o algoritmo mais rápido → implementar → avisar depois

<details>
<summary>Gabarito</summary>

**Correta: b** — Os três passos da doc: orientação do time de segurança, bibliotecas prontas e homologadas, e nunca métodos próprios.

</details>

## Bloco 12 — Testes Automatizados de Segurança

### 24. O que o SAST analisa e em que momento do ciclo ele atua?

- a) A aplicação rodando em produção, no final do ciclo
- b) Código-fonte, bytecode ou binário **sem executar** o programa — no início do ciclo (Shift Left)
- c) O tráfego de rede durante os testes
- d) Apenas as dependências de terceiros

<details>
<summary>Gabarito</summary>

**Correta: b** — SAST é estático: lê o código parado procurando vulnerabilidades antes da execução — falha encontrada cedo é mais barata de corrigir. Quem analisa dependências é o SCA; quem testa rodando é DAST/IAST.

</details>

### 25. Qual é a diferença entre scan full e incremental no SAST?

- a) Full analisa só o que mudou; incremental analisa tudo
- b) Full cobre 100% do código (lento, visão completa); incremental analisa só o que mudou desde o último full, mais os arquivos relacionados (rápido)
- c) Full é manual; incremental é automático
- d) São idênticos — só muda o nome

<details>
<summary>Gabarito</summary>

**Correta: b** — Full = escopo total, mais lento, para madrugada/fins de semana. Incremental = diff + *closure files*, muito rápido, para CI durante o dia.

</details>

### 26. Qual é a estratégia recomendada de scans na esteira de CI/CD?

- a) Sempre full — incremental não é confiável
- b) Sempre incremental — full é desperdício
- c) Incremental durante o dia para não travar o pipeline; full à noite/periodicamente para a visão completa — alinhado com DevOps
- d) Apenas um scan full por ano

<details>
<summary>Gabarito</summary>

**Correta: c** — Velocidade no dia a dia (incremental) + visão global periódica (full). Qualidade sem sacrificar a performance do pipeline.

</details>

### 27. Situação: um desenvolvedor altera o arquivo `utils.php`, que é incluído por vários outros scripts. O que o scan incremental faz?

- a) Analisa apenas o `utils.php`, ignorando os demais
- b) Cancela o scan por complexidade
- c) Considera os arquivos que o incluem como parte do escopo modificado (*closure files*)
- d) Dispara automaticamente um scan full

<details>
<summary>Gabarito</summary>

**Correta: c** — O incremental compara com o último full e escaneia os alterados **+ relacionados**: quem inclui o arquivo pode ter o comportamento afetado pela mudança.

</details>

### 28. Por que scans full periódicos são obrigatórios mesmo usando incremental?

- a) Porque o incremental é mais caro
- b) Porque incrementais sucessivos fazem a ferramenta perder contexto — e há gatilhos de full obrigatório (mudança de preset, atualização da ferramenta, queries customizadas, >~7% do código alterado, nova branch, código gerado automaticamente)
- c) Porque o full é exigência de marketing dos fornecedores
- d) Não são — incremental resolve tudo

<details>
<summary>Gabarito</summary>

**Correta: b** — Cada incremental acumula perda de contexto; ferramentas como o Checkmarx forçam full automaticamente após ~10 incrementais ou >~7% de alteração de código.

</details>

### 29. Qual é a diferença entre falso positivo e falso negativo?

- a) Falso positivo = vulnerabilidade real não identificada; falso negativo = alerta que não é real
- b) Falso positivo = alerta de vulnerabilidade que não é real; falso negativo = vulnerabilidade real que o scan não identificou
- c) Os dois são o mesmo erro com nomes regionais
- d) Falso positivo só existe em DAST

<details>
<summary>Gabarito</summary>

**Correta: b** — FP gera ruído (alerta sem problema); FN gera risco invisível (problema sem alerta). Tuning e personalização de regras reduzem ambos — e FP errado em auditoria = vulnerabilidade ignorada.

</details>

### 30. O que são presets e queries no contexto do SAST?

- a) Presets são servidores de scan; queries são os relatórios
- b) Presets são coleções de queries (regras de detecção) que definem quais falhas o scan busca; queries são as regras individuais e inspecionáveis
- c) Presets configuram a rede; queries configuram o banco
- d) Presets são para DAST; queries são para IAST

<details>
<summary>Gabarito</summary>

**Correta: b** — Preset direciona (severidade, OWASP Top 10, PCI, customizado); query detecta (Code Injection, SQLi, JWT inseguro). Um preset ativo por projeto — e o scan detecta a linguagem, não existe preset por linguagem.

</details>

### 31. Situação: um scan acusa muitos falsos positivos de "Code Injection". Qual é a abordagem recomendada?

- a) Desativar o SAST no projeto
- b) Ignorar todos os findings de Code Injection
- c) Fazer override da query — customizar a regra para os padrões do projeto e reduzir os falsos positivos
- d) Rodar o scan só nos fins de semana

<details>
<summary>Gabarito</summary>

**Correta: c** — Override = sobrescrever a query original ajustando-a à realidade do projeto. Recurso raro (Checkmarx é das poucas que permite) — a alternativa "ignorar a categoria" esconderia achados reais.

</details>

### 32. Situação: a equipe precisa que o scan SAST foque em **conformidade PCI**. Qual preset escolher?

- a) O preset "All" — cobertura máxima
- b) Um preset baseado nos controles da norma PCI
- c) Um preset só de SQL Injection
- d) Qualquer preset — o resultado é igual

<details>
<summary>Gabarito</summary>

**Correta: b** — Presets podem mapear frameworks de referência (OWASP Top 10, PCI...). Objetivo de conformidade → preset que espelha a norma correspondente.

</details>

### 33. Qual é o risco de começar o programa SAST com o preset "All" e milhares de findings?

- a) Nenhum — quanto mais findings, melhor
- b) Sobrecarga → sem priorização → desmotivação do time → nada é corrigido; a recomendação é começar com recorte menor alinhado à threat modeling e expandir gradualmente
- c) O scanner para de funcionar
- d) Os findings expiram em 24h

<details>
<summary>Gabarito</summary>

**Correta: b** — "Um scan que ninguém corrige é pior que nenhum scan." Começar pequeno, priorizar por criticidade e avançar conforme a maturidade de desenvolvimento seguro.

</details>

### 34. Qual é a característica que define o DAST?

- a) Analisa o código-fonte sem executar
- b) Testa a aplicação **em execução**, enviando requests maliciosos via HTTP e detectando vulnerabilidades pela resposta — caixa preta, post-build
- c) Instala um agente dentro do servidor de QA
- d) Analisa as dependências do projeto

<details>
<summary>Gabarito</summary>

**Correta: b** — DAST não olha código: olha a superfície de ataque real em runtime. Só precisa da URL — por isso é independente de linguagem, mas mais lento (HTTP, crawler, latência).

</details>

### 35. Por que autenticação é pré-requisito para um scan DAST eficaz?

- a) Porque o DAST só funciona com OAuth 2.0
- b) Porque sem autenticação configurada o scan só enxerga as áreas públicas da aplicação
- c) Porque a autenticação deixa o scan mais rápido
- d) Porque o DAST não suporta páginas públicas

<details>
<summary>Gabarito</summary>

**Correta: b** — Suporte típico: Form Authentication, Basic/NTLM, Header Auth, Client Certificates, OAuth. Sem sessão autenticada, a maior parte da superfície fica fora do teste.

</details>

### 36. Situação: o time quer rodar DAST contra uma **API REST** sem interface web. O que é necessário?

- a) Nada — o crawler do DAST descobre os endpoints sozinho
- b) Importar documentação estruturada — Swagger/OpenAPI, Postman Collection ou WSDL — pois API não tem páginas para o crawler navegar
- c) Criar um site temporário que chame a API
- d) Executar o DAST em modo "mobile"

<details>
<summary>Gabarito</summary>

**Correta: b** — "API não tem crawler": a spec ensina ao scanner quais endpoints existem, métodos e parâmetros — sem ela, a cobertura é aleatória.

</details>

### 37. Situação: um DAST encontra uma vulnerabilidade **crítica** durante o pipeline. O que configurar?

- a) Ignorar — DAST gera muito falso positivo mesmo
- b) Quebrar o build em achados críticos e abrir issue automaticamente na ferramenta de gestão de vulnerabilidades
- c) Apagar o relatório e reescanear
- d) Mover o scan para produção

<details>
<summary>Gabarito</summary>

**Correta: b** — A integração com CI/CD permite quebrar ou não o build conforme criticidade — falha crítica bloqueia a promoção (o mesmo conceito de quality gate do SAST). Issue automática (ex.: Jira) acelera a tratativa.

</details>

### 38. Por que DAST não substitui o pentest?

- a) Porque DAST é sempre mais barato
- b) Porque o DAST segue padrões pré-definidos de payloads e assinaturas — o pentester pensa, cria e adapta o ataque, inclusive na lógica de negócio
- c) Porque o DAST só testa APIs
- d) Porque pentest não usa ferramentas

<details>
<summary>Gabarito</summary>

**Correta: b** — DAST ajuda o pentester cobrindo a superfície conhecida; o humano encontra misuse/abuse que nenhum padrão pré-definido captura. Complementares.

</details>

### 39. Como o IAST funciona na prática?

- a) Envia ataques ativos contra a aplicação rodando
- b) Um agente no servidor monitora passivamente requests/responses em tempo real enquanto o QA executa os testes (ex.: Selenium) — caixa cinza
- c) Lê o código-fonte procurando padrões
- d) Roda isolado, sem precisar de nenhuma interação com a aplicação

<details>
<summary>Gabarito</summary>

**Correta: b** — Scanner passivo: o QA valida a aplicação e o IAST captura os riscos no mesmo passeio — segurança sem atrito, com contexto rico de runtime (stack trace, fluxo de execução).

</details>

### 40. Quais são as limitações do IAST?

- a) Funciona em qualquer linguagem e em produção
- b) Suporte limitado de linguagens (Java, .NET, Node.js na ferramenta de referência), nunca em produção (o agente impacta performance) e dependência de interações reais — sem testes exercitando a app, não há o que observar
- c) Gera mais falsos positivos que o SAST
- d) Não detecta nenhum tipo de vulnerabilidade

<details>
<summary>Gabarito</summary>

**Correta: b** — As três limitações documentadas: cobertura de linguagens restrita, proibição em produção e necessidade de tráfego real de teste — em ambientes com QA bem estruturado, o retorno é excelente.

</details>

---

## Mapa de revisão rápida

| Bloco | Temas cobertos |
|---|---|
| **10 · Validação** | Modelo entrada→processamento→saída, 3 tipos (semântica × formato × negócio), validação × sanitização, front (UX) × back (segurança), inputs não-óbvios, assume breach |
| **11 · Criptografia** | Nunca inventar, dado sensível e contexto (LGPD), trânsito × descanso, reversível × hash, senha = hash × hash, seleção granular no descanso, bibliotecas homologadas |
| **12 · Testes** | SAST sem execução, full × incremental e closure files, gatilhos de full, FP × FN, preset/query/override, começar pequeno, DAST caixa preta post-build (auth, spec de API, break build), IAST caixa cinza no QA, DAST ≠ pentest |

:::tip Métrica de aprovação
Acertou **32+**? Você está pronto(a). Abaixo disso, revisite as seções onde errou usando o [resumo dos blocos 10–12](/docs/foundation/revisao-e-simulado-10-11-12/resumo) — cada tema aponta direto para a página correspondente.
:::

## Referências oficiais

- [OWASP Proactive Controls](https://owasp.org/www-project-proactive-controls/)
- [OWASP Input Validation Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Input_Validation_Cheat_Sheet.html)
- [OWASP Cryptographic Storage Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Storage_Cheat_Sheet.html)
- [OWASP DevSecOps Guideline](https://owasp.org/www-project-devsecops-guideline/)
- [OWASP Source Code Analysis Tools](https://owasp.org/www-community/Source_Code_Analysis_Tools)
- [OWASP ZAP](https://www.zaproxy.org/) · [OWASP API Security Top 10](https://owasp.org/API-Security/)
- [NIST SAMATE — Tool Taxonomy](https://samate.nist.gov/)
- [Lei Geral de Proteção de Dados (LGPD)](https://www.gov.br/anpd/pt-br/assuntos/legislacao)
