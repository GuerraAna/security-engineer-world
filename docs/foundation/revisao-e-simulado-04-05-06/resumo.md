---
sidebar_position: 1
title: "Resumo — Blocos 04, 05 e 06"
sidebar_label: "📝  Resumo (04-05-06)"
description: Revisão simples dos blocos 04–06 — hierarquia de políticas, patch × hardening × risco iminente, desenvolvimento seguro, produtos (DefectDojo, SAST, Qualys, Cloud Custodian) e pentest × bug bounty
---

# Resumo — Blocos 04, 05 e 06

:::note Origem do conteúdo
Resumo e revisão dos três blocos finais da Foundation: **Políticas e Práticas de Segurança (04)**, **Produtos de Segurança (05)** e **Testes de Penetração (06)** — os principais temas e pontos de atenção, com links para aprofundar em cada página.
:::

## O mapa dos três blocos

```text
04 · Políticas  →  as regras do jogo (o que deve acontecer)
05 · Produtos   →  as ferramentas que fazem acontecer (como operacionalizar)
06 · Pentest    →  a prova de que funciona (validar com adversário simulado)
```

Se os blocos 01–03 ensinaram **o que é risco e como classificá-lo**, os blocos 04–06 mostram **como a organização transforma isso em máquina**: política vira produto, produto vira evidência, pentest vira validação.

## Bloco 04 — Políticas e Práticas de Segurança

### A hierarquia de documentos

| Nível | Documento | Responde |
|---|---|---|
| Estratégico | **Políticas** | O *porquê* e o *quê* — princípios gerais |
| Tático | **Normas** | As regras por tema |
| Operacional | **Procedimentos** | O *como* — passo a passo da execução |

Política só funciona alinhada a **quatro coisas**: estratégia da organização, regulamentações e contratos, frameworks/boas práticas de mercado e melhoria contínua.

📖 Ver: [Introdução do bloco 04](/docs/foundation/politicas-e-praticas-de-seguranca/introducao)

### As três políticas operacionais e a soberana

| Política | Periodicidade | O que faz |
|---|---|---|
| **Patch Management** | Scans mensais | Aplica correções do fornecedor; SLA menor para maior criticidade |
| **Compliance Check (hardening)** | Trimestral, pelo time de segurança | Verifica se a configuração segue o baseline (ex.: CIS) |
| **Risco Iminente** | Quando necessário | **Soberana** — sobrepõe os SLAs, abre war room, relógio em horas |

**Diferença que cai em prova:** patch corrige o que o fornecedor lançou (CVE); hardening verifica se a configuração continua dentro do padrão (baseline). Problemas diferentes, políticas diferentes.

📖 Ver: [Patch, Hardening e Incidentes](/docs/foundation/politicas-e-praticas-de-seguranca/patch-hardening-e-incidentes) · [Políticas de Segurança](/docs/foundation/politicas-e-praticas-de-seguranca/politicas-de-seguranca-da-informacao)

### Desenvolvimento seguro

- A política é **agnóstica de stack** — prescreve o *princípio*, não a ferramenta ("senhas fora do código", não "use o produto X")
- **Proibido:** credenciais fixas no código-fonte (hardcode)
- **Obrigatório no SDLC:** classificação da aplicação + SAST/validações automatizadas
- **Subdocumentos** trazem o específico: diretrizes por tecnologia e mascaramento de dados

📖 Ver: [Desenvolvimento Seguro](/docs/foundation/politicas-e-praticas-de-seguranca/desenvolvimento-seguro)

### Política de pentest em aplicações

- **Elegibilidade** vem de matriz — exposição, normas, criticidade do negócio (não de preferência)
- **Requisitos para executar:** ambiente de homologação estável, massa de dados adequada, app mobile funcional (quando aplicável) e **collection de API** para testes de endpoints
- **Frequência:** homologação durante o ciclo; produção **anualmente**
- **Exceções** têm fluxo formal — nunca improviso

📖 Ver: [Análise de Vulnerabilidades em Aplicações](/docs/foundation/politicas-e-praticas-de-seguranca/analise-de-vulnerabilidades-em-aplicacoes)

## Bloco 05 — Produtos de Segurança

### DefectDojo — o catálogo

- **O que é:** catálogo de aplicações com **identificador único** — sem inventário, não há gestão de risco
- **Acesso:** RBAC por papel + SSO
- **Cadastro:** manual ("Adicionar Produto") ou automático via pipeline de provisionamento
- **Ativação** exige a trinca: `questionário de risco + questionário de requisitos + aprovação do arquiteto`
- **Regra de ouro:** automação ≠ isenção — cadastro automático não pula os questionários

📖 Ver: [DefectDojo](/docs/foundation/produtos-de-seguranca/defectdojo)

### Questionário de risco — as 16 perguntas

Mede **impacto × probabilidade de exploração** — a classificação de risco do bloco 03 virando formulário. Três grupos:

- **Atacante e acesso:** motivação, nível de acesso, público-alvo, habilidade, facilidade de descoberta e exploração, conhecimento da falha (zero-day × CVE pública)
- **Detecção e uso:** monitoramento, quem usa o sistema
- **Impacto:** transações financeiras, volume de dados, conformidade, reputação, dano financeiro, rastreabilidade, disponibilidade

📖 Ver: [Questionário de Risco](/docs/foundation/produtos-de-seguranca/questionario-de-risco)

