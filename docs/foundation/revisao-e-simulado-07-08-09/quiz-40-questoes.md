---
sidebar_position: 2
title: "Quiz de Revisão — 40 Questões"
sidebar_label: "✍️  Quiz — 40 Questões"
description: Simulado de 40 questões cobrindo os blocos 07–09 — Autenticação e Controle de Acesso, Documentação Eficaz de Projetos e Tratamento de Logs e Observabilidade — com gabarito comentado
---

# Quiz de Revisão — 40 Questões

:::note Como usar
40 questões de múltipla escolha cobrindo os três blocos finais da Foundation: **Autenticação e Controle de Acesso (07)**, **Documentação Eficaz de Projetos (08)** e **Tratamento de Logs e Observabilidade (09)**. Responda antes de abrir o gabarito colapsável — quem acerta a maioria aqui passa tranquilo em avaliações sobre o mesmo conteúdo.
:::

## Bloco 07 — Autenticação e Controle de Acesso

### 1. O que o secret management gerencia?

- a) Apenas senhas de usuários em um cofre estático
- b) O ciclo completo de armazenar, proteger, fornecer e rotacionar segredos em runtime — senhas, strings de conexão, chaves de API, tokens e certificados
- c) Somente certificados TLS de servidores web
- d) Apenas o backup das credenciais da equipe

<details>
<summary>Gabarito</summary>

**Correta: b** — Secret management não é "cofre de senhas": é o ciclo de vida completo dos segredos, incluindo rotação e expiração automáticas.

</details>

### 2. O que é o "loop de segredos"?

- a) Um erro de rotação que repete a mesma senha
- b) Um tipo de ataque que testa credenciais em sequência
- c) O problema de precisar de um segredo para proteger outro segredo, indefinidamente
- d) Um log que registra o mesmo evento várias vezes

<details>
<summary>Gabarito</summary>

**Correta: c** — Guardar um segredo requer outro segredo... ad infinitum. É por isso que a aplicação deve se autenticar no cofre por **identidade** (AD, token de IdP), e não por outra credencial armazenada.

</details>

### 3. Por que criptografar o arquivo de configuração (ex.: `web.config`) **não resolve** o problema dos segredos?

- a) Porque a criptografia deixa a aplicação lenta
- b) Porque a chave de descriptografia também precisa estar no servidor — recria o loop de segredos
- c) Porque arquivos de configuração não aceitam criptografia
- d) Porque o fornecedor do servidor proíbe

<details>
<summary>Gabarito</summary>

**Correta: b** — Se a credencial e a chave que a protege moram no mesmo lugar, quem compromete o servidor leva as duas. O segredo continua exposto — só mudou de formato.

</details>

### 4. Como uma aplicação deve provar sua identidade ao secret manager?

- a) Com uma chave de autenticação gravada no código-fonte
- b) Com usuário de rede (Active Directory) ou token emitido por Identity Provider
- c) Enviando a senha do administrador do cofre
- d) Qualquer aplicação na mesma rede já é confiável, sem autenticação

<details>
<summary>Gabarito</summary>

**Correta: b** — Identidade primeiro, segredo depois: o manager autentica a aplicação (AD/IdP) e entrega **somente os segredos autorizados** dela. Chave hardcoded ⚠️ recria o problema original.

</details>

### 5. O que caracteriza o controle granular de acesso em um secret manager?

- a) Todos os segredos ficam num único namespace compartilhado
- b) Segredos organizados em diretórios/namespaces com políticas por operação — ler, gravar, rotacionar, excluir
- c) Apenas o administrador pode ler qualquer segredo
- d) O acesso é liberado por tempo indeterminado após o primeiro login

<details>
<summary>Gabarito</summary>

**Correta: b** — Granularidade = separar segredos por contexto e definir operações permitidas por política: só o grupo "Aplicações Críticas" acessa senhas de produção, por exemplo.

</details>

### 6. Qual é a sequência correta da rotação automática de credenciais?

- a) Invalida a antiga → gera nova → armazena → atualiza o sistema
- b) Nova credencial → armazena no cofre → atualiza o sistema-alvo → invalida a antiga
- c) Atualiza o sistema → notifica o usuário → apaga o cofre → reinicia a aplicação
- d) Envia a nova chave por e-mail → o responsável troca manualmente → arquiva a antiga

<details>
<summary>Gabarito</summary>

