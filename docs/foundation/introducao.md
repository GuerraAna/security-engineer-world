---
sidebar_position: 0
title: Introdução ao Foundation
sidebar_label: 🗺️  Introdução
description: Visão geral da etapa Foundation — resumo de tudo o que foi documentado, o que você vai aprender, ferramentas citadas e referências oficiais usadas na trilha
---

# Introdução ao Foundation (LVL 01)

:::note Sobre esta etapa
A etapa **Foundation (LVL 01)** é a base completa da trilha de **Security Engineering** — cobrindo desde os fundamentos de segurança da informação e Shift Left até governança, testes automatizados, criptografia, threat modeling e prevenção a fraudes.
:::

## O que foi documentado no Foundation

A documentação do Foundation está organizada em **1 página introdutória de papel**, **14 blocos temáticos**, **5 blocos de revisão com simulados** (200 questões intermediárias comentadas) e a **Conclusão da etapa** (resumo geral, simulado final de 100 questões e trilha prática):

| Seção | Tema | Resumo do conteúdo |
|---|---|---|
| [O papel do Security Engineer](/docs/foundation/o-papel-do-security-engineer) | Visão do papel | Objetivo, responsabilidades, responsabilidade compartilhada e a jornada de desenvolvimento seguro em 7 momentos |
| [01 · Fundamentos de Segurança](/docs/foundation/fundamentos-de-seguranca) | Base conceitual | Ativos, tríade CID, fraqueza × vulnerabilidade, CWE, CVE, CVSS e tratamento de risco |
| [02 · Shift Left](/docs/foundation/shift-left) | Segurança no SDLC | Segurança desde a ideação, DFD/STRIDE/PASTA, DevEx, Vaults, SAST, SCA, IaC, post-build, DAST/IAST, pentest contínuo, produção e KPIs |
| [03 · Classificação de Risco](/docs/foundation/classificacao-de-risco) | Priorização | Probabilidade × impacto × criticidade do ativo, SLAs, risco aceitável, DefectDojo e SD Elements |
| [Revisão e Simulado (01–03)](/docs/foundation/revisao-e-simulado) | Consolidação | Resumo dos blocos 01–03 + quiz de 40 questões comentadas |
| [04 · Políticas e Práticas](/docs/foundation/politicas-e-praticas-de-seguranca) | Governança | Hierarquia de políticas, patch management, hardening (CIS), desenvolvimento seguro, pentest em apps, GRC/IRM e conformidade regulatória |
| [05 · Produtos de Segurança](/docs/foundation/produtos-de-seguranca) | Plataformas | DefectDojo, questionário de risco (16 perguntas), SAST no pipeline, Qualys VMDR e Cloud Custodian |
| [06 · Testes de Penetração](/docs/foundation/testes-de-penetracao) | Segurança ofensiva | Perfis, contratação, escopos (caixa preta × cinza), solicitação, motivos (segurança × compliance) e pentest × bug bounty |
| [Revisão e Simulado (04–06)](/docs/foundation/revisao-e-simulado-04-05-06) | Consolidação | Resumo dos blocos 04–06 + quiz de 40 questões comentadas |
| [07 · Autenticação e Controle de Acesso](/docs/foundation/autenticacao-e-controle-de-acesso) | Identidade | Secret management, cofres, rotação automática, AuthN × AuthZ, 2FA/MFA, tokens/JWT e autenticação mútua |
| [08 · Documentação Eficaz](/docs/foundation/documentacao-eficaz-de-projetos) | Documentação | Documentação como controle de segurança, mínimo viável (stack, logs, DFD, responsável) e custo de não documentar |
| [09 · Logs e Observabilidade](/docs/foundation/logs-e-observabilidade) | Detecção | Os 5W do log, thresholds, alertas, retenção, SIEM, stack ELK, mascaramento de dados sensíveis e proteção contra log flooding |
| [Revisão e Simulado (07–09)](/docs/foundation/revisao-e-simulado-07-08-09) | Consolidação | Resumo dos blocos 07–09 + quiz de 40 questões comentadas |
| [10 · Validação de Entrada](/docs/foundation/validacao-de-entrada) | Defesa primária | Validação semântica/formato/negócio, validação × sanitização, front × back e inputs não-óbvios (arquivos, logs, APIs, second order) |
| [11 · Criptografia](/docs/foundation/criptografia) | Proteção de dados | Soluções homologadas, LGPD, trânsito × descanso, cifragem reversível × hash e seleção de campos sensíveis |
| [12 · Testes Automatizados](/docs/foundation/testes-automatizados-de-seguranca) | AppSec no CI/CD | SAST full × incremental, presets/queries/override, DAST autenticado e IAST em runtime |
| [Revisão e Simulado (10–12)](/docs/foundation/revisao-e-simulado-10-11-12) | Consolidação | Resumo dos blocos 10–12 + quiz de 40 questões comentadas |
| [13 · Threat Modeling](/docs/foundation/threat-modeling) | Modelagem ágil | Four Question Framework de Adam Shostack aplicado a cada sprint |
| [14 · Prevenção à Fraudes](/docs/foundation/prevencao-a-fraudes) | Camada humana | Engenharia social, phishing, funil do golpe, roubo de celular/WhatsApp, golpes híbridos, caso Bybit e os 3 pilares antifraude |
| [Revisão e Simulado (13–14)](/docs/foundation/revisao-e-simulado-13-14) | Consolidação | Resumo dos blocos 13–14 + quiz de 40 questões comentadas |
| [Conclusão — Foundation](/docs/foundation/conclusao) | Fechamento | [Resumo Geral](/docs/foundation/conclusao/resumo-geral), [Simulado Final (100 questões)](/docs/foundation/conclusao/quiz-100-questoes) e [Referências e Projetos](/docs/foundation/conclusao/referencias-e-projetos) |