### SAST no pipeline — os gates

- Gate = **ponto de bloqueio automático** na promoção `branch → develop → main`
- **Thresholds por severidade:** crítica/alta bloqueia, média alerta, baixa registra
- **Falso positivo tem processo:** análise dev + segurança → se real, correção obrigatória; se FP, marcação formal com justificativa registrada e revisável

📖 Ver: [SAST no Pipeline](/docs/foundation/produtos-de-seguranca/sast-no-pipeline)

### Qualys VMDR — infraestrutura

- **CVE × QID:** QID agrupa CVEs relacionados → remediação consolidada (um patch resolve 35 CVEs)
- **~30% das vulnerabilidades não têm CVE** — depender só de lista CVE deixa um terço invisível
- **Compliance check** avalia baseline (configuração) — complementa o patch (CVE)
- **GRC + CMDB** correlaciona achado → ativo → dono; sem agente instalado, o ativo é invisível

📖 Ver: [Qualys VMDR](/docs/foundation/produtos-de-seguranca/qualys-vmdr)

### Cloud Custodian — guardrails em nuvem

| Tipo de guardrail | Gatilho |
|---|---|
| **Event-based** | Reage a evento em tempo real (ex.: `RunInstances`) |
| **Time-based** | Varredura periódica do estado de recursos existentes |

- Arquitetura: `CodeCommit → CodePipeline → CodeBuild → Lambda` + **EventBridge** captura o evento + **IAM Roles** dão a permissão
- **Evidência:** no CloudTrail, a remediação aparece como `TerminateInstances` disparado por `custodian-*`
- **Baseline** vem de frameworks (CIS, NIST, ISO 27001) ou do provedor (Well-Architected etc.)

📖 Ver: [Cloud Custodian](/docs/foundation/produtos-de-seguranca/cloud-custodian)

## Bloco 06 — Testes de Penetração

### O essencial do pentest

- **O que é:** especialistas simulam ataques reais para identificar vulnerabilidades — testa defesas *e* monitoramento
- **Escopos:** caixa preta (sabe nada) × caixa cinza (acesso parcial)
- **Depois do teste:** relatório com sugestões de correção + **reteste** para validar a tratativa
- **Limitação do modelo tradicional:** 1–2× ao ano → brechas abertas por meses
- **Modelo contínuo:** pentester dentro do time, testa a feature na sprint — achados de QA/AppSec viram ponto de partida; **misuse/abuse** (lógica de negócio) só humano pega

📖 Ver: [Pentest](/docs/foundation/testes-de-penetracao/pentest)

### Solicitação e motivadores

- **Empresa grande → self-service** de tickets: escopo + aplicação + justificativa + aprovadores + fornecedores
- **Tipos de teste:** cego (só IP/liberação) × acesso mínimo (testa escalonamento de privilégios)
- **Escopo por objetivo:** "atingir a base de clientes" > "teste tudo"
- **Dois motivadores:** segurança real × compliance — o problema é testar *só* por compliance ("cumprir tabela")
- **SOC 2:** a empresa define *como* atende; o auditor avalia se o processo é eficaz

📖 Ver: [Solicitação de Pentest](/docs/foundation/testes-de-penetracao/solicitacao-e-motivos)

### Bug bounty

- Pesquisadores recompensados por achado — **interno** (colaboradores) ou **externo** (plataformas como HackerOne)
- **Vantagens:** custo por achado, ecossistema global, continuidade
- **Limitações:** exige maturidade (senão afoga), auditorias podem exigir pentest formal, NDA quando há dado sensível
- **Complementaridade:** bounty = cobertura ampla e contínua; pentest = relatório profundo e **auditável**

📖 Ver: [Pentest e Bug Bounty](/docs/foundation/testes-de-penetracao/pentest-e-bug-bounty)

## As linhas que conectam tudo

```text
Baseline → Política → Guardrail → Ferramenta          (04 → 05)
Classificação de risco → SLA → Tratativa               (03 → tudo)
Elegibilidade → Requisitos → Execução → Reteste        (política → pentest)
Achado de scanner → ponto de partida do pentester      (05 → 06)
```

## O que anotar depois

- [ ] Recitar a hierarquia política → norma → procedimento sem consultar
- [ ] Explicar patch × hardening × risco iminente em uma frase cada
- [ ] A trinca de ativação do DefectDojo
- [ ] Event-based × time-based e onde ler a evidência no CloudTrail
- [ ] Por que bug bounty não substitui pentest formal
- [ ] Fazer o [quiz de 40 questões](/docs/foundation/revisao-e-simulado-04-05-06/quiz-40-questoes) mirando 32+ acertos

## Referências oficiais

- [OWASP Top 10](https://owasp.org/Top10/)
- [OWASP Testing Guide](https://owasp.org/www-project-web-security-testing-guide/)
- [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks)
- [NIST SP 800-40 — Enterprise Patch Management](https://csrc.nist.gov/publications/detail/sp/800-40/rev-4/final)
- [Cloud Custodian](https://cloudcustodian.io/)
- [DefectDojo](https://www.defectdojo.org/)
- [Qualys VMDR](https://www.qualys.com/apps/vulnerability-management-detection-response/)
- [PTES — Penetration Testing Execution Standard](http://www.pentest-standard.org/)
- [HackerOne](https://www.hackerone.com/)
