---
sidebar_position: 1
title: Introdução à Criptografia
sidebar_label: 🔐 Introdução
description: Criptografia para desenvolvedores — não inventar algoritmos, aplicar soluções homologadas. Dados sensíveis (LGPD), trânsito × descanso e reversível × hash
---

# Introdução à Criptografia

:::note Origem do conteúdo
Notas de estudo — o papel da criptografia no desenvolvimento de aplicações: quando usar, o que proteger e por que nunca inventar a própria.
:::

## O que este tema é (e não é)

Criptografia não é criar algo novo — é conhecimento estabelecido há milênios (a referência chega à Grécia Antiga). Para quem desenvolve, o ponto é **quando** e **por que** usar — não **como construir** algoritmos.

:::danger Regra número um
Nunca invente sua própria criptografia. Algoritmos são trabalho de especialistas e pesquisadores matemáticos — o papel do desenvolvedor é aplicar corretamente soluções **homologadas e aprovadas**. "Embaralhar dados manualmente" não é segurança.
:::

## O que proteger: dados sensíveis

Nem todo dado precisa de criptografia:

| Dado | Sensível? |
|---|---|
| Número isolado ("100", "2000") | Não — sem contexto, não identifica nada |
| Nome, e-mail, endereço, senha, CPF | Sim — dados pessoais |
| "R$ 100" **atrelado** a quem pagou e quem recebeu | Sim — o contexto cria a sensibilidade |

A **LGPD** norteia quais dados exigem proteção obrigatória.

## Os dois momentos críticos

### Em trânsito

Dado indo de A para B — formulário de internet banking, pagamento PIX, chamada de API. Objetivo: **impedir que terceiros interceptem e leiam** durante a transmissão.

### Em descanso

Dado armazenado — banco, arquivos, backups, fitas offline. Backup antigo vazado **ainda contém dados reais e válidos**. Objetivo: em acesso não autorizado, o dado **não pode ser lido**.

## Como aplicar corretamente

1. **Consultar o time de segurança** — algoritmos e padrões já definidos
2. **Usar bibliotecas prontas** da linguagem (C#, Java, Python — funções homologadas)
3. **Nunca criar métodos próprios**

## Reversível × irreversível

| Tipo | Comportamento | Uso |
|---|---|---|
| **Reversível** | Cifra e **decifra** | Dados que precisam ser lidos (ex.: prontuário médico) |
| **Irreversível (hash)** | Não volta ao original | Senhas — armazena o hash, valida comparando hash × hash |

:::tip Senha nunca é "descriptografada"
O sistema não recupera sua senha — ele gera o hash do que você digitou e compara com o hash armazenado. Se um site "recupera" sua senha em texto claro, ela não estava protegida.
:::

## Seleção de campos

| Momento | Controle |
|---|---|
| Trânsito | Tudo passa pelo mesmo canal criptográfico — sem escolha campo a campo |
| Descanso | Escolha granular — criptografar só senhas, documentos, campos regulados |

## Mensagem final

Use soluções **testadas, validadas e homologadas**. Busque orientação da equipe de segurança. Criptografia não é reinventar a roda — é **aplicar corretamente o que já existe**.

## O que anotar depois

- [ ] Os dois momentos críticos e o objetivo de cada um
- [ ] Reversível × hash — quando cada um
- [ ] Por que contexto transforma dado neutro em sensível
- [ ] A regra: consultar segurança + biblioteca pronta, nunca inventar

## Referências oficiais

- [Lei Geral de Proteção de Dados (LGPD)](https://www.gov.br/anpd/pt-br/assuntos/legislacao)
- [OWASP Cryptographic Storage Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Storage_Cheat_Sheet.html)
- [NIST Cryptographic Standards](https://csrc.nist.gov/)
