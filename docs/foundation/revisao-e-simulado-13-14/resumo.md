---
sidebar_position: 1
title: "Resumo — Blocos 13 e 14"
sidebar_label: "📝  Resumo (13-14)"
description: "Revisão dos blocos 13–14 — o Four Question Framework de Shostack aplicável a cada sprint, ameaça × risco × vulnerabilidade, e prevenção a fraudes: framework dos golpes, engenharia social, phishing, golpes físicos, caso Bybit e os 3 pilares antifraude"
---

# Resumo — Blocos 13 e 14

:::note Origem do conteúdo
Resumo e revisão de dois blocos da Foundation: **Threat Modeling (13)** e **Prevenção à Fraudes (14)** — os principais temas e pontos de atenção, com links para aprofundar em cada página.
:::

## O mapa dos dois blocos

```text
13 · Threat Modeling →  perguntar "o que pode dar errado?" antes de construir
14 · Fraudes         →  a última linha de defesa: onde toda falha vira prejuízo real
```

O bloco 13 ensina a **antecipar** as ameaças com um método simples e ágil; o 14 mostra o que acontece quando o ataque ignora a tecnologia e mira o ser humano — e como a organização madura responde nos três tempos (antes, durante, depois).

## Bloco 13 — Threat Modeling

### Por que é subutilizada

Prática essencial, mas negligenciada por falta de tempo, conhecimento ou a percepção errada de que é "complexa demais". O Four Question Framework prova que cabe numa daily.

### O Four Question Framework (Adam Shostack)

| # | Pergunta | Finalidade | Exemplo |
|---|---|---|---|
| 1 | **No que estamos trabalhando?** | Identificar o componente | "Tela de login do e-commerce" |
| 2 | **O que pode dar errado?** | Levantar ameaças | Brute force, SQLi, crawling de API |
| 3 | **O que vamos fazer sobre isso?** | Definir mitigações | CAPTCHA, WAF, rate limit |
| 4 | **Fizemos um bom trabalho?** | Validar suficiência | Medidas bastam? Falta algo? |

- **Sem diagrama obrigatório** — as perguntas estruturam o raciocínio mesmo sem DFD elaborado
- Cada **item do backlog** pode ser a resposta da pergunta 1 — aplicável a **cada sprint**, não precisa do sistema completo

### Conceitos-chave

| Conceito | Definição |
|---|---|
| **Ameaça** | Possibilidade de algo dar errado |
| **Risco** | Probabilidade da ameaça se concretizar |
| **Vulnerabilidade** | Ausência/falha de proteção que permite a exploração |

:::important Prevenir ≠ reagir
Modelar é **não sair da frente do fogão** enquanto o leite esquenta; responder a incidente é **limpar o fogão depois que o leite derramou**. Resposta a incidente não é modelagem.
:::

📖 Ver: [4 Perguntas de Shostack](/docs/foundation/threat-modeling/four-question-framework)

## Bloco 14 — Prevenção à Fraudes

### Por que é a camada final

:::important Fraude ≠ só falha técnica
Um produto pode estar **tecnicamente seguro** e o usuário ainda ser enganado — prevenção a fraudes envolve psicologia humana, comportamento e engenharia social. É onde todas as falhas se materializam em prejuízo real.
:::

### O panorama brasileiro (Anuário 2024)

- **Crimes físicos ↓ × estelionatos digitais ↑** — golpes de WhatsApp, falsas vendas, falsos investimentos, invasões de contas
- Crime digital = **escala massiva + baixo risco** para o fraudador
- **~R$ 186 bilhões** perdidos em fraudes digitais em 2024
- Brasil: "celeiro de golpes" que **exporta metodologias** — e simultaneamente **benchmark internacional** em autenticação e antifraude

📖 Ver: [Introdução](/docs/foundation/prevencao-a-fraudes/introducao)

### O framework dos golpes

```text
Engenharia social (manipulação emocional)
    + Falsa urgência / ameaça
    + Falta de informação da vítima
    + Ferramentas legítimas simulando confiança
    = Golpe
```

| Golpe | Estrutura |
|---|---|
| **Falsa central** | Caller ID falsificado + URA idêntica à real + problema "grave" → coleta dados ou pede token |
| **Falso investimento** | Nomes de fundos reais + linguagem técnica + ganho alto e rápido + depoimentos falsos — ANBIMA: **48%** quase caíram; teve até "IPO" da SpaceX (empresa sem capital aberto) |

