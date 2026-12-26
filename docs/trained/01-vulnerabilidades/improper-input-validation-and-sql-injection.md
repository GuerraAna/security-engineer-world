---
sidebar_position: 3
title: "Improper Input Validation and SQL Injection"
sidebar_label: 🧪  Input Validation
description: "Improper Input Validation e SQL Injection — CWE-20 como causa raiz da família Injection, CWE-89, laboratório de busca de funcionários com enumeração via UNION, prepared statements × concatenação, erros que vazam informação (CWE-209) e checklist defensivo"
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Improper Input Validation and SQL Injection

:::info Base do Foundation
O conceito de **validação de entradas** como defesa primária já foi coberto em [Validação de Entradas e Segurança](/docs/foundation/validacao-de-entrada/validacao-de-entradas), e a primeira exploração prática de SQL Injection apareceu na [Missão 01 — Intercept e SQLi](/docs/laboratorio/exercicios/missao-01-intercept-e-sqli) do laboratório. Aqui aprofundamos a vulnerabilidade como padrão de engenharia: por que a falta de validação vira injeção, como as respostas do servidor revelam a falha e como projetar a defesa em camadas.
:::

## O que é Improper Input Validation

**Improper Input Validation** (CWE-20) é a fraqueza em que o software aceita dados fornecidos pelo usuário **sem verificar** formato, tipo, tamanho, faixa de valores ou conteúdo — e usa essa entrada diretamente na lógica do sistema.

O ponto crítico: toda entrada externa é **controlada pelo requisitante**. Quando ela é concatenada em uma query SQL, comando de sistema ou template, deixa de ser "dado" e passa a ser interpretada como **código**. É o mesmo princípio de *nunca confiar em input do cliente* que aparece no [IDOR](/docs/trained/vulnerabilidades/insecure-direct-object-references) — aqui com consequência mais profunda: o input não apenas acessa o objeto errado, ele **reescreve a instrução que o servidor executa**.

## Onde aparece nos catálogos

| Catálogo | Entrada | Foco |
|---|---|---|
| **MITRE CWE** | **CWE-20 — Improper Input Validation** | A fraqueza-mãe: entrada não validada usada em partes sensíveis do sistema |
| **MITRE CWE** | **CWE-89 — SQL Injection** | A consequência mais famosa: entrada não validada concatenada em query SQL |
| **OWASP Top 10 Web (2021)** | **A03 — Injection** | Categoria que agrupa SQL, NoSQL, OS command e LDAP injection |
| **MITRE CWE** | **CWE-209 — Error Message Containing Sensitive Information** | O agravante: erros detalhados (stack trace, query, caminhos) que ensinam o atacante |

:::tip causa × consequência
CWE-20 é a **causa raiz**; CWE-89 e as outras injections são **consequências**. Corrigir "o SQL Injection" sem corrigir "a validação de entrada" é tratar o sintoma — a mesma entrada não validada pode alcançar outra query, outro comando ou outro parser amanhã.
:::

## Cenário prático controlado

Laboratório de busca de funcionários com registros fictícios (`Alice`, `Bob`) e colunas como `salary`. O comportamento normal:

- **Sem entrada:** retorna todos os registros;
- **Com um nome:** filtra pelo nome informado.

A partir daí, três sinais revelam a falha — nenhum exige exploit sofisticado:

1. **Metacaractere quebra a query.** Inserir um apóstrofe (`'`) gera erro de sintaxe SQL — o caractere saiu do "dado" e entrou na "estrutura" da query. Pior: a resposta devolve **stack trace completo** (nomes de classes, caminhos de arquivo), evidenciando ausência de tratamento de erro personalizado e entregando informação interna ao atacante.
2. **Comentário anula o resto da query.** Uma entrada que fecha a aspa e abre um **comentário de linha** faz o banco ignorar o restante da instrução — a query executa sem erro e devolve **todos os registros**. Confirmação clara de injeção.
3. **`UNION` enumera o schema.** Com `UNION SELECT`, a resposta legítima é combinada com uma consulta injetada. O erro inicial (*"diferente número de colunas"*) confirma que o comando injetado está sendo processado; ajustando a quantidade de colunas até casar com a query original (aqui, 5), passa-se a **controlar o que volta na resposta** — incluindo a coluna `salary`, que expõe os salários fictícios (Alice: 75 mil; Bob: 40 mil). Uma tentativa com `surname` falha com erro de "coluna inexistente" — cada erro também mapeia o schema.

:::warning Erro também é resposta
Cada mensagem de erro detalhada é uma aula gratuita sobre o banco: revela que a entrada é concatenada, quantas colunas a query tem, quais colunas existem e qual tecnologia roda por trás. O CWE-209 transforma um bug de UX em ferramenta de reconhecimento.
:::

## Análise de código — inseguro × seguro

<Tabs>
  <TabItem value="insecure" label="❌ Inseguro" default>

```ts title="Padrão vulnerável — entrada concatenada direto na query"
// GET /employees?name=...
function findEmployee_unsecure(name: string) {
  const query = "SELECT * FROM employees WHERE name = '" + name + "'";
  return db.query(query); // name vira parte da instrução SQL
}
```

O valor de `name` é embutido na string SQL. Qualquer metacaractere (`'`, `;`, sequência de comentário) altera a estrutura da query — e o servidor executa o resultado sem questionar.

  </TabItem>
  <TabItem value="secure" label="✅ Seguro">

```ts title="Correção — parametrização separa dado de instrução"
function findEmployee_secure(name: string) {
  const query = "SELECT * FROM employees WHERE name = ?";
  return db.query(query, [name]); // name viaja como dado, nunca como SQL
}
```

