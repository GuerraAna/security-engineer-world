---
sidebar_position: 2
title: "Quiz de Revisão — 40 Questões"
sidebar_label: "✍️  Quiz — 40 Questões"
description: Simulado de 40 questões cobrindo os blocos 04–06 — Políticas e Práticas de Segurança, Produtos de Segurança e Testes de Penetração — com gabarito comentado
---

# Quiz de Revisão — 40 Questões

:::note Como usar
40 questões de múltipla escolha cobrindo os três blocos finais da Foundation: **Políticas e Práticas de Segurança (04)**, **Produtos de Segurança (05)** e **Testes de Penetração (06)**. Responda antes de abrir o gabarito colapsável — quem acerta a maioria aqui passa tranquilo em avaliações sobre o mesmo conteúdo.
:::

## Bloco 04 — Políticas e Práticas de Segurança

### 1. Qual é a ordem correta da hierarquia de documentos de segurança?

- a) Normas → Políticas → Procedimentos
- b) Políticas → Normas → Procedimentos
- c) Procedimentos → Normas → Políticas
- d) Políticas → Procedimentos → Normas

<details>
<summary>Gabarito</summary>

**Correta: b** — Políticas (estratégico, o *porquê*) → Normas (tático, as regras) → Procedimentos (operacional, o *como*).

</details>

### 2. Um procedimento de patch management se enquadra em qual nível da hierarquia?

- a) Estratégico
- b) Tático
- c) Normativo
- d) Operacional

<details>
<summary>Gabarito</summary>

**Correta: d** — Procedimentos são o nível **operacional**: o passo a passo da execução das atividades.

</details>

### 3. Uma política de segurança só funciona se estiver alinhada com quais elementos?

- a) Somente com a legislação nacional
- b) Com diretrizes do time de RH
- c) Com estratégia da organização, regulamentações/contratos, frameworks e boas práticas de mercado e melhoria contínua
- d) Apenas com os SLAs internos

<details>
<summary>Gabarito</summary>

**Correta: c** — Os quatro alinhamentos: estratégia interna + obrigações externas + referências de mercado + melhoria contínua.

</details>

### 4. Qual é o objetivo principal do hardening?

- a) Aumentar a velocidade dos sistemas
- b) Reduzir a superfície de ataque ajustando configurações padrão
- c) Criar backups automáticos
- d) Monitorar o desempenho das aplicações

<details>
<summary>Gabarito</summary>

**Correta: b** — Hardening reduz a superfície de ataque — ex.: trocar senha padrão e desativar funções não utilizadas.

</details>

### 5. Segundo as práticas de configuração segura, o que deve ser feito com serviços desnecessários em servidores?

- a) Serem atualizados mensalmente
- b) Serem mantidos como fallback
- c) Serem desativados
- d) Serem monitorados apenas

<details>
<summary>Gabarito</summary>

**Correta: c** — Serviço desnecessário é superfície de ataque sem benefício: desativa.

</details>

### 6. Qual é a diferença entre patch management e hardening?

- a) São sinônimos — os dois aplicam correções de segurança
- b) Patch corrige falhas lançadas pelo fornecedor; hardening verifica se a configuração segue o baseline
- c) Patch é trimestral; hardening é mensal
- d) Patch é feito pelo time de segurança; hardening pelos desenvolvedores

<details>
<summary>Gabarito</summary>

**Correta: b** — Patch trata o que o **fornecedor** publicou (CVE); compliance check de hardening valida a **configuração** contra o baseline — frentes e SLAs diferentes.

</details>

### 7. Qual é a periodicidade típica das varreduras de vulnerabilidades na política de patch management?

- a) Anual
- b) Trimestral
- c) Mensal
- d) Diária

<details>
<summary>Gabarito</summary>

**Correta: c** — Scans **mensais** para identificar vulnerabilidades; SLAs diferenciados por criticidade — maior risco, menor prazo.

</details>

### 8. Quem executa o compliance check de hardening e com que frequência?

- a) Fornecedor externo, anualmente
- b) Time de segurança, trimestralmente
- c) Desenvolvedores, a cada deploy
- d) Auditoria, mensalmente

<details>
<summary>Gabarito</summary>

**Correta: b** — Executado pelo **time de segurança** com periodicidade **trimestral**, sobre itens definidos previamente pela arquitetura.

</details>

### 9. O que caracteriza a política de incidente de risco iminente?

- a) Ela opera apenas em horário comercial
- b) Ela é soberana — sobrepõe os SLAs de patch e hardening e aciona war rooms
- c) Ela se aplica apenas a aplicações web
- d) Ela substitui a necessidade de pentest

