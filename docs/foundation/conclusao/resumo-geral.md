---
sidebar_position: 1
title: "Resumo Geral — Trilha Foundation"
sidebar_label: "📚  Resumo Geral"
description: "Resumo consolidado dos 14 blocos da trilha Foundation — fundamentos, shift left, risco, políticas, produtos, pentest, autenticação, documentação, logs, validação, criptografia, testes automatizados, threat modeling e prevenção a fraudes"
---

# Resumo Geral — Trilha Foundation

:::note O que é isso
Consolidação de toda a trilha **Foundation** de Security Engineering — os 14 blocos condensados num mapa único. Use como revisão final antes do simulado de 100 questões e como referência rápida do que um security engineer de base precisa dominar.
:::

## O mapa da trilha

```text
FUNDAMENTOS          CULTURA & PROCESSO        TÉCNICA APLICADA           FRONTEIRAS
01 · Conceitos   →   04 · Políticas        →   10 · Validação        →   13 · Threat Modeling
02 · Shift Left      05 · Produtos             11 · Criptografia         14 · Fraudes
03 · Risco           06 · Pentest              12 · Testes auto.
                     07 · Autenticação
                     08 · Documentação
                     09 · Logs & Obs.
```

## Bloco 01 — Fundamentos de Segurança

- **CIA Triad**: Confidencialidade, Integridade, Disponibilidade — todo controle protege pelo menos um pilar
- **Ameaça × risco × vulnerabilidade**: ameaça é o que pode dar errado; risco é probabilidade × impacto; vulnerabilidade é a fraqueza explorável
- **Ativo**: tudo que tem valor para a organização (dado, sistema, reputação)
- **Defesa em profundidade**: camadas sobrepostas — se uma falha, outra segura

## Bloco 02 — Shift Left

- Segurança **desde o início do SDLC** — requisitos e desenho, não só no fim
- Economia do defeito: quanto mais cedo, mais barato corrigir (requisito → conversa; produção → hotfix + incidente)
- Aplicável a QA, infra (IaC), code review e threat modeling

## Bloco 03 — Classificação de Risco

- **CVSS mede severidade técnica** (0–10), não risco — prioridade real = severidade × criticidade do ativo × exposição × impacto de negócio
- Tratamento de risco: **aceitar, mitigar, transferir, evitar**
- SLA por criticidade: crítica/alta com prazo curto, média/baixa em fila ordenada
- Gestão madura = fonte única de verdade (Jira/painéis), abertura automática de issues, KPIs e MTTR

## Bloco 04 — Políticas e Práticas de Segurança

- Políticas dão o **porquê** e o **o quê**; procedimentos, o **como**
- Guard rails = mecanismos automatizados que impedem desvio do padrão (policy-as-code, checks de pipeline)
- Compliance check = conformidade com **baseline de hardening** (CIS benchmarks)
- Maturidade = processo repetível com SLA e dono, não coleção de ferramentas
- Requisito não funcional = qualidade/restrição (performance, segurança) sobre o funcional

## Bloco 05 — Produtos de Segurança

- Ecossistema de ferramentas: **SAST, DAST, IAST, SCA, IaC scanning, secret scanning, WAF**
- **SCA** detecta vulnerabilidades **conhecidas** (CVE) em dependências e licenças problemáticas
- **Secret Manager/Vault**: cofre de credenciais com entrega controlada, rotação e **audit trail**
- **Siglap**/gates de segurança: questionário de risco é pré-requisito de ativação — define perfil e gates
- IRM = gestão de riscos **integrada** (segurança + operacional + negócio num só framework)
- QA com cenários de segurança **agrega valor** ao teste funcional — não substitui pentester nem ferramentas

## Bloco 06 — Testes de Penetração

- Pentest = ataque **autorizado e simulado** para encontrar o que ferramentas perdem
- Caixa preta (sem conhecimento) / cinza (parcial) / branca (acesso total)
- Diferente de scan: explorador humano com criatividade de atacante, não só detecção automática
- Escopo, autorização formal e regras de engajamento antes de começar

## Bloco 07 — Autenticação e Controle de Acesso

- **3 fatores**: algo que você **sabe** (senha), **tem** (token/dispositivo), **é** (biometria)
- Identificação (quem diz ser) → autenticação (prova) → autorização (o que pode)
- Menor privilégio: acesso mínimo necessário, sempre
- B2B: Client ID + Secret + allowlist de IP; usuário final: login + MFA

## Bloco 08 — Documentação Eficaz

- Documentação boa = **acionável**: onde estão os logs, quem chamar, como responder
- Segredos nunca em doc/repo — pre-commit hooks (gitleaks) barram antes de entrar no histórico
- Code review instantâneo (menos de 10s) = cerimônia vazia, não gate real

## Bloco 09 — Logs e Observabilidade

