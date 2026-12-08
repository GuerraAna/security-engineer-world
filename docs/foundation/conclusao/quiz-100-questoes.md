---
sidebar_position: 2
title: "Simulado Final — 100 Questões"
sidebar_label: "📝  Quiz — 100 Questões"
description: "Simulado final da trilha Foundation — 100 questões inéditas cobrindo os 14 blocos e conteúdo externo essencial (OWASP, MITRE ATT&CK, LGPD, kill chain), com gabarito comentado"
---

# Simulado Final — 100 Questões

:::note Como usar
100 questões de múltipla escolha cobrindo **toda a trilha Foundation** + conteúdo externo essencial para um security engineer de base. Nenhuma repete os simulados anteriores (blocos 01–14) nem o exame de 50. Responda antes de abrir o gabarito — mire **80+** para fechar a trilha com segurança.
:::

## Blocos 01–03 — Fundamentos, Shift Left e Risco

### 1. Um vazamento de dados pessoais de clientes viola principalmente qual pilar da CIA?

- a) Integridade
- b) Confidencialidade
- c) Disponibilidade
- d) Autenticidade

<details>
<summary>Gabarito</summary>

**Correta: b** — Vazamento = dado acessado por quem não deveria: violação de **confidencialidade**. Integridade seria dado alterado; disponibilidade seria dado inacessível.

</details>

### 2. Um ransomware que criptografa o banco de dados e exige resgate atinge primeiro qual pilar?

- a) Confidencialidade
- b) Integridade
- c) Disponibilidade
- d) Não-repúdio

<details>
<summary>Gabarito</summary>

**Correta: c** — O dado continua existindo, mas **inacessível** — é um ataque de disponibilidade (com dano colateral de integridade, já que os dados foram cifrados).

</details>

### 3. No trio ameaça–vulnerabilidade–risco, o que é o "ativo"?

- a) O atacante que explora a falha
- b) Tudo que tem valor para a organização — dados, sistemas, reputação, dinheiro
- c) O software antivírus instalado
- d) O seguro contratado contra incidentes

<details>
<summary>Gabarito</summary>

**Correta: b** — Ativo é o que se protege. Toda a cadeia existe para defender ativos: a ameaça mira neles, a vulnerabilidade os expõe, o risco mede o possível prejuízo.

</details>

### 4. WAF + MFA + validação de entrada + monitoramento juntos ilustram qual princípio?

- a) Menor privilégio
- b) Defesa em profundidade — camadas sobrepostas: se uma falha, outra segura
- c) Segurança por obscuridade
- d) Zero trust

<details>
<summary>Gabarito</summary>

**Correta: b** — Nenhum controle é perfeito; sobrepor camadas independentes faz a falha de uma ser coberta pela próxima.

</details>

### 5. Uma empresa contrata seguro cyber para cobrir prejuízos de incidentes. Que estratégia de tratamento de risco é essa?

- a) Mitigar
- b) Aceitar
- c) Transferir
- d) Evitar

<details>
<summary>Gabarito</summary>

**Correta: c** — Transferir = jogar o impacto financeiro para terceiro (seguro, contrato). Não elimina o risco — muda quem paga a conta.

</details>

### 6. Um sistema legado tem vulnerabilidade sem patch disponível e a empresa decide descontinuá-lo. Estratégia de tratamento?

- a) Mitigar
- b) Evitar — eliminar a atividade que gera o risco
- c) Transferir
- d) Aceitar

<details>
<summary>Gabarito</summary>

**Correta: b** — Evitar = parar de fazer o que gera o risco. Se o sistema sai do ar, a vulnerabilidade deixa de existir como ameaça.

</details>

### 7. Aplicar WAF + rate limit em endpoint com brute force documentado é qual estratégia?

- a) Aceitar
- b) Transferir
- c) Mitigar — reduzir probabilidade/impacto com controles
- d) Ignorar

<details>
<summary>Gabarito</summary>

**Correta: c** — Mitigar = manter a atividade mas adicionar controles que reduzem a chance ou o dano. As outras: aceitar = viver com o risco; transferir = seguro; evitar = desligar a funcionalidade.

</details>

### 8. Qual fórmula simplificada expressa o risco?

- a) Risco = CVSS × número de CVEs
- b) Risco = probabilidade da ameaça × impacto sobre o ativo
- c) Risco = custo do controle ÷ tempo de resposta
- d) Risco = quantidade de alertas por dia

<details>
<summary>Gabarito</summary>

**Correta: b** — Probabilidade × impacto: evento muito provável com impacto alto = risco máximo; improvável e irrelevante = risco desprezível.

</details>

### 9. Por que encontrar uma falha de desenho na fase de requisitos é mais barato que em produção?

- a) Porque em requisitos não há código — corrigir é mudar o desenho, não dar hotfix + rollback + incidente
- b) Porque requisitos são opcionais
- c) Porque produção não pode ser corrigida
- d) Porque desenvolvedores são mais baratos que testers

<details>
<summary>Gabarito</summary>

**Correta: a** — Economia do defeito: cada fase multiplica o custo. Conversa de requisito < mudança de código < correção com dados reais em produção.

</details>

### 10. "Segurança por obscuridade" — esconder a URL do painel admin — é uma estratégia válida como controle principal?

- a) Sim, se a URL for longa
- b) Não — obscuridade complementa, mas não substitui controle real; descoberta a URL, não há barreira alguma
- c) Sim, é o padrão da indústria
- d) Apenas para sistemas internos

<details>
<summary>Gabarito</summary>

**Correta: b** — Kerckhoffs: a segurança deve depender do segredo da **chave**, não do segredo do **mecanismo**. URL escondida sem autenticação é convite.

</details>

### 11. Qual elemento do vetor CVSS mede se o ataque exige ação do usuário legítimo?

- a) AV (Attack Vector)
- b) AC (Attack Complexity)
- c) UI (User Interaction)
- d) PR (Privileges Required)

<details>
<summary>Gabarito</summary>

**Correta: c** — UI (User Interaction): o ataque precisa que a vítima clique/abra algo? Phishing = UI Required; exploit remoto autônomo = UI None.

</details>

### 12. Na priorização, um achado "crítico" reportado como falso positivo deve:

- a) Ser corrigido mesmo assim
- b) Ser suprimido com justificativa documentada e revisão periódica
- c) Ser escalado para auditoria externa
- d) Virar incidente imediatamente

<details>
<summary>Gabarito</summary>

**Correta: b** — Falso positivo confirmado sai da fila — mas com **registro do porquê** e revisão periódica: a análise pode mudar se o contexto mudar.

</details>

### 13. O que é "superfície de ataque"?