📖 Ver: [Principais Golpes](/docs/foundation/prevencao-a-fraudes/principais-golpes-e-fraudes)

### Phishing — a pescaria digital

- Comunicação falsa em **massa** — **1% de queda já paga a operação**
- Iscas: páginas clonadas, **urgência** ("conta será bloqueada"), **campanhas e eventos reais** como muleta de credibilidade
- **O golpe não é o clique — é a jornada**: a vítima é conduzida gradualmente até a ação final
- E-commerce falso: plataforma legítima (Shopify) + aparência de loja conhecida + **Pix para CNPJ de terceiros**

### Identidade e a fraqueza dos dados estáticos

```text
Identificação (dados públicos: CPF, nome)
  → Autenticação (fatores: sabe + tem + é)
  → Autorização (acesso ao recurso)
```

- **CPF e nome são identificação** — públicos por natureza; o golpe precisa transformá-los em autenticação
- **PAN, validade e CVV são estáticos** — fáceis de obter, reutilizáveis; herança das compras por telefone dos anos 80–90
- Evolução: **MFA dinâmico** (chip + PIN, biometria) e **RBA** — autenticação baseada em risco que exige fatores extras conforme o contexto

📖 Ver: [Phishing](/docs/foundation/prevencao-a-fraudes/phishing)

### O golpe como funil — 4 etapas

| Etapa | Ação do golpista | Elemento-chave |
|---|---|---|
| **1. Preparação** | Coleta dados da vítima | Dados pessoais (bases vazadas circulam de graça) |
| **2. Contato** | Telefone, SMS, app | Credibilidade — **dados reais da vítima** (últimos lançamentos) |
| **3. Exploração** | Manipulação emocional | Urgência, medo, ganância |
| **4. Ação final** | Pede token, senha, transferência | **Ação da vítima** |

:::danger >70% pela porta da frente
Mais de 70% dos golpes digitais têm origem na **engenharia social**. Não existe perfil de vítima — existe **comportamento de risco**: senha repetida, pressa, urgência induzida. **Contas laranja** (de terceiros) sustentam a triangulação e a impunidade.
:::

📖 Ver: [Passo a Passo do Golpe](/docs/foundation/prevencao-a-fraudes/passo-a-passo-do-golpe)

### Roubo de celular × engenharia social

| Golpe clássico | Roubo de celular |
|---|---|
| Vítima **é convencida** a transacionar | Terceiros agem **sem consentimento** |

- Aparelho desbloqueado = configurações, apps financeiros, senhas salvas
- **Habitualidade** ajuda a detectar anomalias, mas **não basta** quando o acesso parece legítimo
- Proteção: MFA + recursos do SO + jornada blindada

### Golpes de WhatsApp

- **Sequestro de conta:** o código de verificação por SMS **é a autenticação** — quem o entrega, entrega a conta ("phishing de código")
- **Falso perfil:** foto pública copiada → "mãe, troquei de número" — prevenção: restringir a foto a **contatos salvos**

### Falsa venda online

| Objetivo | Mecanismo |
|---|---|
| **Captura de dados** | Número do cartão → reutilizado em outras compras |
| **Venda falsa direta** | Pago, nunca entregue — desconto atrativo mas *não exagerado* (verossimilhança), FOMO como acelerador |

📖 Ver: [Roubo e WhatsApp](/docs/foundation/prevencao-a-fraudes/roubo-de-celular-e-whatsapp)

### Golpes físicos — maquininha e motoboy

:::danger Autenticação forte contra a vítima
A maquininha **exibe um valor e processa outro** (R$ 25 na tela, R$ 2.500 cobrados). A vítima digitou cartão + senha reais — para o sistema, foi legítimo: a autenticação forte vira **prova contra a vítima** na contestação.
:::

- Framework da fraude: **dado + contexto + história**
- **Falso motoboy:** recolhia cartão + senha do idoso → evoluiu para recolher o **celular**
- **Golpe do aniversário:** "foto de confirmação" vira prova de vida para conta e crédito fraudulento — **sua foto é uma credencial**
- **Falso advogado:** processos públicos + taxas para "dar andamento"

📖 Ver: [Maquininha e Motoboy](/docs/foundation/prevencao-a-fraudes/golpe-da-maquininha-e-do-motoboy)

### Caso Bybit — engenharia social contra o dev

