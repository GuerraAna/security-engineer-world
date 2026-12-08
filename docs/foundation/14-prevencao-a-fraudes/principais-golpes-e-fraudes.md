---
sidebar_position: 2
title: Principais Golpes e Fraudes
sidebar_label: 🎭 Principais Golpes
description: O framework da engenharia social — falsa central de atendimento, falso investimento, e o que os golpes ensinam sobre desenhar aplicações seguras
---

# Principais Golpes e Fraudes

:::note Origem do conteúdo
Notas de estudo — os golpes mais comuns desmontados em estrutura: por que se repetem, como funcionam e o que isso muda em quem constrói aplicações.
:::

## O framework dos golpes

Golpes diferentes seguem a **mesma estrutura metodológica**, em qualquer canal:

```text
Engenharia social (manipulação emocional)
    + Falsa urgência / ameaça
    + Falta de informação da vítima
    + Ferramentas legítimas usadas para simular confiança
    ─────────────────────────────────────────────────
    = Golpe
```

Prevenir exige mais que sistema seguro: **detecção de comportamento**, **alertas na jornada** e **educação contínua**.

## Golpe da falsa central de atendimento

O criminoso liga ou escreve (WhatsApp/SMS) se passando por atendente da instituição.

| Peça do golpe | Como funciona |
|---|---|
| **Número mascarado** | Ferramentas de URA/call center falsificam o caller ID |
| **URA simulada** | Áudios e menus idênticos aos reais |
| **Problema "grave"** | Conta bloqueada, transação suspeita, agência "sob investigação" |
| **Coleta** | Dados pessoais ou transferência direta |

:::warning Profissionalização
As ferramentas são obtidas ilegalmente, mas são **originais e verossímeis** — a URA falsa soa exatamente como a verdadeira. Isso não é improviso: é operação estruturada.
:::

## Golpe do falso investimento

Páginas e anúncios falsos em redes sociais simulando corretoras e instituições conhecidas.

**Ingredientes:** nomes de fundos reais + linguagem técnica + promessa de ganho alto e rápido + depoimentos falsos de "investidores de sucesso".

**Alvo:** o desejo de lucro fácil e o desconhecimento sobre o mercado.

:::info Os números e o absurdo
- Estudo da ANBIMA: **48%** de quem acessou site falso de corretora **quase caiu** no golpe
- Caso real: página falsa da **SpaceX** anunciando um "IPO" — de uma empresa que **nem capital aberto tem**
:::

## O que isso muda para quem constrói software

| Verdade incômoda | Consequência no design |
|---|---|
| Todos são vítimas potenciais | Experiências projetadas para o usuário cansado, distraído, leigo |
| Ataque é psicológico, não técnico | Alertas e verificações **comportamentais** na jornada |
| App seguro ≠ usuário seguro | Barreiras no fluxo que **dificultem a indução a erro** |

## Lições-chave

- Desenvolver aplicação segura **não é suficiente** — comportamento do usuário faz parte do perímetro
- Detecção precoce de padrões de fraude
- Barreiras durante a jornada do cliente (fricção intencional onde importa)
- Educação contínua como controle de segurança

## O que anotar depois

- [ ] As 4 peças do framework dos golpes
- [ ] Falsa central: o que simulam (caller ID, URA) e o que alegam
- [ ] Falso investimento: ingredientes + o dado dos 48% (ANBIMA)
- [ ] Por que "app seguro" não resolve o problema sozinho

## Referências oficiais

- [ANBIMA — Estudos e pesquisas](https://www.anbima.com.br/)
- [Anuário Brasileiro de Segurança Pública](https://forumseguranca.org.br/anuario-brasileiro-seguranca-publica/)
- [CISA — Recognize and Report Phishing](https://www.cisa.gov/secure-our-world/recognize-and-report-phishing)