- a) O antivírus instalado
- b) O conjunto de pontos por onde o sistema pode ser atacado — endpoints, inputs, integrações, interfaces expostas
- c) O time de resposta a incidentes
- d) O perímetro físico do datacenter

<details>
<summary>Gabarito</summary>

**Correta: b** — Todo ponto de contato externo é superfície de ataque. Reduzi-la (desligar serviços, fechar portas, remover features) reduz o que precisa ser defendido.

</details>

### 14. Um SLA de remediação define:

- a) O salário do analista de segurança
- b) O prazo máximo de tratamento por criticidade — crítica em dias, média em semanas
- c) O número de pentests por ano
- d) O orçamento anual de ferramentas

<details>
<summary>Gabarito</summary>

**Correta: b** — SLA por severidade é o contrato interno de tratamento: transforma "vamos corrigir" em "crítica em X dias, alta em Y". Sem SLA, achado envelhece no backlog.

</details>

### 15. Zero Trust significa:

- a) Confiar apenas em usuários de VPN
- b) Nunca confiar por padrão — verificar explicitamente identidade, dispositivo e contexto a cada acesso, mesmo interno
- c) Desligar a internet da empresa
- d) Usar apenas redes privadas

<details>
<summary>Gabarito</summary>

**Correta: b** — "Never trust, always verify": o perímetro não confere confiança; cada acesso é autenticado e autorizado pelo contexto, não pela localização na rede.

</details>

### 16. Qual a diferença entre threat actor e threat?

- a) São sinônimos
- b) Threat actor é quem/o que executa a ameaça (pessoa, grupo, malware); threat é a possibilidade de dano que ele representa
- c) Threat actor é a falha no código
- d) Threat é o antivírus

<details>
<summary>Gabarito</summary>

**Correta: b** — O ator é o agente; a ameaça é o potencial de dano. A mesma ameaça (ex.: phishing) pode vir de atores diferentes.

</details>

### 17. Segurança como "processo contínuo" implica que:

- a) Basta um pentest por ano
- b) Controles, ameaças e ambiente mudam — exige revisão periódica, métricas e melhoria contínua, não projeto com fim
- c) Nunca se pode medir segurança
- d) Só processos manuais servem

<details>
<summary>Gabarito</summary>

**Correta: b** — O que era seguro ontem pode não ser amanhã (nova CVE, nova feature, novo vetor). Segurança é ciclo de avaliar, corrigir, medir e repetir.

</details>

### 18. Uma postura de segurança (security posture) madura se mede principalmente por:

- a) Quantidade de ferramentas compradas
- b) Capacidade de prevenir, detectar e responder — com processos, métricas e ownership definidos
- c) Número de senhas diferentes usadas
- d) Tamanho do time de TI

<details>
<summary>Gabarito</summary>

**Correta: b** — Maturidade = capacidade organizada e medida nos três tempos. Ferramenta sem processo é prateleira cheia e resultado vazio.

</details>

## Blocos 04–06 — Políticas, Produtos e Pentest

### 19. A diferença entre política, padrão e procedimento de segurança:

- a) São nomes para o mesmo documento
- b) Política = o porquê e o quê (diretriz); padrão = o obrigatório (baseline); procedimento = o como (passo a passo)
- c) Política é técnica; procedimento é jurídico
- d) Padrão é opcional; política é lei federal

<details>
<summary>Gabarito</summary>

**Correta: b** — Hierarquia: a política estabelece a direção, o padrão torna mensurável/obrigatório, o procedimento operacionaliza.

</details>

### 20. "Policy as Code" significa:

- a) Escrever políticas em PDF
- b) Codificar regras de conformidade em formato executável — pipelines verificam e bloqueiam desvios automaticamente
- c) Programar antivírus em assembly
- d) Transformar devs em auditores

<details>
<summary>Gabarito</summary>

**Correta: b** — OPA/Rego, Sentinel, SCPs: a regra vira código versionado e aplicado no pipeline — o guard rail que impede desvio por design.

</details>

### 21. Um CIS Benchmark define:

- a) O preço de ferramentas de segurança
- b) Configurações endurecidas recomendadas por consenso da indústria — o "estado seguro conhecido" de um sistema
- c) A velocidade mínima de internet
- d) O tamanho dos backups

<details>
<summary>Gabarito</summary>

**Correta: b** — CIS Benchmark = baseline de hardening auditável: serviços desligados, permissões mínimas, senhas — o padrão contra o qual o compliance check verifica.

</details>

### 22. A função principal de um WAF é:

- a) Fazer NAT entre redes
- b) Filtrar tráfego HTTP/HTTPS malicioso antes de chegar à aplicação — SQLi, XSS, padrões de ataque
- c) Criptografar o banco de dados
- d) Gerenciar senhas de usuários

<details>
<summary>Gabarito</summary>

**Correta: b** — WAF = firewall de camada 7: entende HTTP e bloqueia payloads de ataque na borda. Firewall de rede filtra IP/porta; WAF filtra **conteúdo da requisição**.

</details>

### 23. Por que WAF não elimina a necessidade de validação de entrada no código?

- a) WAF é ilegal no Brasil
- b) WAF é camada na borda — pode ser contornado, tem falsos negativos, e não conhece a lógica de negócio; a validação no código é a última linha
- c) WAF é muito caro
- d) WAF só funciona em APIs

<details>
<summary>Gabarito</summary>

**Correta: b** — Defesa em profundidade: o WAF reduz o volume de ataque, mas a aplicação ainda precisa validar — regra de negócio e casos específicos fogem do escopo do WAF.

</details>

### 24. Um scanner de segredos (ex.: gitleaks) detecta principalmente:

- a) Vulnerabilidades em dependências
- b) Credenciais, chaves e tokens commitados no código/histórico do repositório
- c) Bugs de lógica de negócio
- d) Problemas de performance

<details>
<summary>Gabarito</summary>

**Correta: b** — Varre o repositório (incluindo histórico git) por padrões de segredo: API keys, tokens, senhas — porque segredo no git, mesmo "deletado", continua no histórico.

</details>

### 25. Antes de autorizar um pentest, o que é **obrigatório**?

- a) Avisar os usuários finais
- b) Escopo definido, autorização formal por escrito e regras de engajamento — o que pode ser testado, quando e até onde
- c) Desligar os backups
- d) Instalar antivírus no atacante

<details>
<summary>Gabarito</summary>

**Correta: b** — Sem autorização formal e escopo, o "teste" é crime. Regras de engajamento definem limites: horários, sistemas fora de escopo, contatos de emergência.

</details>

### 26. Em um pentest caixa preta, o testador recebe:

- a) O código-fonte completo
- b) Credenciais de administrador
- c) Nenhuma informação interna — parte da mesma posição de um atacante externo real
- d) Acesso ao VPN corporativo