Com **prepared statements**, o driver envia a estrutura da query e os valores separadamente: o banco trata `name` como dado literal — um apóstrofe vira só um caractere, não uma quebra de sintaxe. ORMs maduros (Prisma, TypeORM, Hibernate) parametrizam por padrão — o risco volta quando se usa *raw query* com interpolação.

A validação de entrada continua valendo como **defesa em profundidade** por cima da parametrização:

1. **Formato:** o campo `name` aceita só letras, espaços e acentos? (allowlist de caracteres)
2. **Tamanho:** cabe no esperado (ex.: máx. 100 chars)?
3. **Tipo/faixa:** identificadores numéricos são realmente numéricos e positivos?

  </TabItem>
</Tabs>

## Não é só SQL — e não é só web

- **Outras injections:** a mesma entrada não validada injeta em NoSQL, LDAP, OS command e template engines — o padrão é sempre *dado tratado como código*.
- **APIs têm o mesmo risco:** só muda o formato da resposta (JSON em vez de HTML). Campo de busca, filtro de endpoint e body de POST são inputs iguais.

## Impactos

- **Exposição de dados sensíveis:** salários, e-mails, telefones — qualquer coluna alcançável pela query;
- **Reconhecimento do banco:** erros e respostas mapeiam tabelas, colunas e tecnologia;
- **Manipulação destrutiva:** comandos como `DELETE`/`TRUNCATE` ao alcance quando a conta do banco tem privilégio sobrando.

:::important Mensagem-chave
*"Com tempo e recursos, um atacante explora tudo o que quiser quando há falha na validação de entradas."*
:::

## Boas práticas e recomendações

**Na entrada:**

- **Nunca confiar em input do usuário** — validar tudo server-side (validação no front é UX, não segurança);
- Preferir **allowlist** (aceitar só o formato esperado) a denylist (bloquear o que parece malicioso — sempre incompleta);
- Validar **tipo, formato, tamanho e faixa** — rejeitando cedo, antes da entrada tocar lógica ou persistência.

**Na camada de dados:**

- **Prepared statements / parametrização em toda query** — sem exceção para "queries internas";
- ORM seguro no acesso comum; em *raw query*, nunca interpolar entrada;
- Conta do banco com **privilégio mínimo** — se a aplicação só lê funcionários, o usuário do banco não precisa de `DELETE`/`DROP`.

**Na saída e nos erros:**

- Mensagens de erro **genéricas para o usuário** (ex.: "falha na operação") e detalhes apenas em **log interno**;
- Páginas de erro customizadas — nunca stack trace em produção (CWE-209);
- **Validação de saída:** a resposta não deve devolver campos que o usuário não deveria ver — mesmo princípio do IDOR, filtrar por permissão.

**Na operação:**

- **Monitorar logs** por padrões de exploração (metacaracteres, comentários, `UNION` repetido);
- **Testes periódicos:** scanners SAST/DAST e revisão de código mirando concatenação de queries.

### Checklist rápido contra Improper Input Validation

- [ ] Toda entrada externa é validada no servidor (tipo, formato, tamanho, faixa)?
- [ ] Nenhuma query é montada por concatenação ou interpolação de strings?
- [ ] Prepared statements ou ORM parametrizado em 100% dos acessos a dados?
- [ ] Erros em produção são genéricos — sem stack trace, query ou caminhos?
- [ ] A resposta só expõe campos que o usuário tem permissão de ver?
- [ ] A conta do banco tem privilégio mínimo (sem `DELETE`/`DROP` desnecessário)?
- [ ] Logs monitoram padrões de exploração?

## O que anotar depois

- [ ] CWE-20 como causa raiz × CWE-89 como consequência — por que corrigir o sintoma não basta
- [ ] Os três sinais do laboratório: metacaractere, comentário de linha, `UNION` com ajuste de colunas
- [ ] CWE-209 — por que stack trace e mensagens detalhadas ensinam o atacante
- [ ] Prepared statement × concatenação — e o risco que retorna em *raw query* de ORM
- [ ] Validação como defesa em profundidade por cima da parametrização (allowlist > denylist)
- [ ] O risco é idêntico em API — muda o formato da resposta, não a vulnerabilidade

## Referências oficiais

- [OWASP Top 10 — A03:2021 Injection](https://owasp.org/Top10/A03_2021-Injection/) — categoria de injeção no ranking web
- [OWASP Cheat Sheet — SQL Injection Prevention](https://cheatsheetseries.owasp.org/cheatsheets/SQL_Injection_Prevention_Cheat_Sheet.html) — defesas primárias e complementares contra SQLi
- [OWASP Cheat Sheet — Query Parameterization](https://cheatsheetseries.owasp.org/cheatsheets/Query_Parameterization_Cheat_Sheet.html) — prepared statements por linguagem
- [OWASP Cheat Sheet — Input Validation](https://cheatsheetseries.owasp.org/cheatsheets/Input_Validation_Cheat_Sheet.html) — allowlist, formatos e validação por tipo de dado
- [MITRE CWE-20 — Improper Input Validation](https://cwe.mitre.org/data/definitions/20.html) — a fraqueza-mãe
- [MITRE CWE-89 — SQL Injection](https://cwe.mitre.org/data/definitions/89.html) — a consequência clássica
- [MITRE CWE-209 — Error Message Containing Sensitive Information](https://cwe.mitre.org/data/definitions/209.html) — vazamento via mensagens de erro
