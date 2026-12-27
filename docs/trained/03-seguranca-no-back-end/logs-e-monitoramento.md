---
sidebar_position: 4
title: "Logs e Monitoramento de Segurança"
sidebar_label: "📹  Logs e Monitoramento"
description: "Observabilidade de segurança no back-end (CWE-778/532) — os 5 Ws do log, tipos de registro, boas práticas (nunca logar segredos), correlação por UUID e detecção de anomalias."
---

# Logs e Monitoramento de Segurança

:::info Base do Foundation e do Trained
Este tema conecta diretamente com o que já foi documentado:

- **[RBAC e Menor Privilégio](/docs/trained/seguranca-no-back-end/gestao-de-acessos-e-privilegios)** — lá perguntamos "quem fez?" × "o que foi feito?"; **o log é a resposta**. Sem registro, a segregação de funções não tem evidência.
- **[Criptografia e Tratamento de Dados](/docs/trained/seguranca-no-back-end/criptografia-e-tratamento-de-dados)** — os "pontos cegos" de lá (não logar senhas, tokens e headers) viram regra formal aqui.
- **[Prevenção de Injeção de Código](/docs/trained/seguranca-no-back-end/prevencao-de-injecao-de-codigo)** — a camada 6 daquele diagrama ("logs/WAF") é esta página expandida.
:::

## Por que logs importam

Logs e monitoramento são o **painel de controle** da aplicação. Você pode ter WAF, SAST, DAST e criptografia perfeitos — sem logs, não enxerga nada disso funcionando (ou falhando). A aplicação opera **às cegas**.

E tem um pré-requisito sutil: **detectar o anormal exige conhecer o normal**. Assim como uma dor indica desvio do padrão no corpo, um comportamento estranho só aparece quando você sabe como o sistema se comporta saudável.

## A regra de ouro: os 5 Ws

Todo log relevante deve responder:

| W | Pergunta |
|---|---|
| **Who** | Quem fez (usuário, serviço, IP) |
| **What** | O que foi feito (ação, recurso) |
| **When** | Quando (timestamp com fuso) |
| **Where** | Onde (sistema, endpoint, origem) |
| **Why** | Por que (contexto/motivo, quando aplicável) |

Um log que não responde os 5 Ws é um rastro quebrado — na hora da investigação, falta exatamente o elo que você precisava.

## Tipos de logs relevantes para segurança

| Tipo | O que registra |
|---|---|
| **Autenticação** | Login, logout, falhas de autenticação |
| **Acesso** | Quem acessou o quê, quando, como e de onde |
| **Auditoria/alterações** | Criação, modificação e exclusão de dados (log de integridade) |
| **Sistêmico** | Erros, falhas e comportamentos anormais do sistema |
| **Rede** | Conexões, tráfego, tentativas de acesso externas |
| **Aplicação** | Eventos da lógica de negócio (criação, aprovação de registros) |
| **Access log** | Detalhes técnicos HTTP: IP, endpoint, método, data/hora |

:::tip Logue ações sensíveis — não tudo
Aprovação de pagamento? **Log**. Listagem de dados públicos? Provavelmente não precisa. Excesso de log gera **ruído**, e ruído esconde o sinal — além de custo de armazenamento e risco de vazar dado sensível pelo próprio log.
:::

## Boas práticas para logs seguros

| Prática | Por quê |
|---|---|
| **Nunca logar dados sensíveis** | Senhas, tokens, CPF, headers de auth — o log vira um segundo banco de segredos |
| **Criptografar o que precisar ser logado** | Se um identificador sensível é indispensável, proteja-o |
| **Formato estruturado (JSON)** | Leitura por máquina = automação, busca e correlação fáceis |
| **Timestamp + identificador** | Sem data/hora e autor, o evento não se reconstrói |
| **Normalização e categorização** | Níveis claros: `info`, `warning`, `error`, `alert` |
| **Retenção adequada** | LGPD e Marco Civil exigem prazos — nem apagar cedo demais, nem guardar para sempre |

## Auditoria e correlação

Auditoria vai além do log: é um **controle** que produz evidência concreta. Ações críticas precisam de trilha própria — alteração de perfil, criação de conta, reset de senha.

Em sistemas distribuídos, o elo é o **identificador de correlação**: um UUID propagado entre serviços permite seguir uma requisição do gateway → API → banco → fila. Sem ele, cada serviço conta uma parte da história e ninguém junta os pedaços.

## Monitoramento: automatizado, não manual

Monitoramento não é alguém lendo arquivo de log. É pipeline contínuo com **análise e alertas em tempo real**:

```text
fontes (app, SO, banco, rede)
        │
        ▼
  coleta e indexação      →  ELK, Loki, Splunk, Datadog
        │
        ▼
  regras e detecção       →  comportamento histórico × desvios
        │
        ▼
  alertas e dashboards    →  Slack, Teams, SMS, Grafana
        │
        ▼
  resposta a incidentes   →  investigação com logs correlacionados
```

Ferramentas comuns: **ELK Stack**, **Grafana + Loki**, **Splunk**, **Datadog**, **Sentinel**, **QRadar**. Regras devem partir do comportamento histórico dos usuários — o desvio do padrão é o alerta.

## Comportamentos que merecem alerta

| Comportamento | Possível indicação |
|---|---|
| Múltiplas falhas de login | Força bruta / credential stuffing |
| Elevação de privilégio indevida | Escalonamento de privilégios |
| IP de país fora da área de operação | Acesso externo suspeito |
| Muitos erros 500/404 em sequência | Varredura, crawling, fuzzing |
| Acesso direto ao banco de dados | Bypass da aplicação |

## Ligando na resposta a incidentes

Logs são a **base** do trabalho do time de resposta: sem eles, investigar é adivinhar. Dois cuidados práticos:

- **Alertas vão para canais certos** — Slack, Teams, SMS; um alerta que ninguém lê não existe.
- **Alertas são revisados periodicamente** — excesso de falsos positivos treina a equipe a ignorar, e o alerta real passa batido.

## A metáfora final

Se a aplicação é um castelo, os logs são as **câmeras de segurança**: não impedem a invasão, mas mostram o que está acontecendo — e guardam a fita. Sem câmeras, você só descobre o ataque pelo estrago.

## O que anotar depois

- [ ] Verificar se ações críticas do sistema têm trilha de auditoria (criação de conta, reset, aprovações)
- [ ] Confirmar que senhas, tokens e headers nunca caem nos logs
- [ ] Checar se existe identificador de correlação entre serviços
- [ ] Revisar alertas ativos: quem recebe? quantos falsos positivos por semana?

## Referências oficiais

- [OWASP Logging Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Logging_Cheat_Sheet.html) — o que logar, o que nunca logar, formatos
- [OWASP A09:2021 — Security Logging and Monitoring Failures](https://owasp.org/Top10/A09_2021-Security_Logging_and_Monitoring_Failures/) — a falha como categoria do Top 10
- [OWASP Proactive Controls](https://owasp.org/www-project-proactive-controls/) — C9: implement security logging and monitoring
- [CWE-778](https://cwe.mitre.org/data/definitions/778.html) · [CWE-532](https://cwe.mitre.org/data/definitions/532.html) — logging insuficiente e vazamento via log