**Correta: b** — `nova credencial → armazena → atualiza o sistema-alvo → invalida a antiga`. Elimina credenciais comprometidas ou esquecidas em uso contínuo.

</details>

### 7. Por que variável de ambiente **não substitui** um secret manager?

- a) Porque variáveis de ambiente não funcionam em containers
- b) Porque continuam visíveis no ambiente do processo, sem rotação automática nem políticas por identidade — falsa sensação de segurança
- c) Porque variáveis de ambiente são sempre criptografadas por padrão
- d) Porque o sistema operacional bloqueia seu uso em produção

<details>
<summary>Gabarito</summary>

**Correta: b** — Comparada ao manager, a variável de ambiente tem criptografia e rotação manuais e exposição maior. "Escondida" ≠ protegida.

</details>

### 8. Situação: um desenvolvedor commitou uma chave de API válida em um repositório Git. Qual é a ação imediata correta?

- a) Renomear a variável no próximo commit
- b) Apenas apagar a linha do código — o histórico não importa
- c) Revogar/rotacionar o segredo (assumir que vazou) e remover o commit do histórico
- d) Tornar o repositório privado e seguir o desenvolvimento

<details>
<summary>Gabarito</summary>

**Correta: c** — Uma vez commitado, o segredo deve ser considerado comprometido (bots varrem commits continuamente). **Rotacionar é o mais crítico**; limpar o histórico reduz exposição, mas caches e clones já podem ter copiado.

</details>

### 9. Na analogia da porta, o que autenticação e autorização representam?

- a) Autenticação = o que a chave abre; autorização = a chave
- b) Autenticação = a chave (quem é você); autorização = o que a chave abre (o que você pode fazer)
- c) As duas são a mesma etapa do processo de login
- d) Autenticação acontece depois da autorização

<details>
<summary>Gabarito</summary>

**Correta: b** — Só quem tem a chave entra; quem entra só acessa as salas permitidas. Autenticação valida identidade; autorização concede permissões **depois**.

</details>

### 10. Quais são os três fatores de autenticação e o que diferencia 2FA de MFA?

- a) Senha, PIN e captcha — 2FA e MFA são sinônimos
- b) Algo que você tem, sabe e é — 2FA combina dois fatores (ex.: sabe + tem); MFA combina os três
- c) Biometria, IP e dispositivo — MFA dispensa senha
- d) Login, logout e sessão — 2FA é a versão mais antiga do MFA

<details>
<summary>Gabarito</summary>

**Correta: b** — Tem (token/smartphone), sabe (senha/PIN), é (biometria). `2FA` = senha + código no app; `MFA` = senha + autenticador + face.

</details>

### 11. Por que nem mesmo o MFA é considerado infalível?

- a) Porque usuários sempre desativam o segundo fator
- b) Porque celular ou e-mail comprometido pode anular o 2FA, e deepfakes pressionam a biometria — camadas ajudam, nenhuma resolve sozinha
- c) Porque o MFA só funciona em horário comercial
- d) Porque o MFA exige hardware dedicado em todos os casos

<details>
<summary>Gabarito</summary>

**Correta: b** — Fatores compartilham pontos de falha: se o dispositivo do segundo fator está comprometido, o fator está comprometido. Defesa em profundidade continua necessária.

</details>

### 12. Qual é a diferença entre os status HTTP 401 e 403?

- a) São equivalentes — os dois indicam falha de login
- b) 401 = recurso não encontrado; 403 = erro interno do servidor
- c) 401 = não autenticado ("quem é você?"); 403 = autenticado mas sem autorização ("sei quem você é, mas não pode")
- d) 401 é temporário; 403 é sempre permanente

<details>
<summary>Gabarito</summary>

**Correta: c** — 401 cobra identidade; 403 confirma identidade e nega permissão. A distinção autenticação × autorização aparecendo no protocolo HTTP.

</details>

### 13. Situação: um usuário faz login com sucesso, mas recebe `403 Forbidden` ao abrir o módulo de relatórios gerenciais. O que está acontecendo?

- a) A senha expirou
- b) A sessão é inválida e ele precisa logar de novo
- c) O usuário está autenticado, mas não tem autorização para aquele recurso
- d) O servidor está fora do ar

<details>
<summary>Gabarito</summary>

**Correta: c** — Login OK + `403` = identidade validada, permissão negada. As permissões (leitura/escrita/exclusão) variam por função, cargo, grupo, tempo ou local.

