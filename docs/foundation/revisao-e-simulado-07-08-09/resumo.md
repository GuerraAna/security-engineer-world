---
sidebar_position: 1
title: "Resumo — Blocos 07, 08 e 09"
sidebar_label: "📝  Resumo (07-08-09)"
description: Revisão simples dos blocos 07–09 — secret management e rotação, autenticação × autorização (fatores, tokens, 401 × 403), documentação contínua e o mínimo viável, logs com 5W, thresholds, SIEM × ELK e log flooding
---

# Resumo — Blocos 07, 08 e 09

:::note Origem do conteúdo
Resumo e revisão dos três blocos finais da Foundation: **Autenticação e Controle de Acesso (07)**, **Documentação Eficaz de Projetos (08)** e **Tratamento de Logs e Observabilidade (09)** — os principais temas e pontos de atenção, com links para aprofundar em cada página.
:::

## O mapa dos três blocos

```text
07 · Acesso     →  quem entra e até onde vai (identidade → permissão → segredos)
08 · Documentação →  a memória institucional (contexto e evidência antes da crise)
09 · Logs       →  os olhos do sistema (visibilidade → detecção → investigação)
```

Se os blocos anteriores cobriam **prevenir e validar**, estes três cobrem **controlar, registrar e enxergar**: sem identidade não há autorização, sem documentação não há contexto no incidente, e sem log não existe anomalia.

## Bloco 07 — Autenticação e Controle de Acesso

### Secret management pela ótica de acesso

- **O que gerencia:** não é só "cofre de senhas" — é o ciclo completo de armazenar, proteger, fornecer e rotacionar senhas, strings de conexão, chaves de API/tokens e certificados TLS
- **O loop de segredos:** guardar um segredo requer outro segredo... ad infinitum — criptografar o `web.config` não resolve, porque a chave de descriptografia também precisa estar no servidor
- **O que o manager resolve:** armazenamento criptografado, políticas por identidade, ciclo de vida (validação, rotação, expiração) e controle granular (namespaces + operações: ler, gravar, rotacionar, excluir)
- **A autenticação da aplicação:** usuário de rede (AD) ou token de IdP — ⚠️ chave de autenticação hardcoded **recria o problema original**
- **Rotação automática:** `nova credencial → armazena no cofre → atualiza o sistema-alvo → invalida a antiga`
- **Ferramentas:** HashiCorp Vault, AWS Secrets Manager, Azure Key Vault, Google Secret Manager

:::tip É controle de acesso, não só criptografia
O cofre não apenas esconde o segredo — ele **autentica quem pede** e **autoriza o que pode ser lido**. Identidade primeiro, segredo depois.
:::

📖 Ver: [Secret Management](/docs/foundation/autenticacao-e-controle-de-acesso/secret-management)

### Autenticação × autorização

> **Autenticação = a chave. Autorização = o que a chave abre.**

| Conceito | Pergunta | Sinal típico |
|---|---|---|
| **Autenticação** | Quem é você? | Login, fatores, `401` quando falha |
| **Autorização** | O que você pode fazer? | Permissões por função/grupo, `403` quando nega |

- **Os 3 fatores:** algo que você **tem** (token, smartphone) · **sabe** (senha, PIN) · **é** (biometria) — `2FA` = sabe + tem; `MFA` = os três
- **MFA não é infalível:** celular/e-mail comprometido anula o 2FA; camadas ajudam, nenhuma resolve sozinha
- **Tokens e sessões:** JWT carrega sessão + permissões e **expira** — sessão vazada não vale para sempre
- **Controles complementares:** certificados digitais, restrição por IP/VPN/geografia e **autenticação mútua** entre APIs (o chamador também prova quem é)
- **Senhas:** forte = longa + variada (quebra cresce exponencialmente); memorável forte = frase de palavras; **senha de sistema** = hash longo que mora no vault, não na cabeça

📖 Ver: [Autenticação e Autorização](/docs/foundation/autenticacao-e-controle-de-acesso/autenticacao-e-autorizacao)

## Bloco 08 — Documentação Eficaz de Projetos

### O seguro de carro do software

Documentação parece burocrática e não gera valor imediato — **é como seguro: desnecessária até o dia do acidente**. Ninguém sabe tudo; documentar torna o conhecimento **independente de indivíduos** e diz a todos **onde buscar** o que precisam em crise.

### O mínimo viável — 7 itens

| Item | A pergunta que responde |
|---|---|
| Objetivo | O que a aplicação faz? |
| Stack | Linguagens e frameworks? |
| Hospedagem | Onde roda — servidores, clusters, contas cloud? |
| Logs | Onde estão e que tipo (access, debug, audit)? |
| Responsável | Quem responde — nome, cargo, contato? |
| Integrações | Quais APIs chama? Com quem conversa? |
| Fluxo de dados | DFD simples |

### O custo de não documentar

:::danger
Em incidentes graves, times gastam **2–3 dias** só para descobrir o que a aplicação faz, onde estão os logs, quem é o responsável e do que ela depende. É negligência profissional — atraso que amplifica o impacto do incidente.
:::

### Boas práticas

- **Arquivos simples bastam:** `README.md` (objetivo, tecnologias) + `SECURITY.md` (logs, conexões, fluxos, responsáveis)
- **Não precisa ser sofisticado:** fluxograma básico já guia investigação
- **Disciplina contínua:** `faz → documenta → testa → documenta` — **10–20% da sprint**; documentar no fim do projeto = documentar nunca
- **Papel do AppSec:** saber desde o início onde estão os logs, a modelagem de ameaças e o que foi (e não foi) implementado em segurança
- **Valor estratégico:** auditorias, revisões de segurança, manutenção e integração entre times — não só resposta a incidentes