<details>
<summary>Gabarito</summary>

**Correta: c** — Caixa preta simula atacante sem conhecimento prévio: descobre sozinho. Branca = acesso total (auditoria profunda); cinza = intermediário (ex.: usuário autenticado comum).

</details>

### 27. A principal diferença entre um pentest e um scan de vulnerabilidade:

- a) O scan é manual e o pentest é automático
- b) O pentest explora ativamente com raciocínio de atacante — cadeia de falhas, lógica de negócio; o scan detecta padrões conhecidos automaticamente
- c) O scan é mais profundo
- d) O pentest não gera relatório

<details>
<summary>Gabarito</summary>

**Correta: b** — Scan = amplitude automática de achados conhecidos; pentest = profundidade humana que conecta falhas e prova impacto real. Complementares, não substitutos.

</details>

### 28. Um programa de bug bounty:

- a) Substitui todo o pentest interno
- b) Abre a superfície para pesquisadores externos acharem falhas em troca de recompensa — complemento contínuo ao pentest pontual
- c) É proibido para empresas reguladas
- d) Só funciona para vulnerabilidades físicas

<details>
<summary>Gabarito</summary>

**Correta: b** — Crowdsourcing de segurança: escopo público + recompensas = olhos contínuos sobre o alvo. Complementa, não substitui, pentest com escopo e profundidade.

</details>

### 29. Um achado de pentest corrigido exige:

- a) Nada — correção é suficiente
- b) Reteste — confirmar que a correção fecha a falha sem abrir outra
- c) Novo contrato com o pentester
- d) Mudança de tecnologia

<details>
<summary>Gabarito</summary>

**Correta: b** — Ciclo fechado: achado → correção → **reteste** validando. Sem reteste, "corrigi" é fé, não evidência.

</details>

### 30. Um relatório de pentest útil deve conter:

- a) Apenas a lista de CVEs
- b) Achados com evidência, impacto demonstrado, severidade contextualizada e recomendação de correção + resumo executivo
- c) Screenshots sem descrição
- d) Somente o que foi explorado com sucesso

<details>
<summary>Gabarito</summary>

**Correta: b** — O relatório é o produto: evidência reproduzível + risco de negócio + remediação. Resumo executivo para gestão, detalhe técnico para quem corrige.

</details>

### 31. O SCA além de CVEs também avalia:

- a) Velocidade das queries
- b) Licenças das dependências — GPL/AGPL podem criar obrigações legais para o produto
- c) Tamanho dos containers
- d) Qualidade dos comentários

<details>
<summary>Gabarito</summary>

**Correta: b** — SCA faz gestão de **composição**: vulnerabilidades **e licenças** — dependência com licença copyleft em produto proprietário é risco legal, não técnico.

</details>

### 32. A rotação automática de credenciais em um secret manager resolve qual problema?

- a) Senhas fracas dos usuários
- b) Segredos estáticos que, uma vez vazados, valem para sempre — rotação limita a janela de uso do segredo comprometido
- c) Falta de antivírus
- d) Logs muito grandes

<details>
<summary>Gabarito</summary>

**Correta: b** — Credencial rotacionada expira sozinha: mesmo vazada, seu prazo de validade é curto. Reduz drasticamente o valor do que vaza.

</details>

### 33. Por que "integridade de pipeline" importa para a segurança dos testes?

- a) Pipelines bonitos atraem talentos
- b) Se o pipeline de segurança pode ser desativado/pulado por qualquer dev, os gates viram decorativos — integridade do processo é pré-requisito dos controles
- c) Pipelines não têm relação com segurança
- d) Para economizar minutos de CI

<details>
<summary>Gabarito</summary>

**Correta: b** — Gate que qualquer um pula não é gate: proteger o próprio pipeline (permissões, obrigatoriedade dos checks) é o que sustenta todos os outros controles.

</details>

### 34. Um requisito "toda API deve responder em menos de 500ms e rejeitar payload > 1MB" é:

- a) Funcional
- b) Não funcional — restrição de qualidade (performance + segurança) sobre o comportamento
- c) Um bug
- d) Uma exceção

<details>
<summary>Gabarito</summary>

**Correta: b** — Requisitos não funcionais definem **qualidades** do sistema — e muitos são de segurança: limites de payload, timeouts, criptografia, retenção de log.

</details>

### 35. Um ambiente de homologação usado para pentest deve:

- a) Ser idêntico à produção em tudo, inclusive dados reais
- b) Reproduzir produção na arquitetura e configuração, mas com dados de teste — sem dados reais de clientes
- c) Rodar no laptop do tester
- d) Usar a mesma base de produção

<details>
<summary>Gabarito</summary>

**Correta: b** — Fidelidade de arquitetura para o teste ser válido + dados sintéticos para não vazar dado real durante um ataque simulado.

</details>

### 36. "Pentest contínuo" ou continuous testing difere do pentest anual porque:

- a) É mais barato
- b) Acompanha o ritmo de mudança do software — novas versões geram novas superfícies; teste pontual envelhece rápido
- c) Usa mais scanners
- d) Não precisa de autorização

<details>
<summary>Gabarito</summary>

**Correta: b** — Software que muda semanalmente com pentest anual = 51 semanas sem verificação humana. Contínuo (bug bounty, PTaaS, retestes por release) acompanha o ritmo.

</details>

## Blocos 07–09 — Autenticação, Documentação e Logs

### 37. O princípio do menor privilégio determina que:

- a) Todo dev tem acesso admin
- b) Cada identidade receba apenas o acesso necessário para sua função — nem mais, nem permanente
- c) Ninguém acessa nada
- d) Só o CEO aprova acessos

<details>
<summary>Gabarito</summary>

**Correta: b** — Acesso mínimo + just-in-time quando possível: limita blast radius de credencial comprometida e de insider mal-intencionado.

</details>

### 38. RBAC (Role-Based Access Control) atribui permissões a:

- a) Endereços IP
- b) Papéis/funções — o usuário herda as permissões do seu papel (analista, admin), não permissões individuais soltas
- c) Horários do dia
- d) Dispositivos físicos

<details>
<summary>Gabarito</summary>

**Correta: b** — Permissão por papel: gerencia-se o papel, não usuário a usuário. Escala melhor e facilita auditoria ("quem tem papel admin?").

</details>

### 39. OAuth 2.0 vs OpenID Connect — a diferença essencial:

- a) São sinônimos
- b) OAuth é **autorização** (delegar acesso a recursos); OIDC é **autenticação** (provar identidade) construída sobre OAuth
- c) OAuth é mais antigo que o JWT
- d) OIDC só funciona em mobile

<details>
<summary>Gabarito</summary>