<details>
<summary>Gabarito</summary>

**Correta: b** — Quando o risco é iminente ou em exploração ativa, os SLAs normais são suspensos: war room multidisciplinar e resposta em horas.

</details>

### 10. Situação: uma vulnerabilidade crítica em um componente amplamente usado está sendo **ativamente explorada** na internet. Qual política deve ser acionada?

- a) Compliance check de hardening trimestral
- b) Política de desenvolvimento seguro
- c) Incidente de risco iminente — war room e SLA agressivo
- d) Aguardar o próximo ciclo mensal de scans

<details>
<summary>Gabarito</summary>

**Correta: c** — Exploração ativa = risco iminente. A política soberana entra em cena com resposta imediata, não o ciclo de rotina.

</details>

### 11. Por que a política de desenvolvimento seguro **não** prescreve tecnologia específica?

- a) Porque tecnologia não importa para segurança
- b) Para não precisar de subdocumentos
- c) Porque ela é agnóstica de stack — prescreve o princípio e o resultado, válido para qualquer linguagem
- d) Porque cada desenvolvedor escolhe suas próprias regras

<details>
<summary>Gabarito</summary>

**Correta: c** — Boa política prescreve *o quê* se espera ("senhas fora do código"), não *qual ferramenta* usar. As especificidades ficam nos subdocumentos por stack.

</details>

### 12. O que a política de desenvolvimento seguro proíbe em relação a senhas?

- a) Senhas com mais de 12 caracteres
- b) Uso de gerenciadores de senha
- c) Senhas fixas no código-fonte (hard-coded credentials)
- d) Rotação periódica de senhas

<details>
<summary>Gabarito</summary>

**Correta: c** — Credenciais nunca ficam hard-coded no código: armazenamento seguro e **fora do código-fonte**.

</details>

### 13. Quais são as etapas obrigatórias no ciclo de desenvolvimento segundo a política de desenvolvimento seguro?

- a) Apenas code review manual
- b) Classificação da aplicação e SAST/validações automatizadas
- c) Deploy direto em produção com monitoramento
- d) Testes de usabilidade

<details>
<summary>Gabarito</summary>

**Correta: b** — Classificação (contextualiza o risco do sistema) + validações automatizadas (detectam falhas antes da produção) — o Shift Left institucionalizado.

</details>

### 14. O que é o IRM (Integrated Risk Management)?

- a) Uma ferramenta de antivírus corporativo
- b) Evolução do GRC — visão holística e centralizada dos riscos
- c) Um método de desenvolvimento ágil
- d) Um tipo de firewall de aplicação

<details>
<summary>Gabarito</summary>

**Correta: b** — IRM evolui o GRC: identificação → avaliação → resposta → monitoramento, com IA/ML para análises preditivas.

</details>

### 15. Situação: um time quer solicitar pentest para uma API nova. Quais requisitos mínimos a aplicação precisa oferecer?

- a) Apenas estar publicada em produção
- b) Ambiente de homologação estável, massa de dados adequada e collection de API (ex.: Insomnia)
- c) Código-fonte completo e acesso ao servidor
- d) Documentação impressa dos endpoints

<details>
<summary>Gabarito</summary>

**Correta: b** — Homologação estável (testar sem derrubar), massa de dados realista (login e interações) e collection para exercitar endpoints — mais o app mobile funcional quando aplicável.

</details>

## Bloco 05 — Introdução a Produtos de Segurança

### 16. Qual é a função central do DefectDojo na organização?

- a) Executar pentests automatizados
- b) Catalogar aplicações com identificador único — o inventário que sustenta a gestão de risco
- c) Substituir o firewall de rede
- d) Gerenciar senhas de usuários

<details>
<summary>Gabarito</summary>

**Correta: b** — DefectDojo é o catálogo: sem inventário de aplicações, não existe gestão de risco do parque tecnológico.

</details>

### 17. O que é necessário para **ativar** o identificador de uma aplicação no DefectDojo?

- a) Apenas cadastrar o nome da aplicação
- b) Pagar uma taxa de ativação
- c) Questionário de risco + questionário de requisitos + aprovação do arquiteto
- d) Deploy em produção

<details>
<summary>Gabarito</summary>

**Correta: c** — A trinca: risco avaliado ✓ → requisitos informados ✓ → arquiteto aprova ✓ = status "Ativado" + integração com scanners.

</details>

### 18. Situação: um repositório é criado pela pipeline de provisionamento e o identificador é gerado automaticamente. Os questionários de risco e requisitos:

