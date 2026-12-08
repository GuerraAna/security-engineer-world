---
sidebar_position: 8
title: "Como se Proteger — Prevenção, Detecção, Remediação"
sidebar_label: 🛡️ Como se Proteger
description: A estratégia antifraude em 3 pilares — security by design, detecção em tempo real com ML e biometria comportamental, e por que remediação é a parte cara
---

# Como se Proteger — Prevenção, Detecção, Remediação

:::note Origem do conteúdo
Notas de estudo — como organizações maduras estruturam a defesa antifraude em três pilares, e por que a remediação é onde a conta chega.
:::

## Os 3 pilares

```text
PREVENÇÃO ──→ DETECÇÃO ──→ REMEDIAÇÃO
 (antes)      (durante)      (depois)
```

## Pilar 1 — Prevenção: Security by Design

Segurança **integrada desde a concepção** — mais barato e eficiente que agir depois. Decisões estratégicas: autenticação, autorização, identidade, jornada do cliente. Ex.: repensar dados **estáticos** (número de cartão) como forma de autenticação.

:::warning O "ágil distorcido"
Entregar rápido **sem pensar em segurança** não é agilidade — é negligência. Tocar a música errada ≠ expor o dinheiro de alguém. A provocação que fica: **"será que estamos pensando na segurança do cliente final?"**
:::

## Pilar 2 — Detecção: tempo real

Atua **durante** a transação — volume massivo de dados + ML intenso:

- **Dezenas de modelos ativos 24×7** avaliando cada transação
- **Sinais digitais dos canais** → anomalias
- **Biometria comportamental** — giroscópio e acelerômetro (como a pessoa segura o aparelho)
- **Alertas contextualizados na jornada** — ex.: "a conta de destino já foi denunciada" durante o Pix

### O dilema clássico

| Fricção demais | Fricção de menos |
|---|---|
| Prejudica cliente legítimo | Fraude passa |

## Pilar 3 — Remediação: depois da fraude

- Contato com **instituições receptoras** para tentar recuperar valores
- Investigações internas, listas negativas, repressão
- **Baixa taxa de sucesso** — triangulação e movimentação rápida do dinheiro
- **Alto custo** operacional → prova de que prevenir é prioridade

## A analogia automobilística

| Pilar | Na indústria auto |
|---|---|
| Prevenção | Corrigir a falha **no projeto** |
| Detecção | Perceber o erro **na linha de montagem** |
| Remediação | **Recall** — carro já nas ruas |

## Reflexões

- **Pensar como usuário** — projetar com o olhar de quem usa
- **Conscientização** — mensagens claras e confiáveis na jornada
- **Fraude é global** — mesmo padrão em EUA, Inglaterra, China; o Brasil exporta conhecimento além de ser campeão de golpes

## Conclusão: multidisciplinar

:::important
Não basta pentest ou MFA isolados. É preciso entender fraudes + boas práticas + a **jornada como um todo** + benchmarks globais — produtos resilientes com o usuário no centro.
:::

## O que anotar depois

- [ ] Os 3 pilares e quando cada um atua
- [ ] O dilema da fricção (legítimo × fraudulento)
- [ ] A analogia automobilística de cor
- [ ] Biometria comportamental — o que os sensores medem
- [ ] Por que remediação é a resposta mais cara

## Referências oficiais

- [NIST SSDF — Secure Software Development Framework](https://csrc.nist.gov/Projects/ssdf)
- [MITRE ATLAS — Adversarial Threat Landscape for AI](https://atlas.mitre.org/)
- [Anuário Brasileiro de Segurança Pública](https://forumseguranca.org.br/anuario-brasileiro-seguranca-publica/)