</details>

### 14. Por que tokens de sessão (ex.: JWT) têm tempo de expiração?

- a) Para economizar espaço no banco de dados
- b) Para forçar o usuário a pagar renovação
- c) Para que uma sessão vazada não valha para sempre — reautenticação periódica limita a janela de abuso
- d) Para tornar o login mais rápido

<details>
<summary>Gabarito</summary>

**Correta: c** — O token carrega sessão + permissões; a expiração limita o dano de um sequestro de sessão e obriga revalidação periódica da identidade.

</details>

### 15. O que é a autenticação mútua entre serviços/APIs?

- a) Quando dois usuários dividem a mesma senha
- b) Quando ambos os lados da comunicação provam suas identidades — o chamador também se autentica, via certificados ou chaves privadas
- c) Quando a API aceita qualquer chamada da rede interna
- d) Quando o cliente armazena o certificado do servidor

<details>
<summary>Gabarito</summary>

**Correta: b** — Validar a identidade do *chamador* é a base da segurança de APIs. Faz parte dos controles complementares junto com restrições por IP, VPN e geografia.

</details>

## Bloco 08 — Documentação Eficaz de Projetos

### 16. Por que a documentação é comparada a um seguro de carro?

- a) Porque é cara e obrigatória por lei
- b) Porque parece burocrática e sem valor imediato — desnecessária até o dia do acidente, quando vira a diferença entre resposta rápida e caos
- c) Porque precisa ser renovada anualmente
- d) Porque só o jurídico entende sua utilidade

<details>
<summary>Gabarito</summary>

**Correta: b** — A analogia captura o problema central: o valor da documentação só aparece na crise — e quem não documentou paga o preço com juros.

</details>

### 17. Qual problema fundamental a documentação resolve em um time?

- a) Elimina a necessidade de code review
- b) Torna o conhecimento do sistema independente de indivíduos — em crise, todos sabem onde buscar o que precisam
- c) Substitui os testes automatizados
- d) Garante que o sistema nunca falhe

<details>
<summary>Gabarito</summary>

**Correta: b** — "Ninguém sabe tudo", nem nos times maduros. Documentar garante informação acessível a todos e resposta rápida quando importa.

</details>

### 18. Quais itens compõem o mínimo viável de documentação de uma aplicação?

- a) Apenas o código-fonte comentado
- b) Objetivo, stack, hospedagem, logs, responsável, integrações e fluxo de dados (DFD)
- c) Somente o manual do usuário final
- d) Licenças de software e contratos de fornecedores

<details>
<summary>Gabarito</summary>

**Correta: b** — Os 7 itens respondem: o que faz, com o que foi feita, onde roda, onde estão os logs, quem responde, com quem conversa e como os dados fluem.

</details>

### 19. Qual é a divisão de conteúdo entre `README.md` e `SECURITY.md`?

- a) README para o público externo; SECURITY apenas para o jurídico
- b) README = objetivo, tecnologias e resumo; SECURITY = logs, conexões, fluxos e responsáveis
- c) Os dois arquivos têm o mesmo conteúdo em formatos diferentes
- d) README para dados sensíveis; SECURITY para dados públicos

<details>
<summary>Gabarito</summary>

**Correta: b** — Arquivos simples bastam: o README apresenta a aplicação; o SECURITY guarda o que a resposta a incidentes precisa — logs, conexões, fluxos e responsáveis.

</details>

### 20. Qual é o custo real da ausência de documentação durante um incidente grave?

- a) Nenhum — a ausência de documentação agiliza a resposta
- b) O time gasta 2–3 dias só para descobrir o que a aplicação faz, onde estão os logs e quem é o responsável — negligência que amplifica o impacto
- c) Apenas custo de horas extras da equipe de segurança
- d) O incidente é automaticamente reclassificado como baixa prioridade

<details>
<summary>Gabarito</summary>

**Correta: b** — Cada dia de descoberta é um dia a mais de incidente ativo. O que não foi documentado no desenvolvimento é cobrado na emergência.

</details>

### 21. Qual prática caracteriza a documentação contínua?

- a) Uma sprint exclusiva para documentar tudo ao final do projeto
- b) Documentar somente quando a auditoria solicitar
- c) `faz → documenta → testa → documenta` — reservando 10–20% da sprint para isso
- d) Contratar um redator técnico para o go-live

<details>
<summary>Gabarito</summary>