- a) São dispensados, pois o processo foi automatizado
- b) Continuam obrigatórios — automação acelera o cadastro, não dispensa a avaliação
- c) São substituídos pelo scan SAST
- d) Só são exigidos para aplicações críticas

<details>
<summary>Gabarito</summary>

**Correta: b** — **Automação ≠ isenção**: a geração automática do identificador só elimina a entrada manual, não as etapas de risco, requisitos e aprovação.

</details>

### 19. O que o questionário de risco mede?

- a) A qualidade do código-fonte
- b) O número de usuários da aplicação
- c) Impacto × probabilidade de exploração
- d) O tempo de resposta da aplicação

<details>
<summary>Gabarito</summary>

**Correta: c** — As 16 perguntas formalizam o raciocínio impacto × probabilidade da classificação de risco — da motivação do atacante ao dano reputacional.

</details>

### 20. Situação: no questionário de risco, uma aplicação é acessível por **usuários anônimos na internet**, processa **transações financeiras** e **não possui logs nem alertas**. Como esses fatores afetam o score?

- a) Diminuem o risco pela simplicidade do acesso
- b) Elevam o risco — exposição pública + impacto financeiro + ausência de detecção são os extremos de alto risco
- c) São neutros — o que importa é só a linguagem usada
- d) Elevam só o custo de infraestrutura

<details>
<summary>Gabarito</summary>

**Correta: b** — Cada pergunta tem extremos: público anônimo, transação financeira e sem monitoramento são todos o lado "pesado" do score.

</details>

### 21. Qual é a diferença entre "facilidade de descoberta" e "facilidade de exploração" no questionário de risco?

- a) São a mesma métrica com nomes diferentes
- b) Descoberta = achar a vulnerabilidade; exploração = conseguir usá-la de fato
- c) Descoberta é feita por scanners; exploração só por humanos
- d) Descoberta mede impacto; exploração mede probabilidade

<details>
<summary>Gabarito</summary>

**Correta: b** — Achar a falha (ofuscada × Basic Auth decodificável) é diferente de explorá-la (só teórica × automatizada por ferramenta) — perguntas 5 e 6 medem coisas distintas.

</details>

### 22. O que é um quality gate na pipeline de CI/CD?

- a) Um relatório gerado ao final do mês
- b) Um ponto de bloqueio automático — critério falhou, a promoção para
- c) Uma reunião de aprovação de código
- d) Um tipo de teste de performance

<details>
<summary>Gabarito</summary>

**Correta: b** — Gates são bloqueios automáticos: build/testes, SAST, SCA e qualidade — nada entra em produção sem passar por eles.

</details>

### 23. Como funcionam os thresholds de severidade no gate de vulnerabilidades?

- a) Todas as severidades bloqueiam a promoção
- b) Apenas severidade baixa bloqueia
- c) Crítica/alta bloqueia; média alerta; baixa registra
- d) Severidades não influenciam o gate

<details>
<summary>Gabarito</summary>

**Correta: c** — O scanner classifica o achado; a pipeline aplica o threshold correspondente. Sem aprovação, o código não promove para `main`.

</details>

### 24. Situação: o SAST acusou um achado que o desenvolvedor acredita ser falso positivo. Qual é o fluxo correto?

- a) Ignorar o achado e forçar o merge
- b) Marcar como FP sem análise para desbloquear rápido
- c) Análise conjunta (dev + segurança); se for FP, marcação formal com justificativa registrada e revisável
- d) Deletar a regra do scanner

<details>
<summary>Gabarito</summary>

**Correta: c** — FP sem governança é o atalho clássico para burlar o gate. Marcação precisa ser registrada e revisável — em auditoria, FP errado = vulnerabilidade ignorada.

</details>

### 25. Qual é a diferença entre CVE e QID?

- a) São o mesmo identificador em formatos diferentes
- b) CVE identifica uma vulnerabilidade publicada; QID agrupa múltiplos CVEs relacionados para remediação consolidada
- c) QID é mais antigo que CVE
- d) CVE é usado só em Windows; QID só em Linux

<details>
<summary>Gabarito</summary>

**Correta: b** — Um QID de Windows Server pode reunir 35 CVEs numa **única ação de patch** — remediação consolidada por componente + similaridade.

</details>

### 26. Segundo dados da Flashpoint (VulnDB), qual proporção de vulnerabilidades **não** possui CVE?

- a) ~5%
- b) ~15%
- c) ~30%
- d) ~60%

<details>
<summary>Gabarito</summary>