**Correta: b** — Confusão clássica: OAuth autoriza ("deixo o app acessar suas fotos"), OIDC autentica ("você é fulano — ID token"). OIDC é uma camada sobre OAuth 2.0.

</details>

### 40. "MFA fatigue" (push bombing) é quando:

- a) O usuário troca de MFA toda semana
- b) O atacante dispara dezenas de notificações push até a vítima aprovar por cansaço — defesa: number matching e limite de tentativas
- c) O app de autenticação trava
- d) O SMS demora a chegar

<details>
<summary>Gabarito</summary>

**Correta: b** — O golpe explora o tapete de aprovações push. Number matching (digitar o número exibido na tela) força a vítima a **entender** o que aprova.

</details>

### 41. Uma credencial encontrada em vazamento público deve ser tratada como:

- a) Segura se tiver 8+ caracteres
- b) Comprometida — rotação imediata + revogação de sessões ativas + investigação de uso indevido
- c) Falsa até prova contrária
- d) Problema do funcionário

<details>
<summary>Gabarito</summary>

**Correta: b** — Vazou = comprometida, ponto. Rotação + revogação de sessão (o token roubado pode já estar em uso) + verificação de atividade anômala.

</details>

### 42. Documentação de runbook/runbook de incidente serve para:

- a) Substituir o time de plantão
- b) Dar o passo a passo de resposta quando o incidente acontece — quem chama, o que verifica, como contém
- c) Documentar férias da equipe
- d) Registrar bugs de interface

<details>
<summary>Gabarito</summary>

**Correta: b** — Runbook = a doc mais valiosa às 3h da manhã: resposta padronizada quando o tempo é escasso e a pressão é máxima.

</details>

### 43. Por que logs nunca devem conter senhas, tokens ou PAN/CVV em claro?

- a) Porque ocupam espaço
- b) Porque log vira alvo — quem lê log (analista, ferramenta, invasor) passa a ter as credenciais; dado sensível em log é vazamento esperando acontecer
- c) Porque logs são criptografados por padrão
- d) Porque frameworks não permitem

<details>
<summary>Gabarito</summary>

**Correta: b** — Log é agregado, copiado, exportado — o que entra nele circula. Mascarar/redigir dados sensíveis antes de logar é regra básica.

</details>

### 44. A diferença entre log, métrica e trace:

- a) São formatos do mesmo dado
- b) Log = evento pontual; métrica = valor numérico agregado no tempo; trace = jornada de uma requisição pelos serviços
- c) Métrica é um tipo de log
- d) Trace é um backup

<details>
<summary>Gabarito</summary>

**Correta: b** — Os três pilares da observabilidade se completam: log conta o fato, métrica mostra tendência, trace mostra o caminho.

</details>

### 45. Fadiga de alertas (alert fatigue) acontece quando:

- a) Os alertas são muito técnicos
- b) Volume excessivo de alertas — muitos falsos positivos — faz o time ignorar, e o alerta verdadeiro se perde no ruído
- c) O monitor fica ligado demais
- d) Os analistas dormem

<details>
<summary>Gabarito</summary>

**Correta: b** — Alarme que dispara demais é ignorado: sinal vira ruído. Calibração de thresholds e dedup são tão importantes quanto detectar.

</details>

### 46. Um SIEM agrega principalmente:

- a) Backups de servidores
- b) Logs e eventos de múltiplas fontes para correlação, detecção e investigação centralizada
- c) Senhas dos usuários
- d) Código-fonte das aplicações

<details>
<summary>Gabarito</summary>

**Correta: b** — SIEM = o cérebro da observabilidade de segurança: coleta de tudo, correlação ("login Brasil + transação Rússia"), alerta e trilha para forense.

</details>

### 47. MTTR em segurança mede:

- a) Tempo médio para escrever relatórios
- b) Tempo médio de resposta/recuperação — quão rápido a organização detecta e contém um incidente
- c) Número de tickets abertos
- d) Uptime do datacenter

<details>
<summary>Gabarito</summary>

**Correta: b** — Mean Time To Respond/Repair: KPI central de maturidade — menos importante quantos incidentes houve do que quão rápido foram contidos.

</details>

### 48. Correlação de eventos em segurança é:

- a) Apagar logs antigos
- b) Cruzar sinais de fontes diferentes — login anômalo + acesso a dados + horário atípico = incidente que nenhum evento isolado revelava
- c) Duplicar os logs
- d) Compactar arquivos de log

<details>
<summary>Gabarito</summary>

**Correta: b** — Evento isolado parece normal; **correlacionado** revela o padrão de ataque. É a função principal do SIEM e dos modelos de detecção.

</details>

### 49. Retenção de logs deve equilibrar:

- a) Apenas custo de storage
- b) Necessidade de forense e compliance × custo × privacidade — guardar o suficiente para investigar, não mais que o necessário/legal
- c) A cor dos dashboards
- d) O número de servidores

<details>
<summary>Gabarito</summary>

**Correta: b** — Pouca retenção = incidente antigo sem rastro; retenção infinita = custo + risco de LGPD. Política de retenção por tipo de log resolve.

</details>

### 50. Um documento de ADR (Architecture Decision Record) registra:

- a) O código-fonte final
- b) **Por que** uma decisão de arquitetura foi tomada — contexto, alternativas, trade-offs — preservando o raciocínio para quem vem depois
- c) O organograma da equipe
- d) O cronograma de releases

<details>
<summary>Gabarito</summary>

**Correta: b** — Código mostra o quê; ADR explica o porquê — essencial em decisões de segurança onde o trade-off precisa ser lembrado e revisitado.

</details>

### 51. Um "honey token" ou "canary token" é:

- a) Um token de API legítimo
- b) Credencial/isca falsa plantada — qualquer uso dela é, por definição, atividade maliciosa detectável
- c) Um cookie de sessão
- d) Um NFT de segurança

<details>
<summary>Gabarito</summary>

**Correta: b** — Detecção por tripwire: credencial que ninguém deveria usar + monitoramento = alerta com zero falso positivo quando tocada.

</details>

### 52. Por que timestamps de log devem estar em fuso/relógio sincronizado (NTP/UTC)?

- a) Para os logs ficarem bonitos
- b) Correlação entre sistemas exige linha do tempo comum — relógios dessincronizados tornam a investigação impossível
- c) É exigência do firewall
- d) Para reduzir o tamanho dos arquivos

<details>
<summary>Gabarito</summary>

**Correta: b** — Forense depende de ordem dos eventos: se cada servidor tem um relógio, reconstruir "o que aconteceu primeiro" é impossível.

</details>

### 53. Log estruturado (JSON) vs texto livre — a vantagem:

