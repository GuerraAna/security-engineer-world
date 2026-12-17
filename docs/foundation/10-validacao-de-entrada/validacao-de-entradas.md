---
sidebar_position: 1
title: "Validação de Entradas e Segurança"
sidebar_label: "🧽  Validação de Entradas"
description: Validação de entrada como defesa primária — tipos de validação (semântica, formato, negócio), sanitização × validação, front × back e os inputs não-óbvios
---

# Validação de Entradas e Segurança

:::note Origem do conteúdo
Notas de estudo — por que validar tudo que entra no sistema é a defesa mais barata e mais eficaz que existe, e onde a maioria erra.
:::

## O modelo universal

```text
Entrada → Processamento → Saída
```

Vale para função simples, sistema complexo ou cadeia de processamento. A entrada pode vir do usuário, de arquivos, banco, APIs — e a maioria dos ataques acontece **no processamento**, com entradas maliciosas alterando o comportamento esperado.

## O que a validação bloqueia

| Ataque | O vetor |
|---|---|
| SQL Injection | Entrada virando query |
| XSS | Entrada virando script na tela |
| RCE | Entrada virando código executável |
| Path Traversal | Entrada virando caminho de arquivo |

**Referências:** OWASP Proactive Controls #3 — *Validate All Inputs*; Injection está no top 3 do OWASP Top 10 desde 2021.

## Os 3 tipos de validação

| Tipo | Verifica | Exemplo |
|---|---|---|
| **Semântica** | O dado faz sentido | É realmente um e-mail? |
| **Formato/tamanho** | Estrutura correta | Número sem letras; data final ≥ inicial |
| **De negócio** | Regra do domínio | Transferência sem saldo → bloqueada |

## Sanitização × validação

| | O que faz | Exemplo |
|---|---|---|
| **Validação** | **Interrompe** o fluxo — usuário corrige | Idade >300 rejeitada |
| **Sanitização** | **Ajusta** o dado | Remove espaços, tira acentos |

:::danger
Sanitização **não substitui** validação. Sanitizar um payload malicioso e deixá-lo passar é o mesmo que não fazer nada — pior: é fazer limpeza de graça pro atacante.
:::

## Onde validar

| Camada | Papel |
|---|---|
| Front-end | UX — burlável por qualquer script |
| **Back-end** | Segurança real — **revalida tudo**, sempre |

:::important
A regra de ouro: o front valida para experiência; o back valida para segurança. Confundir os dois é o erro mais comum.
:::

## Técnicas

Condicionais (`if`), regex, allowlists/denylists.

## Inputs não-óbvios

Input não é só formulário — é **tudo que o sistema processa**:

- Arquivos lidos no servidor
- Logs gravados e relidos
- Configurações carregadas
- Dados de APIs externas
- Dados de outros métodos internos (**second order attacks**)

:::tip Assume breach
Trate como input até dado de fonte "confiável" — a API parceira ou o banco podem estar comprometidos. "Validate all inputs" significa **todos**.
:::

## Boas práticas

- [ ] Validar tudo — não só os campos óbvios
- [ ] Revalidar no back-end independente do front
- [ ] Sanitização como complemento, nunca substituto
- [ ] Validação coerente com o contexto de negócio
- [ ] Inputs internos (arquivos, logs, APIs) no escopo também

## Conclusão

Validação de entrada protege **o negócio** (erros lógicos) e **a segurança** (bloqueia ataques) ao mesmo tempo — e é a camada mais barata de todas. Todo dado processado é potencialmente perigoso, mesmo vindo de dentro.

## O que anotar depois

- [ ] Os 3 tipos de validação e exemplo de cada
- [ ] Sanitização × validação — a diferença fatal
- [ ] Por que front-end valida UX e back-end valida segurança
- [ ] A lista de inputs não-óbvios (second order)

## Referências oficiais

- [OWASP Proactive Controls](https://owasp.org/www-project-proactive-controls/)
- [OWASP Input Validation Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Input_Validation_Cheat_Sheet.html)
- [OWASP Top 10](https://owasp.org/Top10/)