**Correta: c** — Documentar no fim do projeto = documentar nunca. A disciplina é incremental: cada entrega carrega sua documentação junto.

</details>

### 22. Situação: um desenvolvedor novo não sabe onde estão os logs da aplicação nem com quais APIs ela se comunica. Qual é o problema principal?

- a) Falta de conhecimento técnico do desenvolvedor
- b) Falta de documentação sobre o sistema — a informação existe só na cabeça de alguém
- c) Erro na configuração do pipeline
- d) Excesso de testes automatizados

<details>
<summary>Gabarito</summary>

**Correta: b** — A informação deveria estar no mínimo viável (logs + integrações). Se só existe como conhecimento tribal, o problema é sistêmico — não individual.

</details>

### 23. O que o time de segurança (AppSec) precisa saber desde o início de um projeto?

- a) Apenas a linguagem de programação escolhida
- b) Onde estão os logs, a modelagem de ameaças (se houver) e o que foi — e não foi — implementado em segurança
- c) Somente o orçamento do projeto
- d) O nome de todos os fornecedores de hardware

<details>
<summary>Gabarito</summary>

**Correta: b** — É a mesma lógica do desenvolvimento seguro: segurança no processo desde o início, não auditoria surpresa no final.

</details>

### 24. Situação: um time afirma que a aplicação é segura, mas não há evidência documentada. Qual prática sustenta essa alegação?

- a) Uma apresentação em slides para a diretoria
- b) O registro de patentes do software
- c) Uma reunião com o jurídico
- d) Modelagem de ameaças e controles documentados — evidência de que a segurança foi projetada, não apenas declarada

<details>
<summary>Gabarito</summary>

**Correta: d** — Alegação sem evidência não vale em auditoria nem em revisão de segurança. Threat modeling documentado, políticas e decisões registradas são a prova material.

</details>

### 25. Além da resposta a incidentes, qual é o valor estratégico da documentação?

- a) Nenhum — documentação só serve para emergências
- b) Apenas cumprir exigência de estilo de código
- c) Servir auditorias, revisões de segurança, manutenção futura e integração entre times
- d) Substituir o contrato com o cliente

<details>
<summary>Gabarito</summary>

**Correta: c** — Documentação é um contrato: ninguém olha até dar problema — mas quando precisa, é o que protege o time. E serve ao dia a dia: onboarding, manutenção e auditoria.

</details>

## Bloco 09 — Tratamento de Logs e Observabilidade

### 26. Quais são os dois pilares do monitoramento de aplicações?

- a) Firewall e antivírus
- b) Logs (o registro) e observabilidade (entender o estado interno pelos outputs)
- c) Backup e recuperação de desastres
- d) Criptografia e compressão

<details>
<summary>Gabarito</summary>

**Correta: b** — Sem os dois, não há como entender nem responder ao comportamento de aplicação, API ou microserviço.

</details>

### 27. Qual é o objetivo central do monitoramento, na analogia do painel do carro?

- a) Mostrar dados técnicos bonitos em dashboards
- b) Avisar sobre problemas antes da pane — conhecer o normal, identificar anomalias, detectar incidentes e responder rápido
- c) Registrar apenas os erros fatais do sistema
- d) Substituir a equipe de operações

<details>
<summary>Gabarito</summary>

**Correta: b** — O painel avisa bateria e temperatura **antes** da quebra. Sem sinais equivalentes no software, você só descobre o problema quando a aplicação "quebra na estrada".

</details>

### 28. Quais são os 5W que definem um log de qualidade?

- a) When, Where, Who, What, Why
- b) Windows, Web, Wireless, WAN, Wi-Fi
- c) Warning, Waiting, Writing, Working, Waking
- d) Who, Whom, Whose, Which, Whether

<details>
<summary>Gabarito</summary>

**Correta: a** — **Why** (por quê), **When** (quando), **What** (o quê), **Where** (de onde veio), **Who** (quem fez) — na prática: data/hora, IP de origem, tipo de request, parâmetros e resposta.

</details>

### 29. Situação: uma auditoria encontra logs sem data e sem IP de origem. O que o time deve fazer?

- a) Ignorar — log é só para debug de desenvolvimento
- b) Excluir os logs antigos e começar do zero
- c) Corrigir o registro para garantir os 5W — sem When e Where, o log é inútil para investigação
- d) Solicitar revisão das regras de firewall