- a) Ocupar mais espaço
- b) Campos padronizados permitem busca, agregação e correlação automática — texto livre exige parsing frágil
- c) Ser mais legível para humanos
- d) Funcionar sem rede

<details>
<summary>Gabarito</summary>

**Correta: b** — `{"user":"x","action":"login","result":"fail"}` é consultável; "User x failed to login" exige regex. Estrutura viabiliza SIEM e automação.

</details>

### 54. "Defense in depth" falha quando:

- a) Há camadas demais
- b) As camadas compartilham a mesma falha ou são operadas pelas mesmas credenciais — diversidade real entre camadas é o que protege
- c) Os times são grandes demais
- d) O firewall é atualizado

<details>
<summary>Gabarito</summary>

**Correta: b** — Camadas redundantes de verdade são **independentes**: mesmo ponto de falha (mesma credencial, mesmo vendor) anula a profundidade.

</details>

## Blocos 10–12 — Validação, Criptografia e Testes Automatizados

### 55. Allowlist vs denylist na validação de entrada:

- a) Denylist é mais segura
- b) Allowlist (aceitar só o conhecido bom) é mais segura — denylist exige enumerar tudo que é ruim, e o atacante sempre inventa variação nova
- c) São equivalentes
- d) Allowlist só funciona com números

<details>
<summary>Gabarito</summary>

**Correta: b** — "Tudo que não é proibido é permitido" falha: o atacante encontra a variação que a denylist não cobriu. Allowlist inverte: só o explicitamente permitido passa.

</details>

### 56. A defesa fundamental contra SQL Injection é:

- a) WAF na frente
- b) Prepared statements/queries parametrizadas — dados nunca concatenados como código SQL
- c) Criptografar o banco
- d) Esconder o nome das tabelas

<details>
<summary>Gabarito</summary>

**Correta: b** — A injeção acontece porque dado vira código. Parametrização separa os dois estruturalmente — o driver trata o input como valor, nunca como instrução.

</details>

### 57. A defesa estrutural contra XSS é:

- a) Bloquear o caractere `<` no input
- b) Output encoding contextual — codificar o dado conforme o contexto de saída (HTML, atributo, JS) + CSP como rede de segurança
- c) Usar HTTPS
- d) Denylist de palavras como "script"

<details>
<summary>Gabarito</summary>

**Correta: b** — XSS é problema de **saída**, não de entrada: o dado malicioso precisa ser inerte no contexto onde é renderizado. Encoding por contexto + CSP.

</details>

### 58. Por que validação só no front-end é insuficiente?

- a) Porque front-end é lento
- b) Porque o atacante bypassa o front — requisições diretas à API ignoram qualquer validação de UI; o back-end é quem deve validar
- c) Porque JavaScript é inseguro
- d) Porque o usuário desabilita CSS

<details>
<summary>Gabarito</summary>

**Correta: b** — Front valida **experiência**; back valida **segurança**. curl/Postman não passam pelo seu JavaScript — só o servidor é fronteira real.

</details>

### 59. Validação segura de upload de arquivo deve verificar:

- a) Apenas a extensão (.jpg)
- b) Tipo real (magic bytes), tamanho, conteúdo — e servir fora do contexto de execução, com nome sanitizado
- c) Apenas o tamanho
- d) O nome do arquivo apenas

<details>
<summary>Gabarito</summary>

**Correta: b** — Extensão se forja; magic bytes revelam o tipo real. Web shell disfarçado de .jpg é vetor clássico de RCE via upload.

</details>

### 60. Criptografia simétrica × assimétrica — quando usar cada uma?

- a) Simétrica para tudo, sempre
- b) Assimétrica para troca de chaves/assinatura (chave pública+privada); simétrica para dados em volume (rápida) — o TLS usa as duas combinadas
- c) Assimétrica é sempre melhor
- d) Simétrica é obsoleta

<details>
<summary>Gabarito</summary>

**Correta: b** — Híbrido: assimétrica resolve o problema da troca da chave (handshake); simétrica carrega o payload com velocidade (AES).

</details>

### 61. Por que senhas devem usar salt + algoritmo lento (bcrypt/argon2) em vez de MD5/SHA-1?

- a) Porque MD5 é antigo
- b) Salt derrota rainbow tables e hash lento encarece brute force — MD5/SHA-1 são rápidos demais: bilhões de tentativas por segundo em GPU
- c) Porque SHA-1 gera hash menor
- d) Porque bcrypt é mais bonito

<details>
<summary>Gabarito</summary>

**Correta: b** — Hash de senha precisa ser **caro de computar**: argon2/bcrypt/PBKDF2 com salt único por senha fazem cada tentativa custar — GPU rápida não ajuda o atacante.

</details>

### 62. O papel de um KMS/HSM na criptografia é:

- a) Criptografar mais rápido
- b) Gerenciar o ciclo de vida das chaves com segurança — geração, armazenamento, rotação, revogação — sem que a chave saia do cofre
- c) Fazer backup dos dados
- d) Assinar e-mails

<details>
<summary>Gabarito</summary>

**Correta: b** — Criptografia boa com chave mal gerida = nada. KMS/HSM centraliza a proteção da **chave**, o ativo mais crítico do esquema.

</details>

### 63. Dados "em uso" (em processamento na memória) formam o terceiro estado — por que são difíceis de proteger?

- a) Porque não existem
- b) Porque para serem processados precisam estar em claro na memória — confidencial computing/secure enclaves tentam cobrir essa lacuna
- c) Porque ninguém os acessa
- d) Porque só existem em mainframes

<details>
<summary>Gabarito</summary>

**Correta: b** — Trânsito (TLS) e descanso (AES) são resolvidos; em uso é a fronteira — TEEs/enclaves permitem processar sem expor nem ao SO.

</details>

### 64. Tokenização (substituir PAN por token sem relação matemática) difere de criptografia porque:

- a) É mais fraca
- b) O token não pode ser revertido sem o vault de mapeamento — quem rouba o token rouba nada (modelo usado por Apple Pay/PCI)
- c) É mais cara
- d) Só funciona em cartões

<details>
<summary>Gabarito</summary>

**Correta: b** — Criptografia reversível precisa da chave; token é substituição sem relação matemática — o mapeamento mora no vault. Interceptar token não revela o PAN.

</details>

### 65. JWT seguro exige cuidado com:

- a) O nome do token
- b) Algoritmo fixo (rejeitar "none"), expiração curta, validação de assinatura e audience — token JWT é credencial que circula
- c) O tamanho do header
- d) A cor do payload

<details>
<summary>Gabarito</summary>

**Correta: b** — JWT mal configurado é vetor clássico: aceitar `alg:none`, não validar assinatura, exp longo = credencial falsificável. Token = senha portátil.

</details>