📖 Ver: [Documentação Eficaz](/docs/foundation/documentacao-eficaz-de-projetos/documentacao-eficaz)

## Bloco 09 — Tratamento de Logs e Observabilidade

### Os dois pilares

```text
Logs (o registro) + Observabilidade (entender o estado interno pelos outputs)
```

O monitoramento entrega: conhecer o **normal** → identificar **anomalias** → detectar **incidentes** → responder rápido — como o painel do carro, que avisa antes da pane.

### O log certo: os 5W

| W | Pergunta | Na prática |
|---|---|---|
| Why | Por quê aconteceu | Motivo/resultado do evento |
| When | Quando | Data/hora |
| What | O quê | Tipo de request, parâmetros |
| Where | De onde veio | IP de origem, camada |
| Who | Quem fez | Usuário, serviço |

Log sem data e sem IP é log inútil para investigação — corrigir o pipeline é ação obrigatória, não melhoria cosmética.

### Monitoramento ativo

```text
baseline: 1.000 req/dia → alerta acima de 1.200
                              ↓
        alerta + bloqueio de IP + regra por geolocalização
```

Conhecer o normal permite definir **thresholds** — e o sistema **reage** (bloquear IP, denylist), não só exibe. Pico súbito de requests de um mesmo IP = possível brute force ou crawler.

### Os três desafios

| Desafio | Resposta |
|---|---|
| **Custo de retenção** | Espaço × tempo não são grátis — decisão consciente alinhada a compliance |
| **Distribuição em camadas** | `CDN → WAF → web server → API gateway → app → banco` exige rastreabilidade ponta a ponta |
| **Centralização** | **SIEM** consolida, correlaciona e visualiza num único lugar |

📖 Ver: [Monitoramento de Aplicações](/docs/foundation/logs-e-observabilidade/monitoramento-de-aplicacoes)

### Centralização e inteligência

- **Stack ELK:** Elasticsearch armazena, Logstash coleta, Kibana visualiza — papel similar ao SIEM
- **Dashboards:** métricas visíveis → padrão normal identificado → desvios saltam à vista
- **Monitoramento × observabilidade:** olhar o **painel** (alertas, contínuo) × abrir o **motor** (internals, investigação profunda/forense)
- **Logs são dados sensíveis:** IPs, usuários, senhas, cartões podem estar lá — **mascarar/anonimizar** no registro e controlar quem acessa; log negligenciado vira superfície de ataque

### Ataques contra os próprios logs

| Técnica | Efeito |
|---|---|
| **Apagar logs** | Esconde rastros — mas a ausência denuncia |
| **Log flooding / pollution** | Falsos positivos em massa escondem a ação real (duplicar registros, alterar IPs) |

A arquitetura responde: **quem gera/altera**, **quem lê**, **qual o backup**.

### Trabalho multidisciplinar

| Papel | Faz o quê |
|---|---|
| Desenvolvedores | Geram logs |
| DevOps | Infraestrutura de logging |
| Segurança | Define o que registrar + lê |
| Jurídico/compliance | Dados pessoais, regulatórios |

📖 Ver: [Logs Inteligentes](/docs/foundation/logs-e-observabilidade/logs-inteligentes)

## As linhas que conectam tudo

```text
Identidade → Autorização → Segredo no cofre → Rotação        (07)
Contexto documentado → resposta rápida no incidente           (08 → 09)
Baseline → Threshold → Alerta → Resposta automática           (09)
Log preservado e centralizado → evidência para auditoria      (09 → 08)
Segredo fora do código → sem credencial no log/repo           (07 → tudo)
```

## O que anotar depois

- [ ] Explicar o loop de segredos e por que `.env` não é secret management
- [ ] As 4 etapas da rotação automática e as formas de a app se autenticar no cofre
- [ ] Recitar `401 × 403` e os 3 fatores sem consultar
- [ ] Os 7 itens do mínimo viável e a regra dos 10–20% da sprint
- [ ] Os 5W do log e os 3 desafios (retenção, camadas, centralização)
- [ ] Log flooding × apagar logs — duas formas de atacar a evidência
- [ ] Fazer o [quiz de 40 questões](/docs/foundation/revisao-e-simulado-07-08-09/quiz-40-questoes) mirando 32+ acertos

## Referências oficiais

- [NIST SP 800-63 — Digital Identity Guidelines](https://csrc.nist.gov/pubs/sp/800/63/4/final)
- [OWASP Authentication Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Authentication_Cheat_Sheet.html)
- [OWASP Secrets Management Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Secrets_Management_Cheat_Sheet.html)
- [OWASP Logging Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Logging_Cheat_Sheet.html)
- [NIST SP 800-92 — Guide to Computer Security Log Management](https://csrc.nist.gov/publications/detail/sp/800-92/final)
- [HashiCorp Vault](https://www.vaultproject.io/) · [AWS Secrets Manager](https://docs.aws.amazon.com/secretsmanager/)
- [Elastic — ELK Stack](https://www.elastic.co/elastic-stack) · [Splunk](https://www.splunk.com/)
- [GitHub — SECURITY.md](https://docs.github.com/en/code-security/getting-started/adding-a-security-policy-to-your-repository) · [Write the Docs](https://www.writethedocs.org/)