**Correta: c** — ~101 mil de ~339 mil vulns catalogadas não têm CVE. Quem depende só de lista CVE deixa um terço do problema invisível — o Qualys detecta mesmo sem CVE.

</details>

### 27. Situação: um servidor existe na rede mas **não aparece** na plataforma de gestão de vulnerabilidades. Qual a causa mais provável?

- a) O servidor está desligado
- b) Ausência do agente instalado — sem agente, sem scan, sem visibilidade
- c) O servidor já está corrigido
- d) A plataforma ignora servidores Linux

<details>
<summary>Gabarito</summary>

**Correta: b** — A cobertura de agentes é o fundamento do processo: ativo sem agente é ativo invisível para a gestão.

</details>

### 28. Situação: uma instância EC2 foi encerrada logo após a criação e o time quer confirmar se foi remediação automática. Onde verificar?

- a) Console do IAM
- b) Usage report do S3
- c) Logs do CodeBuild
- d) CloudTrail — procurar o evento `TerminateInstances` disparado pela função `custodian-*`

<details>
<summary>Gabarito</summary>

**Correta: d** — No CloudTrail, a remediação do guardrail aparece como `TerminateInstances` executado pela Lambda `custodian-*` — evidência auditável de que foi automação, não ação manual.

</details>

## Bloco 06 — Testes de Penetração

### 29. O que é um pentest?

- a) Um teste de velocidade da aplicação
- b) Uma auditoria de código-fonte
- c) Simulação de ataques reais por especialistas para identificar vulnerabilidades
- d) Um backup de segurança

<details>
<summary>Gabarito</summary>

**Correta: c** — Segurança ofensiva a serviço da defesa: invasão, bypass de controles e exploração de falhas — com autorização e escopo.

</details>

### 30. Qual é a diferença entre os perfis pentester e offensive security?

- a) São sinônimos
- b) Offensive security é o guarda-chuva mais amplo — inclui pentest, phishing, red teaming e outras práticas ofensivas
- c) Pentester só testa mobile; offensive security só testa web
- d) Pentester é sempre terceirizado; offensive security é sempre interno

<details>
<summary>Gabarito</summary>

**Correta: b** — O pentester é multidisciplinar e pode ter foco (Web, Mobile); offensive security é o conjunto maior de práticas ofensivas.

</details>

### 31. O que diferencia os escopos caixa preta e caixa cinza?

- a) Caixa preta é mais barato que caixa cinza
- b) Caixa preta: testador não sabe nada (atacante externo); caixa cinza: recebe alguns acessos ou permissões
- c) Caixa preta usa só ferramentas automáticas
- d) Caixa cinza é feito sem autorização

<details>
<summary>Gabarito</summary>

**Correta: b** — A informação inicial define o escopo: nada (preta) × parcial (cinza) — simulam níveis diferentes de atacante.

</details>

### 32. Por que um pentest pode ser executado **sem aviso prévio** às equipes?

- a) Para economizar tempo
- b) Para testar as defesas e o monitoramento ao mesmo tempo — cenário real de ataque
- c) Porque avisar é proibido por normas
- d) Para evitar que os desenvolvedores interfiram

<details>
<summary>Gabarito</summary>

**Correta: b** — Sem aviso, o teste mede não só se a falha existe, mas se o time de defesa **detecta** a exploração acontecendo.

</details>

### 33. Para que serve o reteste após um pentest?

- a) Para cobrar mais do fornecedor
- b) Para validar que a tratativa aplicada realmente corrigiu a vulnerabilidade
- c) Para gerar um novo relatório
- d) Para treinar novos pentesters

<details>
<summary>Gabarito</summary>

**Correta: b** — O ciclo só fecha com validação: relatório → correção → reteste confirma que o achado morreu.

</details>

### 34. Qual é a maior limitação do modelo tradicional de pentest?

- a) Pentesters são pouco qualificados
- b) Frequência baixa (1–2× ao ano) — brechas ficam abertas por meses
- c) Os relatórios são sempre rasos
- d) Só funciona em aplicações web

<details>
<summary>Gabarito</summary>

**Correta: b** — Custo alto + escopo restrito + teste anual = código evolui todo dia, mas a validação de segurança acontece uma vez por ano.

</details>

### 35. Como funciona a abordagem de pentest contínuo?

- a) Contratar mais fornecedores para testes anuais
- b) Automatizar 100% dos testes e dispensar humanos
- c) Pentester integrado ao time, testando features conforme nascem nas sprints
- d) Testar só em produção

<details>
<summary>Gabarito</summary>

