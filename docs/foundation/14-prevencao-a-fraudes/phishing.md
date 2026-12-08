---
sidebar_position: 3
title: Phishing
sidebar_label: 🪝 Phishing
description: A pescaria digital — fraudes em massa por comunicação falsa, a psicologia do convencimento, fatores de autenticação e a fraqueza dos dados estáticos
---

# Phishing

:::note Origem do conteúdo
Notas de estudo — como a "pescaria digital" funciona, por que 1% de queda já sustenta o negócio do fraudador e onde a autenticação estática entra na história.
:::

## O que é phishing

Fraude por **comunicação falsa** (e-mail, SMS, redes sociais) para coletar dados sensíveis. O nome vem da "pescaria": iscas lançadas em massa, esperando alguém morder.

:::tip Escala muda tudo
Diferente do golpe personalizado (falso funcionário), o phishing vai para **milhões** de pessoas — **1% de queda já paga a operação**. Por isso o golpe não precisa ser perfeito, só volumoso.
:::

## Objetivo e mecanismos

**Alvo:** credenciais, dados financeiros, dados de cartão.

**Ferramentas:**

- Páginas falsas com visual idêntico aos sites oficiais
- Mensagens de **urgência** ("sua conta será bloqueada")
- Aproveitamento de **eventos e campanhas reais** — comerciais, shows, promoções em andamento

## Anatomia de 3 golpes comuns

| Golpe | Estrutura |
|---|---|
| **SMS de pontos vencendo** | Genérico, volume massivo — a taxa de conversão mínima já sustenta |
| **E-mail do falso gerente** | Apelo à autoridade + pedido indireto de dados |
| **Falso e-commerce** | Plataforma legítima (ex.: Shopify) + aparência de loja conhecida + Pix para CNPJ de terceiros |

## A psicologia: convencimento gradual

:::important O golpe não é o clique — é a jornada
A vítima não é enganada num instante: é **conduzida**. O envio dos dados ou o pagamento é só a ação final de um processo de convencimento — o "transe" de quem acredita estar falando com o gerente ou achando a promoção da vida.
:::

## Autenticação e phishing

### Os 3 fatores

| Fator | É | Exemplo |
|---|---|---|
| Conhecimento | O que você **sabe** | Senha |
| Posse | O que você **tem** | Token, celular |
| Inerência | O que você **é** | Biometria |

### Etapas do acesso

```text
Identificação (dados públicos: CPF, nome)
  → Autenticação (validação via fatores)
  → Autorização (acesso ao recurso)
```

## A fraqueza dos dados estáticos

:::warning PAN, CVV, validade, nome
Dados de cartão são **estáticos e fáceis de obter** — e ainda servem de "autenticação" no e-commerce. Herança dos anos 80–90, quando compras por telefone se apoiavam nesses mesmos dados fracos. O phishing existe porque essa base nunca foi totalmente substituída.
:::

## A evolução

- **MFA dinâmico**: chip + PIN, tokens, biometria
- **RBA — Risk-Based Authentication**: fatores extras conforme o risco (novo dispositivo, local suspeito)

## Como detectar

- [ ] URL legítima? `cliente-empresa.com.br` ≠ `empresa.com.br`
- [ ] Domínio e remetente conferem?
- [ ] Tom de urgência ou promessa boa demais?
- [ ] O que está sendo pedido — e por quê?

E lembrando: nem todo usuário tem o mesmo letramento digital — **educação contínua protege os mais vulneráveis**.

## Conclusão

O phishing persiste porque é **escalável, barato** e apoiado na dependência histórica de **dados estáticos**. A resposta: **educação + MFA + autenticação baseada em risco** — os três juntos, não um só.

## O que anotar depois

- [ ] Por que 1% de taxa de queda já torna o phishing lucrativo
- [ ] A diferença identificação → autenticação → autorização
- [ ] Os 3 fatores de autenticação
- [ ] Por que dados de cartão são autenticação fraca (herança dos anos 80)
- [ ] RBA: autenticação que escala conforme o risco

## Referências oficiais

- [CISA — Recognize and Report Phishing](https://www.cisa.gov/secure-our-world/recognize-and-report-phishing)
- [APWG — Anti-Phishing Working Group](https://apwg.org/)
- [NIST SP 800-63B — Digital Identity Guidelines](https://pages.nist.gov/800-63-3/sp800-63b.html)