- Log útil responde os **5W**: quem, como, onde, quando, por quê
- Monitoramento = painel do carro — sinais contínuos que avisam antes da pane
- Observabilidade = registrar **e analisar** comportamento (logs + métricas + traces)
- Brute force no log: **IP único + volume alto + senhas diferentes + intervalo curto**

## Bloco 10 — Validação de Entrada

- **Validação aceita ou rejeita; sanitização modifica** — `if (!isValid(x)) return;` é validação
- Toda **fronteira de confiança** exige validação: usuário, API de parceiro, fila, arquivo, output de outro sistema interno
- Front-end valida UX; **back-end valida segurança** — sempre

## Bloco 11 — Criptografia

- Trânsito (TLS) × descanso (AES-256 + KMS/HSM): problemas diferentes, soluções diferentes
- **Hash ≠ criptografia**: hash é irreversível (senhas, integridade); cifra é reversível (dados que precisam ser lidos)
- **Nunca role sua própria criptografia** — use algoritmos homologados (AES-256, SHA-256+; MD5 quebrado para segurança)
- O que criptografar = classificação do dado (pessoal/sensível/regulado), não o formato

## Bloco 12 — Testes Automatizados de Segurança

| Ferramenta | Caixa | Momento | Depende de |
|---|---|---|---|
| **SAST** | Branca | Código/commit | — |
| **DAST** | Preta | App rodando (QA/staging) | Spec da API (Swagger) |
| **IAST** | Cinza | Durante testes funcionais | **QA rodando** |
| **SCA** | — | Dependências | Manifesto |

- Incremental × Full: Checkmarx força full a cada ~10 incrementais; closure files podem arrastar arquivos "excluídos"
- Preset com mais queries = mais cobertura × mais tempo de scan
- **Nunca DAST em produção** — compromete integridade e disponibilidade do serviço real
- Pipeline quebra o build por criticidade (quality gate)
- IaC = análise **estática** (Checkov/tfsec) antes do apply

## Bloco 13 — Threat Modeling

- **Four Question Framework** (Shostack): no que trabalhamos? → o que pode dar errado? → o que faremos? → fizemos bom trabalho?
- Aplicável **a cada item do backlog** — sem diagrama obrigatório, cabe na sprint
- Arquitetura **incrementa** a lista de ameaças dos requisitos — soma, não substitui
- Prevenir (vigiar o leite) ≠ reagir (limpar o fogão); modelar depois de produção = resposta a incidente

## Bloco 14 — Prevenção à Fraudes

- Fraude ≠ falha técnica: **>70% dos golpes é engenharia social** — o elo humano é o vetor
- Brasil: crimes físicos ↓, estelionato digital ↑, ~R$186 bi/ano — e benchmark mundial antifraude
- Framework do golpe: **engenharia social + urgência + desinformação da vítima + ferramentas legítimas**
- Funil: preparação → contato (dados reais da vítima) → exploração → ação final (**da vítima**)
- Phishing escala: 1% de queda paga a operação; dado estático (PAN/CVV) é credencial copiável; **foto é credencial**; **código SMS é a autenticação**
- Habitualidade ajuda, mas falha quando o acesso **parece legítimo** (celular roubado operado pelo ladrão)
- Bybit: supply chain de software como vetor; irreversibilidade em cripto
- **3 pilares**: prevenção (security by design) → detecção (ML + biometria comportamental + alertas na jornada) → remediação (cara, baixa taxa) — dilema da fricção

## As linhas que conectam tudo

```text
Ativo + ameaça + vulnerabilidade → risco priorizado (01 → 03)
Shift left aplica tudo mais cedo: QA, IaC, review, modeling (02)
Políticas viram guard rails; ferramentas viram pipeline (04 → 05 → 12)
Identidade bem feita sustenta jornada sem fricção (07 → 14)
Doc + logs respondem o incidente; métricas fecham o ciclo (08 → 09 → 03)
Modelagem antecipa; fraude é o que sobra quando tudo falha (13 → 14)
```

## O que anotar depois

- [ ] Refazer os 4 simulados de bloco (40 questões cada) mirando 90%+
- [ ] Fazer o [simulado final de 100 questões](/docs/foundation/conclusao/quiz-100-questoes)
- [ ] Escolher 1 projeto prático da [trilha de referências](/docs/foundation/conclusao/referencias-e-projetos) e executar
- [ ] Definir o próximo passo: trilha Trainee / certificação / projeto pessoal

## Referências oficiais

- [OWASP Top 10](https://owasp.org/www-project-top-ten/) · [NIST Cybersecurity Framework](https://www.nist.gov/cyberframework)
- [Threat Modeling Manifesto](https://www.threatmodelingmanifesto.org/) · [OWASP SAMM](https://owaspsamm.org/)
- [NIST SP 800-63B](https://pages.nist.gov/800-63-3/sp800-63b.html) · [MITRE ATT&CK](https://attack.mitre.org/)
- [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks) · [CVSS v4.0](https://www.first.org/cvss/)
