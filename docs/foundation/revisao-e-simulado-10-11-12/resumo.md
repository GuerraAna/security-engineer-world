---
sidebar_position: 1
title: "Resumo — Blocos 10, 11 e 12"
sidebar_label: "📝  Resumo (10-11-12)"
description: Revisão simples dos blocos 10–12 — validação de entradas (semântica × formato × negócio, sanitização × validação, front × back), criptografia (trânsito × descanso, reversível × hash, homologação) e testes automatizados (SAST full × incremental, presets/queries, DAST, IAST)
---

# Resumo — Blocos 10, 11 e 12

:::note Origem do conteúdo
Resumo e revisão de três blocos da Foundation: **Validação de Entrada (10)**, **Criptografia (11)** e **Testes Automatizados de Segurança (12)** — os principais temas e pontos de atenção, com links para aprofundar em cada página.
:::

## O mapa dos três blocos

```text
10 · Validação    →  a porta de entrada: todo dado que chega é suspeito
11 · Criptografia →  o cofre matemático: dado ilegível para quem não tem a chave
12 · Testes       →  a verificação automatizada: scanners achando falha antes do atacante
```

Os três respondem à mesma pergunta de ângulos diferentes: **como a falha não chega em produção** — bloqueando a entrada maliciosa, tornando o dado vazado inútil e detectando a vulnerabilidade cedo, quando corrigir é barato.

## Bloco 10 — Validação de Entrada

### O modelo universal

```text
Entrada → Processamento → Saída
```

A maioria dos ataques acontece **no processamento**, com entradas maliciosas alterando o comportamento esperado: SQLi (entrada vira query), XSS (vira script), RCE (vira código), Path Traversal (vira caminho de arquivo). Injection está no top 3 do OWASP Top 10 — e o controle #3 das Proactive Controls é *Validate All Inputs*.

### Os 3 tipos de validação

| Tipo | Verifica | Exemplo |
|---|---|---|
| **Semântica** | O dado faz sentido | É realmente um e-mail? |
| **Formato/tamanho** | Estrutura correta | Número sem letras; data final ≥ inicial |
| **De negócio** | Regra do domínio | Transferência sem saldo → bloqueada |

### Sanitização × validação

| | O que faz | Exemplo |
|---|---|---|
| **Validação** | **Interrompe** o fluxo — usuário corrige | Idade >300 rejeitada |
| **Sanitização** | **Ajusta** o dado | Remove espaços, tira acentos |

:::danger
Sanitização **não substitui** validação. Sanitizar um payload malicioso e deixá-lo passar é fazer limpeza de graça pro atacante.
:::

### Onde validar e o que conta como input

- **Front-end** valida para UX — qualquer script burla; **back-end** revalida tudo, sempre (a segurança real)
- **Técnicas:** condicionais, regex, allowlists/denylists — regex sozinha não cobre os 3 tipos
- **Inputs não-óbvios:** arquivos, logs, configurações, APIs externas e dados de outros métodos internos (**second order**)
- **Assume breach:** trate como input até dado de fonte "confiável" — "validate all inputs" significa todos

📖 Ver: [Validação de Entradas](/docs/foundation/validacao-de-entrada/validacao-de-entradas)

## Bloco 11 — Criptografia

### Regra número um

:::danger
**Nunca invente sua própria criptografia.** Algoritmos são trabalho de especialistas — o papel do desenvolvedor é aplicar soluções **homologadas**: consultar o time de segurança, usar bibliotecas prontas da linguagem. "Embaralhar dados manualmente" não é segurança.
:::

### O que proteger

| Dado | Sensível? |
|---|---|
| Número isolado ("100") | Não — sem contexto, não identifica nada |
| Nome, e-mail, endereço, senha, CPF | Sim — dados pessoais |
| "R$ 100" **atrelado** a pagador e recebedor | Sim — **o contexto cria a sensibilidade** |

A **LGPD** norteia quais dados exigem proteção obrigatória.

### Os dois momentos críticos

| Momento | Objetivo |
|---|---|
| **Em trânsito** | Dado viajando (formulário, API, PIX) → impedir que terceiros interceptem e leiam |
| **Em descanso** | Dado armazenado (banco, arquivos, backups) → em acesso não autorizado, não pode ser lido |

Backup antigo vazado **ainda contém dados reais e válidos** — descanso inclui o que está fora do banco.

### Reversível × irreversível

| Tipo | Comportamento | Uso |
|---|---|---|
| **Reversível** | Cifra e **decifra** | Dados que precisam ser lidos (ex.: prontuário médico) |
| **Irreversível (hash)** | Não volta ao original | Senhas — compara hash × hash |

:::tip Senha nunca é "descriptografada"
O sistema gera o hash do que você digitou e compara com o hash armazenado. Se um site "recupera" sua senha em texto claro, ela **não estava protegida**.
:::

### Seleção de campos

- **Trânsito:** tudo passa pelo mesmo canal criptográfico — sem escolha campo a campo
- **Descanso:** escolha granular — criptografar só senhas, documentos e campos regulados

📖 Ver: [Introdução à Criptografia](/docs/foundation/criptografia/introducao)

## Bloco 12 — Testes Automatizados de Segurança

### SAST — a análise estática

**Static Application Security Testing**: analisa código-fonte, bytecode ou binário **sem executar** — caixa branca, no início do ciclo (Shift Left).

### Full × incremental

| | **Full** | **Incremental** |
|---|---|---|
| Escopo | 100% do código | Só o que mudou + relacionados (*closure files*) |
| Velocidade | Lento | Muito rápido |
| Quando | Madrugada/fins de semana, periodicamente | Durante o dia — CI, hotfixes |

