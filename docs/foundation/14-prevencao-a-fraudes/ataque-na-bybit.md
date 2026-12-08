---
sidebar_position: 7
title: "Caso Bybit — Anatomia de um Mega-Ataque"
sidebar_label: 🥷 Ataque na Bybit
description: O roubo de ~US$1,5 bi em ETH (fev/2025) — engenharia social contra desenvolvedores, supply chain comprometida e por que multiassinatura não bastou
---

# Caso Bybit — Anatomia de um Mega-Ataque

:::note Origem do conteúdo
Notas de estudo — caso público amplamente documentado: o maior roubo de cripto da história, e por que a falha não foi técnica, foi **de confiança na cadeia de suprimentos**.
:::

## O caso

| | |
|---|---|
| **Alvo** | Bybit — uma das maiores exchanges de cripto do mundo |
| **Data** | Fevereiro de 2025 |
| **Perda** | ~400 mil ETH ≈ **US$ 1,5 bilhão** |
| **Ator** | **Lazarus Group** — grupo ligado à Coreia do Norte, histórico de ataques a exchanges |

## Tipos de wallet

| Tipo | Característica | Uso |
|---|---|---|
| **Cold wallet** | Offline, acesso restrito | Grandes reservas |
| **Hot/warm wallet** | Conectada | Operação diária — **maior exposição** |

:::tip Restrição ≠ imunidade
Menos pessoas com acesso = mais segurança — mas **não elimina** engenharia social nem comprometimento interno.
:::

## A proteção que existia (e não bastou)

- **Multiassinatura via Safe{Wallet}** — ferramenta open source para Ethereum
- Transferências de alto valor exigiam **aprovação múltipla**
- Analogia: um "autenticador" para contratos inteligentes — vários fatores, várias pessoas

## O ataque — mirou a cadeia, não a vítima

```text
1. Engenharia social sobre o time da Safe{Wallet} (via GitHub)
2. Infiltração como colaborador open source
3. Comprometimento da workstation de um dev legítimo
4. Alteração maliciosa do código — sem afetar todos
5. Payload direcionado SÓ ao endereço da warm wallet da Bybit
```

Numa transação rotineira, o código malicioso ativou → cold wallet transferiu **400 mil ETH** para endereços do grupo.

:::important Engenharia social mudou de alvo
O golpe não foi contra o usuário final — foi contra **o desenvolvedor**. O link mais fraco migrou da conta do cliente para a cadeia de suprimentos de software.
:::

## As fragilidades exploradas

- Engenharia social contra o **dev**, não o cliente
- Possível vazamento interno sobre o uso da Safe{Wallet}
- Falta de verificação rígida na colaboração open source
- **Open source mal gerenciado = vetor de ataque**

## Lições que atravessam setores

| Princípio | Aplicação |
|---|---|
| Desenvolvimento seguro vai além do código | **Confiança na supply chain**, integridade do código, controle de acesso a repositórios |
| Irreversibilidade muda o cálculo | Cripto: sem PIX/TED/chargeback — **transação irreversível** = resposta limitada |
| O elo fraco é humano em qualquer camada | Usuário, operador **ou** desenvolvedor |

## Conclusão

Fraudes sofisticadas nascem de **pequenas brechas de confiança**: falha de desenvolvimento + exposição de infraestrutura + acesso indevido a repositórios. A resposta: autenticação forte, **auditoria contínua de dependências open source** e conscientização de **toda a equipe técnica** — não só do usuário final.

## O que anotar depois

- [ ] Cold × hot/warm wallet — o que cada uma protege
- [ ] Os 5 passos do ataque (GitHub → workstation → payload direcionado)
- [ ] Por que multiassinatura não impediu
- [ ] Supply chain como vetor — a lição que vai além do cripto
- [ ] Irreversibilidade × mecanismos de recuperação tradicionais

## Referências oficiais

- [FBI — North Korea Responsible for $1.5B Bybit Hack](https://www.ic3.gov/) — atribuição pública
- [Safe{Wallet} — Post-mortem](https://safe.global/)
- [MITRE ATT&CK — Lazarus Group](https://attack.mitre.org/groups/G0032/)
