---
sidebar_position: 6
title: Golpe da Maquininha e do Motoboy
sidebar_label: 💳 Maquininha e Motoboy
description: Golpes físicos e híbridos — a maquininha que mostra um valor e cobra outro, falso advogado, falso motoboy, delivery falso e o golpe do aniversário
---

# Golpe da Maquininha e do Motoboy

:::note Origem do conteúdo
Notas de estudo — golpes que saem da tela e vão para a rua: quando o vetor é físico, a autenticação "forte" pode virar argumento contra a própria vítima.
:::

## Golpe da maquininha

Comum em datas festivas (ex.: Carnaval):

```text
Tela mostra:  R$ 25,00
Cobra de fato: R$ 2.500,00
```

A maquininha é manipulada para **exibir um valor e processar outro** — explorando a aplicação do terminal para mascarar a transação real.

:::danger O problema da autenticação forte
A vítima digitou **cartão + senha reais** — para o sistema, a transação foi legítima. Isso torna a contestação **difícil**: a mesma autenticação forte que deveria proteger vira prova contra a vítima.
:::

## O framework da fraude — 3 pilares

| Pilar | O que é |
|---|---|
| **Dado** | Informações da vítima |
| **Contexto** | Cenário crível |
| **História** | Narrativa que leva à ação final |

A maquininha "verdadeira" e a ligação do "funcionário" são contexto + história — o dado da vítima fecha o golpe.

## Outros golpes do mesmo padrão

### Falso advogado

Consulta **processos públicos**, se passa por representante do Ministério Público e cobra "taxas" para dar andamento. A vítima acredita por não conhecer os detalhes do próprio processo.

### Falso motoboy

1. Liga para a vítima (geralmente **idoso**) dizendo que há problema no cartão
2. Envia motoboy para **recolher cartão + senha**
3. **Evolução**: agora recolhem o **celular** + senhas de acesso

### Delivery falso

"Entregador" com pacote falso + maquininha manipulada → cobrança falsa na porta.

### Golpe do aniversário

- Usa a **data de aniversário** da vítima como pretexto para uma "entrega"
- Pede **"foto para confirmação"** → usada para abrir contas falsas e solicitar empréstimos no nome da vítima

:::warning Sua foto é uma credencial
A selfie de "confirmação de entrega" pode virar prova de vida para abertura de conta e crédito fraudulento. Nenhum serviço legítimo pede foto para confirmar recebimento.
:::

## Lições centrais

- **App seguro não basta** — criptografia + detecção + autenticação forte são burlados pela ponte humana
- **O fraudador estuda o sistema** — conhece fluxos, barreiras e onde explorá-los
- **O usuário é parte da estratégia** — educação é controle de segurança, não extra

## Reflexão final

Mesmo com monitoramento transacional avançado, o criminoso tende a estar **um passo à frente** — explorando comportamento e desconhecimento. Mitigar fraude exige enxergar a cadeia inteira, **incluindo o fator humano**.

## O que anotar depois

- [ ] A maquininha: por que autenticação forte dificulta a contestação
- [ ] Os 3 pilares: dado + contexto + história
- [ ] Motoboy clássico (cartão) × evolução (celular)
- [ ] O golpe do aniversário — por que pedem a foto
- [ ] "O fraudador estuda o sistema" — o que muda no design

## Referências oficiais

- [CISA — Social Engineering](https://www.cisa.gov/news-events/news/avoiding-social-engineering-and-phishing-attacks)
- [Anuário Brasileiro de Segurança Pública](https://forumseguranca.org.br/anuario-brasileiro-seguranca-publica/)
- [APWG](https://apwg.org/)
