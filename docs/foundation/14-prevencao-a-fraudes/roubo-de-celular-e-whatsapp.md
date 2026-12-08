---
sidebar_position: 5
title: Roubo de Celular e Golpe do WhatsApp
sidebar_label: 📱 Roubo e WhatsApp
description: O roubo físico do aparelho como vetor de fraude — acesso sem consentimento, o papel da habitualidade, sequestro de conta e falso perfil no WhatsApp e a falsa venda online
---

# Roubo de Celular e Golpe do WhatsApp

:::note Origem do conteúdo
Notas de estudo — quando a fraude não precisa convencer ninguém: o aparelho roubado como chave, e os golpes de WhatsApp que usam sua identidade contra seus contatos.
:::

## Roubo de celular — o cenário

Ocorrência frequente — muitas vezes com o aparelho **desbloqueado** (em uso durante pedaladas, caminhadas).

### Diferença vs. engenharia social

| Golpe clássico | Roubo de celular |
|---|---|
| Vítima **é convencida** a transacionar | Terceiros agem **sem consentimento** |
| Ação parte do usuário enganado | Acesso forçado pelo aparelho |

:::warning A armadilha da habitualidade
Quando a transação "parte do próprio cliente" em ambiente habitual, regras automáticas têm dificuldade de bloquear. Habitualidade é central na detecção de anomalias — mas **insuficiente quando o acesso parece legítimo**.
:::

### Estratégias de proteção

- **MFA** — login nunca só com senha
- **Recursos do SO** — Face ID, Touch ID, senhas, padrões
- **Design** — jornada `identificação → autenticação → autorização` blindada

## O que o aparelho expõe

| Estado | O que o criminoso consegue |
|---|---|
| Desbloqueado | Configurações, apps financeiros, senhas salvas/anotadas |
| Bloqueado | Barreiras do SO — mas ainda há tentativas técnicas |

## Golpes de WhatsApp

### Sequestro de conta

1. Criminoso inicia a **troca de dispositivo** da conta da vítima
2. A vítima recebe o **código por SMS**
3. Ao compartilhar o código → conta ativada no aparelho do golpista

:::tip É phishing de código
O sequestro depende da **colaboração da vítima** — sem ela entregar o código, não há golpe. O SMS de verificação é a autenticação: quem entrega, entrega a conta.
:::

### Falsidade com foto de perfil

1. Golpista obtém a **foto pública** da vítima (se a privacidade permitir)
2. Cria **novo número com a foto** dela
3. Escreve aos contatos: *"mãe, troquei de número… preciso de dinheiro"*

**Prevenção:** restringir a foto do perfil a **contatos salvos** nas configurações de privacidade.

## Falsa venda online

- Sites imitando lojas conhecidas
- Descontos atrativos — **mas nem sempre exagerados** (para parecer verossímil)
- FOMO como acelerador

| Objetivo | Mecanismo |
|---|---|
| **Captura de dados** | Número do cartão → reutilizado em outras compras |
| **Venda falsa direta** | Pago, **nunca entregue** |

## Conexões importantes

- **Fatores de autenticação + habitualidade** = os pilares da detecção comportamental
- O ataque explora **falha humana** — confiar no contato, digitar dados em site falso
- Segurança é **decisão de design** — usar os recursos do SO e a lógica da jornada

## O que anotar depois

- [ ] Roubo × engenharia social — quem executa a ação
- [ ] Por que habitualidade sozinha não basta
- [ ] O fluxo do sequestro de conta (código SMS = a autenticação)
- [ ] Foto pública → falso perfil — e a configuração que impede
- [ ] Falsa venda: os 2 objetivos (captura × venda direta)

## Referências oficiais

- [WhatsApp — Conta roubada e privacidade](https://faq.whatsapp.com/)
- [CISA — Social Engineering](https://www.cisa.gov/news-events/news/avoiding-social-engineering-and-phishing-attacks)
- [NIST SP 800-63B](https://pages.nist.gov/800-63-3/sp800-63b.html)