<details>
<summary>Gabarito</summary>

**Correta: c** — Coletar não basta: o log precisa de qualidade. Sem data e origem não há como reconstruir evento, atribuir autoria nem usar como evidência.

</details>

### 30. Como funcionam os thresholds no monitoramento ativo?

- a) O sistema alerta sobre qualquer requisição recebida
- b) Define-se uma baseline do normal (ex.: 1.000 req/dia) e dispara-se alerta/resposta automática quando os desvios a superam (ex.: acima de 1.200)
- c) Thresholds são limites fixos e universais, iguais para toda aplicação
- d) Thresholds servem apenas para limitar o uso de CPU

<details>
<summary>Gabarito</summary>

**Correta: b** — Conhecer o normal permite definir o limiar — e o sistema **reage**: alerta (e-mail/mensagem), bloqueio de IP, regra por geolocalização. Sem baseline, não existe anomalia.

</details>

### 31. Situação: um mesmo IP faz um pico súbito de centenas de requisições contra a API de login. O que isso provavelmente indica e quais respostas são possíveis?

- a) Um usuário legítimo muito rápido — nenhuma ação necessária
- b) Possível brute force ou automação maliciosa — respostas: bloqueio por IP, por país ou restrição por contexto de negócio
- c) Erro de DNS — reiniciar o servidor web
- d) Pico de vendas — aumentar a capacidade do banco de dados

<details>
<summary>Gabarito</summary>

**Correta: b** — O padrão "muito volume de uma origem só" é o exemplo clássico de anomalia detectável por threshold — e a resposta automática pode bloquear ou restringir por contexto.

</details>

### 32. Qual sinal no log de acesso pode indicar que APIs estão sendo alvo de crawlers?

- a) Redução no número total de usuários ativos
- b) Execução dos backups automáticos noturnos
- c) Picos súbitos de requisições automatizadas percorrendo endpoints
- d) Atualizações de sistema concluídas com sucesso

<details>
<summary>Gabarito</summary>

**Correta: c** — Bots geram padrão reconhecível: alto volume em curto intervalo, endpoints percorridos em sequência, origem concentrada — exatamente o que os alertas por baseline devem flagrar.

</details>

### 33. Quais são os três desafios práticos do monitoramento de logs?

- a) Contratação, demissão e treinamento da equipe
- b) Custo de retenção, distribuição dos logs em camadas e centralização dos dados
- c) Escolha da linguagem, do framework e do banco de dados
- d) Design do dashboard, cor dos gráficos e tamanho da fonte

<details>
<summary>Gabarito</summary>

**Correta: b** — Reter custa dinheiro, os eventos se espalham por `CDN → WAF → web server → API gateway → app → banco`, e dados dispersos impedem investigação — daí a centralização.

</details>

### 34. Do que depende o custo de manter logs por longos períodos?

- a) Apenas do salário da equipe de operações
- b) Do espaço de armazenamento e do tempo de retenção — decisão consciente alinhada a compliance
- c) Da quantidade de dashboards criados
- d) Do número de desenvolvedores no projeto

<details>
<summary>Gabarito</summary>

**Correta: b** — Espaço × tempo não são grátis: reter por 1 dia, 1 ano ou 5 anos muda completamente a conta — e a decisão precisa respeitar requisitos regulatórios.

</details>

### 35. Por que a rastreabilidade ponta a ponta é necessária em arquiteturas em camadas?

- a) Porque o banco de dados não gera logs próprios
- b) Porque um único request atravessa CDN, WAF, web server, API gateway, aplicação e banco — e investigar exige segui-lo entre todas as camadas
- c) Porque a lei exige um log único por país
- d) Porque as camadas usam fusos horários diferentes

<details>
<summary>Gabarito</summary>

**Correta: b** — Cada camada registra seu pedaço do evento; sem correlação entre elas, a investigação morre na fronteira de cada sistema.

</details>

### 36. O que um SIEM resolve que o armazenamento simples de logs não resolve?

- a) Apenas a compactação dos arquivos
- b) Consolida fontes dispersas, correlaciona eventos e permite visualização e análise num único lugar
- c) A criação automática de senhas para os analistas
- d) A criptografia de disco dos servidores

<details>
<summary>Gabarito</summary>

**Correta: b** — O valor do SIEM é a **correlação**, não o depósito: eventos isolados em sistemas diferentes viram uma narrativa só quando centralizados.

