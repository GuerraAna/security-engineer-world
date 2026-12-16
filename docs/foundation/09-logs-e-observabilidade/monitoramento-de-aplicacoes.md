---
sidebar_position: 1
title: "Monitoramento de Aplicações — Logs e Observabilidade"
sidebar_label: "👁️  Monitoramento"
description: Os dois pilares do monitoramento — qualidade de log com os 5W, thresholds e automação de alertas, retenção, rastreabilidade entre camadas e centralização via SIEM
---

# Monitoramento de Aplicações — Logs e Observabilidade

:::note Origem do conteúdo
Notas de estudo — os dois pilares do monitoramento (logs + observabilidade), o que faz um log ser útil, automação de alertas e os desafios práticos de reter e centralizar dados.
:::

## Os dois pilares

```text
Logs (o registro) + Observabilidade (entender o estado interno pelos outputs)
```

Sem os dois, não há como entender nem responder ao comportamento de aplicação, API ou microserviço.

## O que o monitoramento entrega

| Objetivo | Na prática |
|---|---|
| Conhecer o normal | Volume, origem, padrão e horários dos requests |
| Identificar anomalias | Erros, picos, padrões inesperados |
| Detectar incidentes | Ataques e falhas operacionais |
| Responder rápido | Como monitoramento médico — detecta antes de virar fatal |

:::tip A analogia do painel do carro
O painel avisa bateria, temperatura e combustível **antes** da pane. Sem sinais equivalentes no software, você só descobre o problema quando a aplicação "quebra na estrada".
:::

## O log certo: os 5W

Coletar não basta — o log precisa de **qualidade**:

| W | Pergunta |
|---|---|
| Why | Por quê aconteceu |
| When | Quando |
| What | O quê |
| Where | De onde veio |
| Who | Quem fez |

Na prática: data/hora, IP de origem, tipo de request, parâmetros, resposta.

## Monitoramento ativo

Conhecer o normal permite definir **thresholds** — e reagir automaticamente:

```text
baseline: 1.000 req/dia → alerta acima de 1.200
                              ↓
        alerta (e-mail/WhatsApp/Telegram)
        bloqueio de IP
        regra por geolocalização
```

## Exemplo de detecção

**Pico súbito de requests de um mesmo IP** → possível brute force. Respostas possíveis:

- Bloqueio por IP
- Bloqueio por país
- Restrição por contexto (negócio local × internacional)

## Os três desafios

### 1. Custo de retenção

Espaço e tempo de retenção **não são grátis** — a decisão (1 dia? 1 ano? 5 anos?) precisa ser consciente e alinhada a compliance.

### 2. Distribuição em camadas

```text
CDN → WAF → web server → API gateway → app server → banco
```

Logs espalhados exigem **rastreabilidade ponta a ponta** — seguir o request entre as camadas.

### 3. Centralização

Dados dispersos dificultam investigação. A resposta é o **SIEM** — consolida, correlaciona e visualiza num único lugar.

:::important
É o mesmo encadeamento do [bloco 02 — Segurança em Produção](/docs/foundation/shift-left/llm-seguranca-em-producao-monitoramento-e-alertas): baseline define o normal, anomalia dispara alerta, e a centralização é o que torna a investigação possível.
:::

## Conceitos-chave

| Tópico | Conceito |
|---|---|
| Logs | Registro de eventos — qualidade, não só volume |
| Observabilidade | Estado interno a partir dos outputs |
| Padrões e anomalias | Conhecer o normal → detectar o estranho |
| Automação | O sistema reage, não só exibe |
| Centralização | SIEM consolida fontes para análise |
| Custo | Retenção × espaço = decisão consciente |

## O que anotar depois

- [ ] Os 5W de um log de qualidade
- [ ] Threshold por baseline × alerta por anomalia
- [ ] As camadas onde logs se espalham (CDN → banco)
- [ ] O que o SIEM resolve (correlação, não só armazenamento)
- [ ] A decisão de retenção como custo + compliance

## Referências oficiais

- [OWASP Logging Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Logging_Cheat_Sheet.html)
- [NIST SP 800-92 — Guide to Computer Security Log Management](https://csrc.nist.gov/publications/detail/sp/800-92/final)
- [OpenTelemetry](https://opentelemetry.io/)
- [Elastic SIEM](https://www.elastic.co/security/siem) · [Splunk](https://www.splunk.com/)