### 66. Um falso positivo do SAST deve ser:

- a) Corrigido mesmo assim
- b) Marcado como FP com justificativa e revisado periodicamente — ferramentas evoluem e o contexto muda
- c) Deletado do código
- d) Ignorado para sempre

<details>
<summary>Gabarito</summary>

**Correta: b** — Triagem honesta: registrar o porquê do descarte evita reanálise futura e permite revisitar se o contexto mudar (novo uso do código, novo vetor).

</details>

### 67. Para cobrir endpoints autenticados no DAST, é necessário:

- a) Desligar a autenticação
- b) Configurar credenciais/mecanismo de sessão no scanner — sem isso ele só testa a superfície pública
- c) Usar só IAST
- d) Rodar mais de uma vez

<details>
<summary>Gabarito</summary>

**Correta: b** — O DAST só testa onde entra: sem auth configurada, toda a área logada fica invisível — e é lá que moram as falhas de autorização.

</details>

### 68. Scan de containers (Trivy/Grype) analisa:

- a) O tráfego de rede do container
- b) Pacotes do SO e dependências dentro da imagem — CVEs no que você empacota, não só no seu código
- c) A velocidade do Docker
- d) O YAML do docker-compose apenas

<details>
<summary>Gabarito</summary>

**Correta: b** — A imagem herda o SO base: openssl vulnerável na imagem = CVE no seu deploy. Scan de imagem é SCA para o container.

</details>

### 69. "Quality gate" de segurança no pipeline é:

- a) O firewall do datacenter
- b) Threshold que decide se o build passa — ex.: crítica/alta quebra, média alerta, baixa registra
- c) O botão de deploy
- d) O lint do código

<details>
<summary>Gabarito</summary>

**Correta: b** — O gate transforma achado em decisão automática: cruzou o threshold de severidade = build bloqueado, sem depender de alguém lembrar de olhar.

</details>

### 70. O scan incremental do SAST analisa:

- a) Todo o código sempre
- b) O diff + closure de dependências — arquivos alterados e os que se relacionam com eles
- c) Apenas os comentários novos
- d) Os arquivos maiores

<details>
<summary>Gabarito</summary>

**Correta: b** — Velocidade no dia a dia: só o que mudou + contexto de dependência. O full periódico garante que nada fique para trás.

</details>

### 71. `terraform plan` + Checkov no pipeline permite:

- a) Aplicar a infra mais rápido
- b) Detectar configurações inseguras no IaC **antes** de qualquer recurso ser provisionado
- c) Reduzir o custo de cloud
- d) Fazer rollback automático

<details>
<summary>Gabarito</summary>

**Correta: b** — O plano mostra o que será criado; o scan de IaC sobre ele/barreiras de PR pega security group aberto, bucket público — antes de existir na nuvem.

</details>

### 72. Por que a cobertura do DAST em SPA/frontend pesado depende do tipo de crawler?

- a) Crawlers não gostam de JavaScript
- b) Crawler que não executa JS não vê rotas/endpoints gerados no cliente — SPA exige crawler com browser engine real
- c) SPA não tem vulnerabilidades
- d) Crawlers só funcionam em HTTP/1

<details>
<summary>Gabarito</summary>

**Correta: b** — Aplicação que monta a UI no navegador esconde endpoints de um crawler HTML clássico — cobertura exige engine que execute o JS.

</details>

### 73. Um achado crítico do pentest deve entrar na fila de correção:

- a) No próximo trimestre
- b) Conforme SLA por criticidade — tratado com a mesma disciplina de qualquer vulnerabilidade crítica
- c) Só se o cliente reclamar
- d) Após o próximo pentest

<details>
<summary>Gabarito</summary>

**Correta: b** — Pentest gera achados que seguem o mesmo pipeline de remediação: prioridade por risco, SLA por criticidade, reteste para fechar.

</details>

### 74. "Shift left" no SAST significa:

- a) Rodar SAST só no fim do sprint
- b) Feedback de segurança o mais cedo possível — IDE, pre-commit, PR — antes de o código entrar na base
- c) Rodar SAST só em produção
- d) Desligar o SAST do CI

<details>
<summary>Gabarito</summary>

**Correta: b** — Quanto mais cedo o dev vê o problema (plugin de IDE, check de PR), mais barato: corrigir antes do commit > corrigir depois do merge.

</details>

## Blocos 13–14 — Threat Modeling e Prevenção à Fraudes

### 75. Uma "trust boundary" (fronteira de confiança) em um DFD marca:

- a) O limite do diagrama
- b) Onde dados cruzam entre zonas de confiança diferentes — usuário→app, app→API externa — e onde a validação/autenticação é obrigatória
- c) A borda do data center
- d) O fim do escopo do pentest

<details>
<summary>Gabarito</summary>

**Correta: b** — Cruzar fronteira de confiança = ponto onde o dado deixa seu controle: ali mora a ameaça e ali devem estar os controles.

</details>

### 76. No STRIDE, o "R" (Repudiation) é mitigado principalmente por:

- a) Criptografia
- b) Logs de auditoria e não-repúdio — registro que impede o agente de negar a ação que fez
- c) Rate limiting
- d) WAF

<details>
<summary>Gabarito</summary>

**Correta: b** — STRIDE mapeia ameaça→controle: repúdio (negar que fez) se resolve com **auditoria confiável** — log assinado/imutável que prova a ação.

</details>

### 77. "Abuse case" difere de "use case" porque:

- a) É documentado em inglês
- b) Descreve como o sistema pode ser **abusado** — o caminho do atacante, não o do usuário legítimo — usado na modelagem para pensar como adversário
- c) Só existe em bancos
- d) É mais longo

<details>
<summary>Gabarito</summary>

**Correta: b** — Use case = jornada feliz; abuse case = "e se o ator quiser o pior?" — inverte a perspectiva para mapear ameaças no requisito.

</details>

### 78. Quem deve participar da modelagem de ameaças?

- a) Apenas o time de segurança
- b) Grupo multidisciplinar — devs conhecem o código, produto conhece o negócio, segurança conhece as ameaças: ninguém sozinho vê tudo
- c) Apenas o tech lead
- d) Consultoria externa apenas

<details>
<summary>Gabarito</summary>

**Correta: b** — Ameaças moram nas interseções: dev vê o técnico, PO vê o abuso de negócio, segurança traz o padrão de ataque. Modelagem é esporte coletivo.

</details>

### 79. A quarta pergunta do framework ("Fizemos um bom trabalho?") serve para:

- a) Encerrar a reunião
- b) Validar se as mitigações bastam e o modelo está completo — revisão do próprio processo, não do código
- c) Medir produtividade do time
- d) Documentar bugs