| | |
|---|---|
| **Perda** | ~400 mil ETH ≈ **US$ 1,5 bilhão** (fev/2025) |
| **Ator** | Lazarus Group (ligado à Coreia do Norte) |

```text
ES sobre o time da SafeWallet (GitHub) → infiltrar como colaborador OSS
→ comprometer workstation do dev → código malicioso
→ payload direcionado SÓ à warm wallet da Bybit
```

- **Multiassinatura existia e não bastou** — o elo fraco migrou do cliente para a **supply chain de software**
- Cold wallet (offline, grandes reservas) × hot/warm wallet (operação diária, maior exposição)
- **Irreversibilidade:** sem PIX/TED/chargeback em cripto — transação irreversível = resposta limitada
- Lição: auditoria contínua de dependências open source + conscientização de **toda a equipe técnica**

📖 Ver: [Ataque na Bybit](/docs/foundation/prevencao-a-fraudes/ataque-na-bybit)

### Os 3 pilares antifraude

```text
PREVENÇÃO ──→ DETECÇÃO ──→ REMEDIAÇÃO
 (antes)      (durante)      (depois)
```

| Pilar | O que é | Na indústria auto |
|---|---|---|
| **Prevenção** | Security by Design — repensar dados estáticos, autenticação, jornada | Corrigir a falha **no projeto** |
| **Detecção** | ML 24×7 em cada transação + sinais digitais + **biometria comportamental** (giroscópio/acelerômetro) + alertas contextualizados na jornada | Perceber o erro **na montagem** |
| **Remediação** | Contato com receptor, investigação, listas negativas — **baixa taxa, alto custo** (triangulação) | **Recall** com o carro na rua |

- **O dilema da fricção:** travar demais prejudica o cliente legítimo; de menos, a fraude passa
- **Conclusão multidisciplinar:** não basta pentest ou MFA — engenharia social + jornada como um todo + usuário no centro

📖 Ver: [Como se Proteger](/docs/foundation/prevencao-a-fraudes/como-se-proteger)

## As linhas que conectam tudo

```text
Pergunta 2 do Shostack → o que pode dar errado → mapear ameaças    (13)
Ameaça explorando vulnerabilidade → risco → incidente               (13)
Identificação ≠ autenticação → dado público vira isca               (14)
App seguro ≠ usuário seguro → ES ignora a técnica                   (14)
Autenticação forte + jornada → fricção onde importa                 (14 → 13)
Prevenção > detecção > remediação → custo crescente                 (14)
```

## O que anotar depois

- [ ] As 4 perguntas de Shostack de cor e a metáfora do leite no fogão
- [ ] Ameaça × risco × vulnerabilidade — definir cada um
- [ ] As 4 peças do framework dos golpes e as 4 etapas do funil
- [ ] Por que 1% de queda sustenta o phishing e >70% é engenharia social
- [ ] Dados estáticos × dinâmicos — por que PAN/CVV falha e chip+PIN resiste
- [ ] Os golpes de WhatsApp (sequestro por código, foto de perfil) e a maquininha
- [ ] Bybit: supply chain como vetor e a lição da irreversibilidade
- [ ] Os 3 pilares + a analogia automotiva + o dilema da fricção
- [ ] Fazer o [quiz de 40 questões](/docs/foundation/revisao-e-simulado-13-14/quiz-40-questoes) mirando 32+ acertos

## Referências oficiais

- [Threat Modeling Manifesto](https://www.threatmodelingmanifesto.org/) · [Adam Shostack — Threat Modeling](https://shostack.org/books/threat-modeling-book) · [OWASP Threat Modeling](https://owasp.org/www-community/Threat_Modeling)
- [Anuário Brasileiro de Segurança Pública](https://forumseguranca.org.br/anuario-brasileiro-seguranca-publica/) · [Verizon DBIR](https://www.verizon.com/business/resources/reports/dbir/)
- [CISA — Recognize and Report Phishing](https://www.cisa.gov/secure-our-world/recognize-and-report-phishing) · [APWG](https://apwg.org/) · [ANBIMA](https://www.anbima.com.br/)
- [FBI IC3](https://www.ic3.gov/) · [MITRE ATT&CK — Lazarus Group](https://attack.mitre.org/groups/G0032/)
- [NIST SP 800-63B](https://pages.nist.gov/800-63-3/sp800-63b.html) · [NIST SSDF](https://csrc.nist.gov/Projects/ssdf)