**Estratégia da esteira:** incremental durante o dia para não travar o pipeline; full à noite para a visão completa.

:::warning Perda de contexto
Muitos incrementais seguidos fazem a ferramenta perder contexto — scans full periódicos são **obrigatórios** (o Checkmarx força um após ~10 incrementais).
:::

**Full obrigatório quando:** muda preset · atualiza a ferramenta · customiza queries · altera >~7% do código · nova branch/primeiro scan · código gerado automaticamente.

📖 Ver: [Fundamentos de SAST](/docs/foundation/testes-automatizados-de-seguranca/fundamentos-de-sast)

### Presets e queries — direcionando o scan

- **Presets** = coleções de queries que definem **quais** falhas o scan busca (severidade, OWASP Top 10, PCI, XSS/SQL-only, customizados) — **um preset ativo por projeto**, e não existe preset por linguagem (o scan detecta)
- **Queries** = regras específicas de detecção (Code Injection, SQLi, problemas de JWT) — inspecionáveis
- **Override** = sobrescrever a query original para ajustar ao projeto e zerar falsos positivos — recurso raro (Checkmarx é das poucas que permitem)

```text
Preset "All" + findings demais → sobrecarga → sem priorização → desmotivação → nada é corrigido
```

**Começar pequeno:** recorte alinhado à threat modeling → priorizar por criticidade → avançar gradualmente.

📖 Ver: [Presets e Queries](/docs/foundation/testes-automatizados-de-seguranca/presets-e-queries)

### SAST × DAST × IAST — a trinca de testes

| Característica | SAST | DAST | IAST |
|---|---|---|---|
| Caixa | Branca | **Preta** | **Cinza** |
| Olha | Código parado | App rodando (HTTP) | Runtime via agente |
| Linguagem | Dependente | Independente | Alta (Java, .NET, Node.js) |
| Momento | Build (pre) | **Post-build** | QA / homologação |
| Contexto | Nenhum | Parcial | **Rico** — executa junto |

### DAST — o teste dinâmico

- Envia **requests maliciosos** à aplicação rodando; detecta a vulnerabilidade pela **resposta**
- **Autenticação é pré-requisito** — sem configurar, só enxerga áreas públicas (Form, Basic/NTLM, Header, Client Certificates, OAuth)
- **API não tem crawler** — precisa de spec: Swagger/OpenAPI, Postman Collection, WSDL
- Políticas: escopo, exclusões via regex, janela (madrugada/fim de semana), rate limit, notificações
- Pipeline: dispara após deploy, **quebra ou não o build** conforme criticidade, abre issues automáticas
- Ferramentas: Acunetix (enterprise), OWASP ZAP, Arachni — **Burp Suite é OAST/manual, não DAST**
- **DAST ≠ pentest:** segue padrões pré-definidos; o pentester pensa, cria e adapta — ajuda, não substitui
- **Nunca em produção direto** — risco de lentidão ou queda

📖 Ver: [DAST](/docs/foundation/testes-automatizados-de-seguranca/dast)

### IAST — o teste interativo

- **Agente no servidor** intercepta requests/responses em tempo real enquanto o **QA testa** (Selenium ou manual) — scanner **passivo**
- Segurança sem atrito: o QA valida a aplicação, o IAST captura os riscos no mesmo passeio
- Benefícios: **menos falsos positivos**, contexto rico para correção, descobre rotas/APIs não exercitadas
- Limitações: linguagens limitadas, **nunca em produção**, precisa de interações reais

📖 Ver: [IAST](/docs/foundation/testes-automatizados-de-seguranca/iast)

## As linhas que conectam tudo

```text
Entrada validada → injeção bloqueada na porta             (10)
Dado sensível → criptografado em trânsito e descanso       (11)
Código → SAST → deploy homologação → DAST/IAST → produção  (12)
Falha achada cedo → correção barata → gate impede promoção (12 → pipeline)
Validação front (UX) × back (segurança) — sempre os dois   (10)
```

## O que anotar depois

- [ ] Os 3 tipos de validação e por que sanitização não substitui validação
- [ ] Front (UX) × back (segurança) — quem revalida o quê
- [ ] Trânsito × descanso e reversível × hash — quando cada um
- [ ] Por que nunca inventar criptografia e o que é "homologado"
- [ ] Full × incremental, closure files e os gatilhos de full obrigatório
- [ ] Preset × query × override — quem direciona, quem detecta, quem ajusta
- [ ] A tabela SAST × DAST × IAST de cor (caixa, momento, contexto)
- [ ] Fazer o [quiz de 40 questões](/docs/foundation/revisao-e-simulado-10-11-12/quiz-40-questoes) mirando 32+ acertos

## Referências oficiais

- [OWASP Proactive Controls](https://owasp.org/www-project-proactive-controls/) · [Input Validation Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Input_Validation_Cheat_Sheet.html)
- [OWASP Cryptographic Storage Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Storage_Cheat_Sheet.html)
- [Lei Geral de Proteção de Dados (LGPD)](https://www.gov.br/anpd/pt-br/assuntos/legislacao) · [NIST Cryptographic Standards](https://csrc.nist.gov/)
- [OWASP DevSecOps Guideline](https://owasp.org/www-project-devsecops-guideline/) · [Source Code Analysis Tools](https://owasp.org/www-community/Source_Code_Analysis_Tools)
- [OWASP ZAP](https://www.zaproxy.org/) · [API Security Top 10](https://owasp.org/API-Security/) · [WebGoat](https://owasp.org/www-project-webgoat/)
- [NIST SAMATE](https://samate.nist.gov/)
