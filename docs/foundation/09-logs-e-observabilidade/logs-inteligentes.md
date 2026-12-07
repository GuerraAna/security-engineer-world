---
sidebar_position: 2
title: "Logs Inteligentes — Boas Práticas"
sidebar_label: "🧠 Logs Inteligentes"
description: Boas práticas de logs — stack ELK, dashboards e alertas automatizados, monitoramento × observabilidade, logs como dado sensível, log flooding e responsabilidade multidisciplinar
---

# Logs Inteligentes — Boas Práticas

:::note Origem do conteúdo
Notas de estudo — as boas práticas que transformam logs de ruído em inteligência: centralização (ELK × SIEM), dashboards, alertas, sensibilidade dos dados e manipulação maliciosa.
:::

## Centralização: SIEM × stack ELK

O SIEM é a solução ideal — mas a **stack ELK** cumpre papel similar:

| Componente | Função |
|---|---|
| Elasticsearch | Banco que armazena os logs |
| Logstash | Coleta dos pontos de origem |
| Kibana | Visualização e dashboards |

## Dashboards: de dado bruto a insight

- Métricas visíveis (requests/dia) → **padrão normal** identificado
- Desvios saltam à vista quando o normal é conhecido
- O trabalho de inteligência é transformar volume em **sinal**

## Alertas e respostas automáticas

```text
padrão: normal
anomalia: IP com >5 req/s → ALERTA
                              ↓
              resposta automática: bloquear IP, adicionar à denylist
```

É o **monitoramento ativo**: o sistema reage sem depender de intervenção manual constante — a mesma lógica da [página anterior](/docs/foundation/logs-e-observabilidade/monitoramento-de-aplicacoes).

## Monitoramento × Observabilidade (o carro de novo)

| | Monitoramento | Observabilidade |
|---|---|---|
| Analogia | Olhar o **painel** | Abrir o **motor** |
| Conteúdo | Alertas, indicadores essenciais | CPU, memória, internals |
| Momento | Contínuo | Investigação profunda, forense |

## Logs são dados sensíveis

:::warning
IPs, usuários, senhas, cartões, payloads — o log pode conter tudo isso. **Mascarar/anonimizar** no registro, definir **onde** armazena e **quem** acessa. Log negligenciado vira **nova superfície de ataque**.
:::

## Ataques contra os próprios logs

| Técnica | Efeito |
|---|---|
| **Apagar logs** | Esconde rastros — mas a ausência denuncia |
| **Log flooding / pollution** | Falsos positivos em massa escondem a ação real (duplicar registros, alterar IPs) |

A arquitetura responde: **quem gera/altera**, **quem lê**, **qual o backup**.

## Trabalho multidisciplinar

| Papel | Faz o quê |
|---|---|
| Desenvolvedores | Geram logs |
| DevOps | Infraestrutura de logging |
| Segurança | Define o que registrar + lê |
| Jurídico/compliance | Dados pessoais, regulatórios |

## Sem log, você está cego

Sem padrão conhecido — a "pressão 12×8" da aplicação — **não existe anomalia**. Logs entregam:

- Entendimento do normal
- Detecção de desvios
- Base de investigação de incidentes

## Checklist de boas práticas

- [ ] Padrão de comportamento normal definido
- [ ] Alertas e respostas automáticas configurados
- [ ] Dados sensíveis mascarados/anonimizados
- [ ] Acesso aos logs controlado
- [ ] Logs tratados como projeto próprio — com dono e dedicação

:::important
Logs não são opcionais nem triviais — envolvem tecnologia, estratégia, arquitetura, pessoas e processos. São a base para entender, prevenir e investigar.
:::

## O que anotar depois

- [ ] O papel de cada peça da stack ELK
- [ ] Monitoramento (painel) × observabilidade (motor) — quando usar cada
- [ ] Por que logs são dados sensíveis e o que mascarar
- [ ] Log flooding: a técnica de esconder o ataque no ruído
- [ ] A divisão de responsabilidades dev × DevOps × segurança × jurídico

## Referências oficiais

- [Elastic — ELK Stack](https://www.elastic.co/elastic-stack)
- [OWASP Logging Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Logging_Cheat_Sheet.html)
- [NIST SP 800-92 — Log Management](https://csrc.nist.gov/publications/detail/sp/800-92/final)
- [Splunk](https://www.splunk.com/)