## O que você vai aprender nesta etapa

Ao percorrer o Foundation, você constrói a base prática e conceitual de um Security Engineer:

- **Pensar em risco, não só em score técnico**: diferenciar fraqueza, vulnerabilidade, ameaça e risco, combinando CVSS com criticidade do ativo, contexto de negócio e SLAs.
- **Aplicar Shift Left no ciclo de vida completo**: levar segurança para ideação, requisitos, arquitetura, código, build, entrega e operação, reduzindo custo e retrabalho.
- **Estruturar governança e políticas acionáveis**: entender como políticas hierárquicas, baselines de hardening, patch management e conformidade regulatória sustentam times de engenharia.
- **Operar e escolher controles de AppSec e Infra**: saber quando usar SAST, SCA, IaC scan, DAST, IAST, pentest e bug bounty — e como lidar com falsos positivos, quality gates e gestão de vulnerabilidades.
- **Projetar defesas técnicas essenciais**: gestão de segredos em cofres, autenticação/autorização sólidas, validação rigorosa de entradas, criptografia homologada, logs úteis (5W) e documentação mínima viável para resposta a incidentes.
- **Antecipar ameaças e fraudes**: rodar threat modeling ágil (Shostack's 4 Questions / STRIDE) e compreender como engenharia social e abuso de jornada exploram lacunas além do código.

:::tip Como estudar o Foundation
Siga os blocos na ordem numérica, faça cada **Revisão e Simulado** ao concluir o grupo correspondente e finalize com o [Resumo Geral](/docs/foundation/conclusao/resumo-geral) e o [Simulado Final de 100 questões](/docs/foundation/conclusao/quiz-100-questoes).
:::

## Ferramentas usadas e citadas no Foundation

Ao longo dos 14 blocos e da conclusão, são abordadas ferramentas que compõem o ecossistema do Security Engineer:

| Categoria | Ferramentas citadas |
|---|---|
| **Gestão de vulnerabilidades, risco e GRC** | DefectDojo, SD Elements, Qualys VMDR, Jira |
| **SAST, SCA, IaC e Containers** | Checkmarx, Veracode, SonarQube, Snyk, Trivy, KICS, Checkov |
| **DAST, IAST e Pentest** | OWASP ZAP, Burp Suite, Insomnia, Metasploit, Wireshark, Kali Linux |
| **Segredos, Cloud e Guardrails** | HashiCorp Vault, Cloud Custodian, Terraform, Ansible, Docker, Kubernetes |
| **CI/CD e Proteção em Runtime** | GitHub Actions, GitLab, Jenkins, Cloudflare, F5 (WAF / RASP) |
| **Logs, Observabilidade e SIEM** | Elastic (stack ELK), Splunk, Datadog, Grafana, Prometheus |
| **Labs e plataformas práticas (Conclusão)** | OWASP Juice Shop, OWASP WebGoat, DVWA, OWASP WrongSecrets, PortSwigger Web Security Academy, TryHackMe, PicoCTF, HackTheBox, Blue Team Labs Online |

## Outras documentações, frameworks e normas usadas

O conteúdo do Foundation se apoia em padrões abertos, guias canônicos e marcos regulatórios de referência na indústria:

| Área | Documentações e referências |
|---|---|
| **AppSec e Vulnerabilidades** | [OWASP Top 10](https://owasp.org/www-project-top-ten/), [OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org/), [OWASP ASVS](https://owasp.org/www-project-application-security-verification-standard/), [OWASP MASVS](https://mas.owasp.org/), [OWASP SAMM](https://owaspsamm.org/) |
| **Catálogos e Severidade** | [CWE](https://cwe.mitre.org/), [CVE](https://www.cve.org/), [NVD](https://nvd.nist.gov/), [CVSS v4.0 (FIRST)](https://www.first.org/cvss/), [MITRE ATT&CK](https://attack.mitre.org/) |
| **Frameworks, Autenticação e Pipeline** | [NIST CSF 2.0](https://www.nist.gov/cyberframework), [NIST SP 800-63B](https://pages.nist.gov/800-63-3/sp800-63b.html), [NIST SSDF](https://csrc.nist.gov/Projects/ssdf), [SLSA](https://slsa.dev/), [OpenSSF](https://openssf.org/) |
| **Hardening e Threat Modeling** | [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks), [Threat Modeling Manifesto](https://www.threatmodelingmanifesto.org/), [OWASP Threat Modeling](https://owasp.org/www-community/Threat_Modeling) |
| **Conformidade e Regulação** | [LGPD (ANPD)](https://www.gov.br/anpd/pt-br), [PCI-DSS](https://www.pcisecuritystandards.org/), ISO/IEC 27002, SOC 2, Bacen, CVM, BSM |
| **Fraude e Inteligência de Ameaças** | [Verizon DBIR](https://www.verizon.com/business/resources/reports/dbir/), [APWG](https://apwg.org/), [FBI IC3](https://www.ic3.gov/) |

## O que anotar depois

- [ ] Identificar quais dos 14 blocos merecem revisão mais profunda antes de avançar para o [Trained (LVL 02)](/docs/trained)
- [ ] Mapear quais ferramentas da tabela já fazem parte do seu dia a dia e quais testar em laboratório
- [ ] Conferir os resultados nos 5 simulados intermediários e no [simulado final de 100 questões](/docs/foundation/conclusao/quiz-100-questoes)

## Referências oficiais

- [OWASP Projects](https://owasp.org/projects/) · [OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org/)
- [NIST Cybersecurity Framework (CSF 2.0)](https://www.nist.gov/cyberframework) · [NIST SSDF](https://csrc.nist.gov/Projects/ssdf)
- [MITRE ATT&CK](https://attack.mitre.org/) · [CWE](https://cwe.mitre.org/) · [CVSS v4.0](https://www.first.org/cvss/)
- [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks) · [Threat Modeling Manifesto](https://www.threatmodelingmanifesto.org/)