<details>
<summary>Gabarito</summary>

**Correta: b** — É a retrospectiva da modelagem: as mitigações cobrem as ameaças? Falta algo? Sem essa verificação, o modelo vira checklist cego.

</details>

### 80. SIM swap é um ataque que:

- a) Rouba o celular físico
- b) Transfere o número da vítima para chip controlado pelo fraudador — intercepta SMS de verificação e reseta senhas
- c) Clona o WhatsApp via QR
- d) Instala malware no app

<details>
<summary>Gabarito</summary>

**Correta: b** — O SMS deixa de chegar para a vítima e passa a chegar para o golpista: toda autenticação baseada em SMS cai junto. Defesa: autenticação por app/hardware, não SMS.

</details>

### 81. "Quishing" é:

- a) Phishing por telefone
- b) Phishing via QR code — o código esconde a URL maliciosa do olho e dos filtros de e-mail
- c) Golpe de investimento
- d) Spam de SMS

<details>
<summary>Gabarito</summary>

**Correta: b** — QR não pode ser "lido" antes de escanear: contorna análise de link e explora a confiança no formato (estacionamentos, faturas, cardápios falsos).

</details>

### 82. BEC (Business Email Compromise) ataca:

- a) O firewall da empresa
- b) A confiança em processos corporativos — e-mail falso de "executivo" ou "fornecedor" induzindo transferência ou troca de dados bancários
- c) O DNS da organização
- d) Os backups

<details>
<summary>Gabarito</summary>

**Correta: b** — CEO fraud/falso fornecedor: engenharia social empresarial — nenhum malware, só a cadeia de aprovação manipulada. Uma das fraudes mais caras do mundo (FBI IC3).

</details>

### 83. Deepfake e IA generativa mudam o cenário de fraude porque:

- a) Tornam golpes impossíveis
- b) Permitem voz, rosto e texto verossímeis — a "prova" de que é o gerente/parente/colega deixa de ser confiável
- c) Só afetam celebridades
- d) Eliminam a necessidade de MFA

<details>
<summary>Gabarito</summary>

**Correta: b** — Voz do "diretor" e vídeo do "CEO" já enganaram funcionários reais. A barreira técnica da impostura caiu — verificação por canal secundário vira obrigação.

</details>

### 84. Uma "money mule" (mula de dinheiro) é:

- a) Um malware financeiro
- b) Pessoa que empresta/vende a conta para movimentar dinheiro roubado — em teoria vítima ou cúmplice do esquema de triangulação
- c) Um tipo de criptomoeda
- d) Um cargo no banco

<details>
<summary>Gabarito</summary>

**Correta: b** — Versão humana da conta laranja: "ganhe dinheiro fácil cedendo sua conta". Quem empresta responde por facilitar a lavagem.

</details>

### 85. Por que o Pix exige conferir o **nome do recebedor** antes de confirmar?

- a) Porque o Pix cobra taxa
- b) Porque é a única verificação real de destino — QR, chave e site podem ser falsos, mas o nome exibido na confirmação mostra quem realmente recebe
- c) Porque o nome muda o valor
- d) É só uma formalidade

<details>
<summary>Gabarito</summary>

**Correta: b** — No falso e-commerce, tudo pode parecer legítimo menos o recebedor — é a última chance do usuário perceber que está pagando a estranho.

</details>

### 86. Um alerta contextualizado na jornada ("esta conta de destino já foi denunciada") é exemplo de qual pilar?

- a) Prevenção
- b) Detecção — intervenção em tempo real, no momento da decisão do usuário
- c) Remediação
- d) Educação genérica

<details>
<summary>Gabarito</summary>

**Correta: b** — A intervenção acontece **durante** a transação, alimentada por sinais de risco — a detecção materializada na jornada do cliente.

</details>

### 87. Biometria comportamental detecta fraude porque:

- a) Tira foto do usuário
- b) Analisa como a pessoa usa o dispositivo — movimento, digitação, navegação — padrão que o golpista não replica mesmo com credencial correta
- c) Lê a digital do ladrão
- d) Grava a tela

<details>
<summary>Gabarito</summary>

**Correta: b** — Credencial se rouba; comportamento não. Giroscópio, ritmo de digitação e padrão de toque identificam quem realmente está operando.

</details>

### 88. A diferença entre chargeback (cartão) e Pix no contexto de fraude:

- a) Pix é mais seguro por natureza
- b) Cartão tem mecanismo de contestação/chargeback; Pix é liquidação instantânea e definitiva — quando cai, o dinheiro já era
- c) Cartão não tem proteção
- d) Pix só funciona no banco emissor

<details>
<summary>Gabarito</summary>

**Correta: b** — A reversibilidade é a diferença que muda tudo: cartão tem camada de disputa; Pix não — por isso detecção e alertas na jornada são tão críticos nele.

</details>

### 89. "Insider threat" (ameaça interna) é particularmente difícil porque:

- a) Insiders são sempre descobertos
- b) O agente já tem acesso legítimo e conhecimento interno — a detecção depende de anomalia comportamental, não de barreira de entrada
- c) Só existe em grandes empresas
- d) Não deixa rastros

<details>
<summary>Gabarito</summary>

**Correta: b** — O insider passa por todas as portas com credencial válida. Menor privilégio + segregação de funções + monitoramento comportamental são a resposta.

</details>

### 90. Segregação de funções (SoD) previne fraude ao:

- a) Separar os times em prédios diferentes
- b) Exigir que ações sensíveis precisem de duas pessoas — quem cria não aprova, quem aprova não executa
- c) Proibir home office
- d) Usar dois firewalls

<details>
<summary>Gabarito</summary>

**Correta: b** — Ninguém sozinho deve poder executar uma fraude completa: criar + aprovar + executar em mãos diferentes força conluio para fraudar.

</details>

### 91. Por que dados vazados de breaches antigas continuam alimentando golpes?

- a) Porque dados expiram rápido
- b) Bases vazadas circulam de graça — CPF, nome, e-mail, histórico são a matéria-prima que dá verossimilhança à abordagem do golpista
- c) Porque são dados falsos
- d) Porque as empresas revendem

<details>
<summary>Gabarito</summary>

**Correta: b** — A "preparação" do funil se alimenta de vazamentos públicos: o golpista que cita seus dados parece legítimo — e seus dados já vazaram.

</details>

### 92. A lição do caso Bybit para times de desenvolvimento:

- a) Criptomoedas são inseguras
- b) A supply chain de software é vetor real — dependências e ferramentas comprometidas atacam o dev, não só o usuário final
- c) Multisig não funciona
- d) GitHub é perigoso

<details>
<summary>Gabarito</summary>