</details>

### 37. Na stack ELK, qual é o papel de cada componente?

- a) Elasticsearch coleta, Logstash armazena, Kibana envia alertas
- b) Elasticsearch armazena, Logstash coleta dos pontos de origem, Kibana visualiza e monta dashboards
- c) Os três componentes fazem a mesma função de backup
- d) ELK é apenas um serviço de nuvem, sem componentes separados

<details>
<summary>Gabarito</summary>

**Correta: b** — O SIEM é a solução ideal, mas a stack ELK cumpre papel similar: banco de logs (Elasticsearch) + coleta (Logstash) + visualização (Kibana).

</details>

### 38. Qual é a diferença entre monitoramento e observabilidade?

- a) São sinônimos em contextos diferentes
- b) Monitoramento = abrir o motor (internals); observabilidade = olhar o painel (alertas)
- c) Monitoramento = olhar o painel (alertas e indicadores essenciais, contínuo); observabilidade = abrir o motor (CPU, memória, internals — investigação profunda e forense)
- d) Monitoramento é manual; observabilidade é só para redes

<details>
<summary>Gabarito</summary>

**Correta: c** — Monitoramento acompanha os indicadores continuamente; a observabilidade permite mergulhar no estado interno quando a investigação pede profundidade.

</details>

### 39. Por que logs devem ser tratados como dados sensíveis?

- a) Porque ocupam muito espaço em disco
- b) Porque podem conter IPs, usuários, senhas, cartões e payloads — exigem mascaramento/anonimização e controle de acesso, senão viram nova superfície de ataque
- c) Porque são sempre falsos e não confiáveis
- d) Porque a legislação proíbe qualquer tipo de log

<details>
<summary>Gabarito</summary>

**Correta: b** — Log negligenciado é um banco de dados sensível sem proteção: mascarar no registro, definir onde armazena e quem acessa — e envolver jurídico/compliance nos dados pessoais.

</details>

### 40. Qual técnica usa entradas falsas em massa nos logs para esconder os rastros de um ataque?

- a) Phishing
- b) Log flooding (pollution) — falsos positivos em massa que enterram a ação real no ruído
- c) Criptografia assimétrica
- d) Load balancing

<details>
<summary>Gabarito</summary>

**Correta: b** — Duplicar registros e alterar IPs geram ruído que esconde a operação real. A defesa é arquitetural: definir quem gera/altera logs, quem lê e qual o backup — apagar logs também é ataque, mas a ausência denuncia.

</details>

---

## Mapa de revisão rápida

| Bloco | Temas cobertos |
|---|---|
| **07 · Acesso** | Secret management (ciclo de vida, loop de segredos, autenticação da app no cofre, granularidade, rotação), autenticação × autorização, 3 fatores e 2FA/MFA, `401 × 403`, tokens com expiração, autenticação mútua, segredo commitado |
| **08 · Documentação** | Analogia do seguro, mínimo viável (7 itens), README × SECURITY.md, custo de não documentar (2–3 dias), documentação contínua (10–20% da sprint), evidência para auditoria |
| **09 · Logs** | Dois pilares, 5W, baseline × threshold × alerta automático, brute force/crawlers, 3 desafios (retenção, camadas, centralização), SIEM × ELK, monitoramento × observabilidade, logs sensíveis, log flooding |

:::tip Métrica de aprovação
Acertou **32+**? Você está pronto(a). Abaixo disso, revisite as seções onde errou usando o [resumo dos blocos 07–09](/docs/foundation/revisao-e-simulado-07-08-09/resumo) — cada tema aponta direto para a página correspondente.
:::

## Referências oficiais

- [NIST SP 800-63 — Digital Identity Guidelines](https://csrc.nist.gov/pubs/sp/800/63/4/final)
- [OWASP Authentication Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Authentication_Cheat_Sheet.html)
- [OWASP Secrets Management Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Secrets_Management_Cheat_Sheet.html)
- [OWASP Logging Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Logging_Cheat_Sheet.html)
- [NIST SP 800-92 — Guide to Computer Security Log Management](https://csrc.nist.gov/publications/detail/sp/800-92/final)
- [GitHub — SECURITY.md](https://docs.github.com/en/code-security/getting-started/adding-a-security-policy-to-your-repository)
- [Elastic — ELK Stack](https://www.elastic.co/elastic-stack) · [OpenTelemetry](https://opentelemetry.io/)
