---
sidebar_position: 4
title: "Business Logic Errors"
sidebar_label: 🔁  Business Logic
description: "Business Logic Errors — falhas de design e validação de regras de negócio (CWE-840, OWASP A04, API6), cenário de fraude em programa de indicação com abuso automatizado, mitigações em camadas (rate limiting, verificação de identidade) e prevenção via threat modeling"
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Business Logic Errors

:::info Base do Foundation
As bases para este tema já foram cobertas em [Threat Modeling — Shostack's 4 Questions](/docs/foundation/threat-modeling/four-question-framework) e [Como se Proteger — Prevenção a Fraudes](/docs/foundation/prevencao-a-fraudes/como-se-proteger). Aqui aprofundamos a categoria que conecta os dois mundos: quando o problema não é um bug técnico, mas o **próprio desenho da regra de negócio**.
:::

## O que são Business Logic Errors

**Business Logic Errors** (ou *Business Logic Flaws*) são falhas no **fluxo e nas regras de negócio** de uma aplicação — não no código. O sistema executa exatamente o que foi projetado para fazer; o problema é que o que foi projetado **pode ser abusado**.

Diferente de um SQL Injection ou de um IDOR — em que algo "quebra" (sintaxe, autorização) —, aqui **nada quebra**: cada requisição é válida, cada chamada funciona, e o resultado ainda assim é fraude. É a vulnerabilidade do *abuse case*: a funcionalidade legítima usada de forma maliciosa.

## Onde aparece nos catálogos

| Catálogo | Entrada | Foco |
|---|---|---|
| **MITRE CWE** | **CWE-840 — Business Logic Errors** | Categoria-mãe: fraquezas na lógica e nas regras de negócio da aplicação |
| **OWASP Top 10 Web (2021)** | **A04 — Insecure Design** | Falhas de design e modelagem de ameaças — "secure design" ausente, não implementação errada |
| **OWASP API Security (2023)** | **API6 — Unrestricted Access to Sensitive Business Flows** | Abuso automatizado de fluxos sensíveis (indicação, compra, reserva, cupom) por bots e scripts |

:::tip Por que scanners não detectam
SAST/DAST procuram padrões técnicos (concatenação de query, falta de sanitização). Uma falha de negócio é **dependente de contexto**: a ferramenta não sabe o que o fluxo "deveria" permitir — só quem entende a regra (ou a modela) percebe o abuso.
:::

## Cenário prático controlado

Laboratório com um **programa de indicação fictício**: um funcionário ganha pontos quando amigos abrem conta usando seu código de indicação (`Billy123`); os pontos viram recompensas.

O fluxo tem três premissas ingênuas:

1. A API pública de criação de conta aceita o código de indicação sem verificar nada;
2. Não há verificação de identidade do "amigo" — a conta nasce válida;
3. Não há limite de volume ou frequência por usuário/IP.

O abuso é trivial: um **loop simples** cria `friend1`, `friend2`… `friend50` — todas com o mesmo código de indicação. Resultado: **1.250 pontos fraudulentos**, sem uma única requisição "maliciosa" no sentido técnico.

| Sinal | O que revela |
|---|---|
| API pública aceita indicação sem verificação | A regra assume boa-fé — não há gate de validação |
| Conta criada já concede pontos | O valor é liberado **antes** da identidade ser confirmada |
| 50 contas em sequência passam | Zero controle de frequência/volume — automação não detectada |

## Mitigações em camadas

<Tabs>
  <TabItem value="vulnerable" label="❌ Sem mitigação" default>

```text title="Fluxo vulnerável — valor concedido sem validação"
POST /accounts { name: "friendN", referral: "Billy123" }
   │
   ▼
conta criada ✓ → pontos creditados ✓
   │
   ▼
loop ×50 → 1.250 pontos falsos
```

Nenhuma camada questiona a criação: sem limite de requisições, sem bloqueio de IP, sem verificação de identidade — pontos concedidos no ato da criação.

  </TabItem>
  <TabItem value="mitigated" label="✅ Com mitigações">

```text title="Mesmo script, resultado diferente"
POST /accounts { name: "friendN", referral: "Billy123" }
   │
   ├─ rate limiting (>5 req/min por IP) → 429
   ├─ IP suspeito → blacklist/bloqueio
   └─ conta criada → estado "pendente de verificação"
            │
            ▼
      verificação de identidade (documento tipo CPF/SSN)
            │
            ▼
      só então: conta válida → pontos creditados
```

As quatro camadas aplicadas:

1. **Rate limiting** — máximo de requisições por IP por janela de tempo;
2. **Verificação/bloqueio de IP** — comportamento suspeito entra em blacklist;
3. **Verificação de identidade** — conta só é válida após validar dado sensível (documento);
4. **Limite de tentativas** — teto de criações por usuário/IP.

**Resultado:** o mesmo loop produz apenas **2 contas em estágio de verificação**; o resto é bloqueado por IP ou limite — e **nenhum ponto é concedido**, porque nenhuma conta foi efetivamente validada.

  </TabItem>
</Tabs>

:::warning O ponto-chave não é o bloqueio — é a ordem
Rate limiting reduz o volume, mas a correção estrutural foi **inverter a ordem**: verificar identidade **antes** de conceder valor. Controle de frequência sem gate de validação só deixa a fraude mais lenta — não impossível.
:::

## Prevenção primária: threat modeling no design

A recomendação central é antecipar o abuso **na modelagem da funcionalidade** — as mesmas quatro perguntas de Shostack aplicadas à regra de negócio:

- **Quem pode executar o fluxo?** (qualquer um? autenticado? verificado?)
- **Quando o valor é concedido?** (na criação? após validação? após confirmação do terceiro?)
- **O que pode dar errado?** (automação, contas fake, mesma identidade repetida, código auto-referenciado)
- **O que estamos fazendo sobre isso?** (gates de validação, limites, monitoramento)

Falhas de negócio são comuns, caras e **difíceis de achar depois** — a prevenção tem que nascer no design, não no postmortem da fraude.

## Boas práticas e recomendações

- Modele **abuse cases** além de use cases — para cada funcionalidade, pergunte "como abusariam disso?";
- Trate **incentivos como alvo**: pontos, cupons, convites e dinheiro assumem automação desde o dia zero;
- **Verifique antes de conceder** — valor só flui depois de identidade/condição validada;
- **Rate limiting + regras de velocidade** por usuário, IP, device e fingerprint — não só por endpoint;
- **Deny by default** nas transições de estado de negócio (pendente → verificado → recompensado);
- **Monitore métricas de negócio**, não só as técnicas — picos de criação, concentração por código/IP são sinais de fraude.

### Checklist rápido contra Business Logic Errors

- [ ] O fluxo concede valor (pontos, desconto, acesso)? Assuma automação;
- [ ] Existe verificação de identidade/condição **antes** da concessão?
- [ ] Há rate limiting e limites por usuário/IP/device?
- [ ] Cada transição de estado é validada server-side (sem pular etapa via chamada direta)?
- [ ] Métricas de negócio são monitoradas para anomalias (volume, concentração, velocidade)?
- [ ] O threat modeling da funcionalidade cobriu abuse cases?

## O que anotar depois

- [ ] Diferença de falha técnica × falha de negócio — "nada quebra, tudo funciona, e ainda assim é fraude"
- [ ] CWE-840 × A04 Insecure Design × API6 (sensitive business flows) — onde cada termo aparece
- [ ] A correção estrutural do laboratório: verificar **antes** de conceder valor, não só limitar volume
- [ ] Por que scanners não detectam — dependência de contexto do negócio
- [ ] Threat modeling como prevenção primária — abuse cases no design
- [ ] Monitoramento de métricas de negócio como detecção de fraude

## Referências oficiais

- [MITRE CWE-840 — Business Logic Errors](https://cwe.mitre.org/data/definitions/840.html) — a categoria-mãe das falhas de lógica de negócio
- [OWASP Top 10 — A04:2021 Insecure Design](https://owasp.org/Top10/A04_2021-Insecure_Design/) — falhas de design × falhas de implementação
- [OWASP API Security — API6:2023 Unrestricted Access to Sensitive Business Flows](https://owasp.org/API-Security/editions/2023/en/0xa6-unrestricted-access-to-sensitive-business-flows/) — abuso automatizado de fluxos sensíveis
- [OWASP WSTG — Testing for Business Logic](https://owasp.org/www-project-web-security-testing-guide/latest/4-Web_Application_Security_Testing/10-Business_Logic_Testing/README) — guia de testes de lógica de negócio
- [OWASP Cheat Sheet — Threat Modeling](https://cheatsheetseries.owasp.org/cheatsheets/Threat_Modeling_Cheat_Sheet.html) — modelagem de ameaças aplicada
- [PortSwigger — Business logic vulnerabilities](https://portswigger.net/web-security/logic-flaws) — exemplos e categorias de logic flaws