**Correta: b** — O maior roubo de cripto não atacou a exchange diretamente: comprometeu o **desenvolvedor da ferramenta** — auditoria de dependências e consciência de ES no time técnico.

</details>

## Conteúdo Externo e Transversal

### 93. No OWASP Top 10 (2021), a categoria nº 1 é:

- a) Injection
- b) Broken Access Control — falhas de autorização são o problema mais prevalente e impactante
- c) Cryptographic Failures
- d) Security Misconfiguration

<details>
<summary>Gabarito</summary>

**Correta: b** — Broken Access Control subiu ao topo: endpoints sem checagem de permissão, IDOR, elevação de privilégio — o problema mais comum em aplicações web.

</details>

### 94. O MITRE ATT&CK é:

- a) Um antivírus
- b) Uma base de conhecimento de táticas e técnicas de adversários reais — organiza o comportamento do atacante (recon → acesso inicial → persistência → …)
- c) Uma certificação
- d) Um banco de dados de CVEs

<details>
<summary>Gabarito</summary>

**Correta: b** — ATT&CK mapeia **como** os atacantes operam, fase a fase, com técnicas observadas em ataques reais — referência para detecção e threat intel.

</details>

### 95. A Cyber Kill Chain (Lockheed Martin) organiza o ataque em:

- a) Apenas uma fase
- b) Etapas sequenciais — recon, armação, entrega, exploração, instalação, C2, ações — quebrar qualquer elo desfaz a cadeia
- c) Categorias de vulnerabilidade
- d) Níveis de senha

<details>
<summary>Gabarito</summary>

**Correta: b** — O valor do modelo: defesa eficaz em **qualquer** elo interrompe o ataque inteiro — não precisa bloquear tudo, precisa quebrar uma etapa.

</details>

### 96. Sob a LGPD, "dado pessoal sensível" inclui:

- a) Nome e e-mail
- b) Origem racial, saúde, biometria, dados de menores — categoria especial com proteção reforçada e bases legais restritas
- c) Telefone comercial
- d) IP de acesso

<details>
<summary>Gabarito</summary>

**Correta: b** — A LGPD separa dado pessoal (identificável) de **sensível** (discriminação potencial: saúde, raça, biometria, criança) — proteção diferenciada para o segundo.

</details>

### 97. Um "security champion" é:

- a) O hacker da equipe
- b) Membro do time de dev com papel de ponte para segurança — leva a cultura para dentro do squad, sem ser o responsável técnico formal
- c) O CISO
- d) O fornecedor de ferramentas

<details>
<summary>Gabarito</summary>

**Correta: b** — Escala a segurança onde o AppSec não chega: um dev por squad que conhece os dois lados e levanta a régua do time no dia a dia.

</details>

### 98. "Assume breach" (assumir comprometimento) é o princípio de:

- a) Desistir de segurança
- b) Projetar defesas presumindo que o atacante já está dentro — minimizar movimento lateral, segmentar, monitorar anomalias internas
- c) Fazer backup diário
- d) Contratar seguro

<details>
<summary>Gabarito</summary>

**Correta: b** — Pilares do zero trust: em vez de confiar no perímetro, assume que ele caiu — então contém o dano com segmentação e detecção interna.

</details>

### 99. OWASP SAMM e NIST CSF são usados para:

- a) Criptografar dados
- b) Medir e estruturar a **maturidade** do programa de segurança — framework de capacidades, não lista de bugs
- c) Fazer pentest
- d) Configurar firewall

<details>
<summary>Gabarito</summary>

**Correta: b** — São frameworks de **programa**: onde a organização está, para onde vai, o que priorizar — a resposta "somos maduros?" sai daqui, não de um scan.

</details>

### 100. A lição final da trilha Foundation sobre o papel do security engineer:

- a) Instalar todas as ferramentas possíveis
- b) Segurança é multidisciplinar e contínua — técnica + processo + pessoas: pentest e MFA não bastam sem pensar a jornada, o usuário e o negócio
- c) Tudo se resolve com IA
- d) Basta seguir o checklist

<details>
<summary>Gabarito</summary>

**Correta: b** — O fio condutor dos 14 blocos: segurança é sistema — tecnologia, cultura, processo e usuário final. O security engineer orquestra, não só configura.

</details>

---

## Mapa de revisão rápida

| Bloco | Temas cobertos |
|---|---|
| **01–03** | CIA triad aplicada, ativo, tratamento de risco (aceitar/mitigar/transferir/evitar), economia do defeito, obscuridade, vetores CVSS, falso positivo, superfície, SLA, zero trust, posture |
| **04–06** | Política×padrão×procedimento, policy-as-code, CIS, WAF, secret scanning, escopo/autorização de pentest, caixas, bug bounty, reteste, SCA+licenças, rotação de segredos, integridade de pipeline |
| **07–09** | Menor privilégio, RBAC, OAuth×OIDC, MFA fatigue, credencial vazada, runbook, ADR, dados sensíveis em log, pilares da observabilidade, alert fatigue, SIEM, MTTR, correlação, retenção, NTP, log estruturado, honey token |
| **10–12** | Allowlist, prepared statements, output encoding, front×back, upload, simétrica×assimétrica, salt+hash lento, KMS/HSM, dados em uso, tokenização, JWT, FP do SAST, DAST autenticado, scan de container, quality gate, incremental, IaC scan, crawler SPA |
| **13–14** | Trust boundary, STRIDE→controle, abuse case, equipe multidisciplinar, revisão do modelo, SIM swap, quishing, BEC, deepfake, money mule, Pix destinatário, alerta na jornada, biometria comportamental, chargeback×Pix, insider threat, SoD, dados de breach, supply chain |
| **Externo** | OWASP Top 10, MITRE ATT&CK, kill chain, LGPD sensível, security champion, assume breach, SAMM/CSF, multidisciplinaridade |

:::tip Métrica de aprovação
Acertou **80+**? Trilha Foundation dominada. Abaixo disso, revisite os blocos onde errou usando o [resumo geral](/docs/foundation/conclusao/resumo-geral) — cada tema aponta para o bloco correspondente.
:::

## Referências oficiais

- [OWASP Top 10](https://owasp.org/www-project-top-ten/) · [OWASP ASVS](https://owasp.org/www-project-application-security-verification-standard/)
- [MITRE ATT&CK](https://attack.mitre.org/) · [Lockheed Martin — Cyber Kill Chain](https://www.lockheedmartin.com/en-us/capabilities/cyber/cyber-kill-chain.html)
- [NIST Cybersecurity Framework](https://www.nist.gov/cyberframework) · [OWASP SAMM](https://owaspsamm.org/)
- [CVSS v4.0](https://www.first.org/cvss/) · [LGPD — ANPD](https://www.gov.br/anpd/pt-br)