**Correta: c** — `Pentester no time → testa feature conforme nasce → ticket de correção → reteste no ciclo`. A vulnerabilidade morre na sprint, não no relatório anual.

</details>

### 36. Que tipo de falha **só o pentester** consegue identificar, e os scanners não?

- a) Vulnerabilidades com CVE publicado
- b) Falhas de lógica de negócio (misuse/abuse) — uso legítimo dos recursos de forma maliciosa
- c) Senhas fracas
- d) Bibliotecas desatualizadas

<details>
<summary>Gabarito</summary>

**Correta: b** — Scanner entende sintaxe e padrão; não entende que "transferir valor negativo" ou "aprovar o próprio limite" é abuso da regra de negócio.

</details>

### 37. O que um ticket de solicitação de pentest precisa conter?

- a) Apenas o nome da aplicação
- b) Escopo, aplicação, justificativa, aprovadores e fornecedores
- c) O código-fonte da aplicação
- d) O orçamento já pago

<details>
<summary>Gabarito</summary>

**Correta: b** — Escopo + justificativa sustentam a aprovação; aprovadores dão a autoridade; fornecedores pré-aprovados geram orçamentos (menor valor aprovado, ou justificativa para outra escolha).

</details>

### 38. O que o teste "com acesso mínimo" mede que o teste cego não mede?

- a) Se o firewall está ativo
- b) Se é possível escalar privilégios partindo de uma credencial básica
- c) Se a aplicação está no ar
- d) A velocidade da rede

<details>
<summary>Gabarito</summary>

**Correta: b** — Credencial básica simula o usuário comum (ou atacante que roubou uma conta): a pergunta passa a ser "até onde ele chega?" — escalonamento de privilégios.

</details>

### 39. No SOC 2, quem define **como** o requisito de teste de segurança será atendido?

- a) A norma ISO 27001
- b) O auditor
- c) O órgão certificador
- d) A própria empresa — e o auditor avalia se o processo definido é eficaz

<details>
<summary>Gabarito</summary>

**Correta: d** — SOC 2 é flexível: a norma diz *o quê*, a empresa define *o como* (ex.: "corrigir findings em 90 dias"), e o auditor avalia a eficácia — a qualidade entra pela governança.

</details>

### 40. Por que um programa de bug bounty **não substitui** completamente o pentest?

- a) Porque pesquisadores são menos qualificados
- b) Porque o pentest entrega relatório estruturado e auditável — exigido por auditorias — enquanto o bounty é fluxo contínuo de achados
- c) Porque bug bounty é ilegal
- d) Porque o bounty só cobre aplicações web

<details>
<summary>Gabarito</summary>

**Correta: b** — São papéis complementares: bounty = cobertura ampla e contínua; pentest = profundidade delimitada + evidência formal. Empresa madura usa os dois.

</details>

---

## Mapa de revisão rápida

| Bloco | Temas cobertos |
|---|---|
| **04 · Políticas** | Hierarquia política/norma/procedimento, alinhamento de políticas, hardening × patch × risco iminente, desenvolvimento seguro agnóstico de stack, elegibilidade e requisitos de pentest |
| **05 · Produtos** | DefectDojo (catálogo, ativação, automação ≠ isenção), questionário de risco (16 perguntas), SAST no pipeline (gates, thresholds, FP), Qualys VMDR (CVE × QID, agentes), Cloud Custodian (guardrails, IAM, CloudTrail) |
| **06 · Pentest** | Perfis, escopos caixa preta × cinza, reteste, modelo contínuo, misuse/abuse, ticket e aprovação, tipos de teste, SOC 2, bug bounty × pentest |

:::tip Métrica de aprovação
Acertou **32+**? Você está pronto(a). Abaixo disso, revisite as seções onde errou usando o [resumo dos blocos 04–06](/docs/foundation/revisao-e-simulado-04-05-06/resumo) — cada tema aponta direto para a página correspondente.
:::

## Referências oficiais

- [OWASP Testing Guide](https://owasp.org/www-project-web-security-testing-guide/)
- [PTES — Penetration Testing Execution Standard](http://www.pentest-standard.org/)
- [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks)
- [NIST SP 800-40 — Enterprise Patch Management](https://csrc.nist.gov/publications/detail/sp/800-40/rev-4/final)
- [NIST SP 800-115 — Technical Guide to Security Testing](https://csrc.nist.gov/publications/detail/sp/800-115/final)
- [DefectDojo](https://www.defectdojo.org/)
- [Cloud Custodian](https://cloudcustodian.io/)
- [HackerOne](https://www.hackerone.com/)
