---
sidebar_position: 3
title: "Prevenção de Injeção de Código"
sidebar_label: "🧪  Injeção de Código"
description: "Defesa em camadas contra injeção no back-end (CWE-89/78/943) — prepared statements, validação × sanitização, allowlist > blacklist, ORM não é bala de prata e validate all inputs."
---

# Prevenção de Injeção de Código

:::info Base do Foundation e do Trained
Este tema conecta diretamente com o que já foi documentado:

- **[Input Validation e SQL Injection](/docs/trained/vulnerabilidades/improper-input-validation-and-sql-injection)** — lá a falha em detalhe: como o `' OR 1=1 --` dobra uma query. Aqui o foco é a **estratégia de defesa** em camadas no back-end.
- **[RBAC e Menor Privilégio](/docs/trained/seguranca-no-back-end/gestao-de-acessos-e-privilegios)** — o usuário da aplicação no banco com escopo mínimo é uma das camadas: se a injeção acontecer, o blast radius fica pequeno.
:::

## O que é injeção de código?

Dados maliciosos entram por um campo da aplicação — formulário, parâmetro de API, arquivo — e em vez de serem tratados como **dados**, são interpretados como **comandos**. O atacante reescreve o que o programa vai fazer.

O detalhe que pega muita gente: o input **não precisa vir direto do usuário**. Também são vetores:

- arquivos enviados ou lidos pelo sistema;
- respostas de APIs externas;
- linhas do próprio banco que alguém conseguiu poluir antes (injeção de segunda ordem).

:::tip Frase de bolso
**Validate all inputs** — OWASP Proactive Controls. *Todos* os dados que entram são hostis até prova em contrário, não só os que o usuário digita.
:::

## Tipos comuns

| Tipo | Alvo | Impacto potencial |
|---|---|---|
| **SQL Injection** | Banco de dados relacional | Roubo, alteração ou exclusão de dados |
| **LDAP Injection** | Serviços de diretório (ex.: AD) | Bypass de autenticação/autorização |
| **Command Injection** | Sistema operacional | Execução de comandos no servidor |
| **XPath / NoSQL / ORM Injection** | Tecnologias diversas | Variações — mesmo princípio, outro intérprete |

O denominador comum: **concatenar entrada do usuário em uma string que um interpretador executa**. Troca o alvo, troca o payload — a causa raiz é sempre a mesma.

## A estratégia de defesa em camadas

Nenhuma medida sozinha resolve. A defesa real é o somatório:

```text
Entrada hostil
   │
   ├─ 1. Validação    → formato esperado? (número é número, data é data)
   ├─ 2. Sanitização  → remove o que não deveria estar ali
   ├─ 3. Allowlist    → só aceita valores pré-aprovados
   ├─ 4. Prepared stmt→ dado nunca vira código, mesmo se passou sujo
   ├─ 5. Menor priv.  → se injetar, o usuário do banco não pode nada além do necessário
   └─ 6. Logs/WAF     → tentativas deixam rastro e disparam alerta
```

### 1. Prepared statements (a camada que resolve de verdade)

A causa raiz da injeção é **concatenar strings** para montar comandos. Query parametrizada separa estrutura de dados: o banco sabe que `?` é um valor, jamais parte do SQL.

```ts title="❌ Concatenação — a entrada vira parte do comando"
const query = `SELECT * FROM users WHERE email = '${email}'`;
```

```ts title="✅ Parametrizada — a entrada é sempre dado"
db.query('SELECT * FROM users WHERE email = ?', [email]);
```

### 2. Validação × sanitização (não são a mesma coisa)

- **Validação**: aceitar apenas o que é esperado — um campo de idade aceita número, um campo de UF aceita duas letras.
- **Sanitização**: limpar o que chegou — remover espaços, tags, caracteres de controle antes de processar ou exibir.

Validação pergunta *"é o que eu esperava?"*; sanitização pergunta *"o que preciso tirar daqui?"*. As duas se complementam.

### 3. Escape de caracteres — último recurso

Quando a concatenação realmente não pode ser evitada (sistema legado, driver sem suporte), use as funções de escape **da própria linguagem/driver**. Escape manual com regex caseiro falha — sempre existe um payload que escapa da sua regex.

### 4. Menor privilégio no banco

O usuário que a aplicação usa para conectar no banco deve ter **só o necessário**: se a tela só lê pedidos, o usuário não precisa de `DROP`, `DELETE` ou acesso a outras tabelas. Se a injeção passar por todas as camadas acima, essa é a que limita o estrago — detalhes na página de [RBAC e Menor Privilégio](/docs/trained/seguranca-no-back-end/gestao-de-acessos-e-privilegios).

### 5. Allowlist > blacklist

Prefira enumerar o **permitido** a tentar bloquear o proibido:

- ✅ permitir apenas extensões `[pdf, png]` no upload;
- ❌ tentar listar todas as extensões perigosas — sempre falta uma (`.pHp`, `.phtml`, `.phar`...).

Blacklist é uma corrida que o atacante só precisa vencer uma vez.

### 6. Log e monitoramento

Toda tentativa de injeção deixa rastro: `'` em campos, payloads com `UNION`, `../`, metacaracteres de shell. Logs de WAF, servidor de aplicação e API permitem detectar o ataque **antes** do dano — e entender o que aconteceu depois dele.

## Falsas sensações de segurança

:::warning Cuidado com essas duas
- **"Uso ORM, estou seguro"** — Entity Framework, Hibernate, Prisma e afins parametrizam queries *geradas por eles*. Mas raw queries, métodos dinâmicos e concatenação dentro do ORM continuam injetáveis. ORM reduz a superfície, não elimina.
- **"Esse input é interno, não precisa validar"** — arquivos locais, filas, respostas de integração também são entrada. Se um agente malicioso tiver acesso à rede ou ao servidor, ele controla esses dados.
:::

## O resumo

Injeção de código é crítica porque compromete a aplicação por completo — mas é um dos problemas mais bem resolvidos da engenharia: **parametrize, valide, minimize privilégios e monitore**. Quem concatena string em comando, injeta.

## O que anotar depois

- [ ] Auditar os pontos do sistema onde ainda existe concatenação em query/comando
- [ ] Confirmar permissões do usuário da aplicação no banco (sem `DROP`/`DELETE` desnecessários)
- [ ] Listar entradas "não-óbvias" do sistema: uploads, webhooks, respostas de APIs
- [ ] Verificar se existem allowlists nos uploads e parâmetros de enumeração fixa

## Referências oficiais

- [OWASP — Injection](https://owasp.org/www-community/Injection_Flaws) — visão geral da família de falhas
- [SQL Injection Prevention Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/SQL_Injection_Prevention_Cheat_Sheet.html) — prepared statements e defesas por banco
- [OWASP Proactive Controls](https://owasp.org/www-project-proactive-controls/) — C1: validate all inputs, C2: implement identity and access controls
- [CWE-89](https://cwe.mitre.org/data/definitions/89.html) · [CWE-78](https://cwe.mitre.org/data/definitions/78.html) · [CWE-943](https://cwe.mitre.org/data/definitions/943.html) — catálogos das injeções
