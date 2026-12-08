---
sidebar_position: 3
title: "Referências e Projetos Práticos"
sidebar_label: "🛠️  Referências e Projetos"
description: "Trilha de projetos práticos e referências para continuar após a Foundation — OWASP Juice Shop, WebGoat, PortSwigger Academy, TryHackMe, PicoCTF, labs de cloud e blue team, frameworks e certificações de entrada"
---

# Referências e Projetos Práticos

:::note O que fazer depois da Foundation
Teoria sem prática não forma segurança. Esta página organiza **projetos hands-on** e **referências canônicas** para exercitar cada bloco — do laboratório local aos desafios reconhecidos pela indústria.
:::

## Projetos práticos por tema

### Aplicações vulneráveis — o campo de treino

| Projeto | O que treina | Nível |
|---|---|---|
| **[OWASP Juice Shop](https://owasp.org/www-project-juice-shop/)** | App moderna (Angular+Node) intencionalmente vulnerável — cobre o OWASP Top 10 com score board e desafios progressivos | ⭐ Iniciante |
| **[OWASP WebGoat](https://owasp.org/www-project-webgoat/)** | Lições guiadas: SQLi, XSS, autenticação quebrada — ensina o ataque **e** a correção lado a lado | ⭐ Iniciante |
| **[DVWA](https://github.com/digininja/DVWA)** | Clássico PHP/MySQL vulnerável — ideal para entender exploits na base | ⭐ Iniciante |
| **[OWASP Benchmark](https://owasp.org/www-project-benchmark/)** | Suíte para avaliar ferramentas SAST/DAST — medir cobertura e falsos positivos dos scanners | ⭐⭐ Intermediário |
| **[Damn Vulnerable Bank](https://github.com/rewanth1997/Damn-Vulnerable-Bank)** | App bancário vulnerável — conecta direto com os temas de fraude e jornada financeira do bloco 14 | ⭐⭐ Intermediário |

### Plataformas de treino guiado

| Plataforma | O que treina |
|---|---|
| **[PortSwigger Web Security Academy](https://portswigger.net/web-security)** | Labs gratuitos de altíssima qualidade com a ferramenta Burp — cobre todo o Top 10 e técnicas avançadas |
| **[TryHackMe](https://tryhackme.com/)** | Salas guiadas de red team **e** blue team — trilha "SOC Level 1" e "Security Engineer" casam com a Foundation |
| **[PicoCTF](https://picoctf.org/)** | CTF da CMU para iniciantes — criptografia, web, forense, reversing |
| **[HackTheBox](https://www.hackthebox.com/)** | Máquinas e labs realistas — progressão natural após os guiados |
| **[OverTheWire](https://overthewire.org/wargames/)** | Wargames em SSH — Bandit ensina Linux na prática, base para qualquer lab |

### Blue team e defesa

| Projeto | O que treina |
|---|---|
| **[Blue Team Labs Online](https://blueteamlabs.online/)** | Análise de logs, forense, resposta a incidente — o lado do bloco 09 |
| **[CyberDefenders](https://cyberdefenders.org/)** | Casos de forense e threat hunting com tráfego e artefatos reais |
| **[Splunk Boss of the SOC](https://github.com/splunk/botsv3)** | Dataset de ataque real para caçar num SIEM — correlação na prática |
| **[DetectionLab](https://github.com/clong/DetectionLab)** | Monta um lab de detecção local (SIEM + endpoints) — observabilidade na prática |
| **[MITRE ATT&CK + Sigma](https://github.com/SigmaHQ/sigma)** | Escrever regras de detecção mapeadas ao ATT&CK — pensar como defensor |

### Cloud e IaC

| Projeto | O que treina |
|---|---|
| **[OWASP WrongSecrets](https://owasp.org/www-project-wrongsecrets/)** | Gestão de segredos **errada** em cloud/K8s/Vault — aprende fazendo errado |
| **[CloudGoat](https://github.com/RhinoSecurityLabs/cloudgoat)** | Cenários vulneráveis de AWS — exploração de misconfiguração em nuvem |
| **[Checkov / tfsec / Trivy](https://www.checkov.io/)** | Escreva um Terraform "errado" e veja o scanner apontar — IaC + shift left na mão |
| **[AWS Security Workshops](https://workshops.aws/)** | Labs oficiais gratuitos de segurança em AWS — guard rails, detecção, resposta |

### Segurança aplicada ao dia a dia

| Prática | Como começar |
|---|---|
| **CTFs recorrentes** | [CTFtime](https://ctftime.org/) lista eventos — jogue em equipe, aprende-se o triplo |
| **Threat modeling próprio** | Pegue um sistema seu (app, side project) e aplique as 4 perguntas — sem ferramenta, só papel |
| **Write-ups** | Documentar o que aprendeu nos labs consolida e vira portfólio público |
| **[Cryptopals](https://cryptopals.com/)** | Desafios de cripto que constroem intuição real sobre por que "não role sua própria criptografia" |

## Documentação e frameworks de referência

| Tema | Referência |
|---|---|
| Vulnerabilidades web | [OWASP Top 10](https://owasp.org/www-project-top-ten/) · [OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org/) |
| Padrão de verificação | [OWASP ASVS](https://owasp.org/www-project-application-security-verification-standard/) · [OWASP MASVS](https://mas.owasp.org/) (mobile) |
| Threat modeling | [Threat Modeling Manifesto](https://www.threatmodelingmanifesto.org/) · [OWASP Threat Modeling](https://owasp.org/www-community/Threat_Modeling) |
| Comportamento de atacante | [MITRE ATT&CK](https://attack.mitre.org/) · [Atomic Red Team](https://github.com/redcanaryco/atomic-red-team) |
| Maturidade de programa | [OWASP SAMM](https://owaspsamm.org/) · [NIST CSF 2.0](https://www.nist.gov/cyberframework) |
| Classificação de risco | [CVSS v4.0](https://www.first.org/cvss/) · [CVE](https://www.cve.org/) · [NVD](https://nvd.nist.gov/) |
| Autenticação | [NIST SP 800-63B](https://pages.nist.gov/800-63-3/sp800-63b.html) · [FIDO/WebAuthn](https://fidoalliance.org/) |
| Hardening | [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks) |
| Fraude e engenharia social | [Verizon DBIR](https://www.verizon.com/business/resources/reports/dbir/) · [APWG](https://apwg.org/) · [FBI IC3](https://www.ic3.gov/) |
| Pipeline seguro | [NIST SSDF](https://csrc.nist.gov/Projects/ssdf) · [SLSA](https://slsa.dev/) · [OpenSSF](https://openssf.org/) |
| Legislação | [LGPD — ANPD](https://www.gov.br/anpd/pt-br) · [PCI DSS](https://www.pcisecuritystandards.org/) |

## Certificações de entrada (quando estiver pronto)

| Cert | Foco | Combina com |
|---|---|---|
| **[CompTIA Security+](https://www.comptia.org/certifications/security)** | Fundamentos amplos | A Foundation inteira — é o "nivelamento" da indústria |
| **[eJPT](https://elearnsecurity.com/product/ejpt-certification/)** | Pentest hands-on | Blocos 05–06 — prático, sem pegadinha |
| **[Blue Team Level 1](https://www.securityblue.team/certifications/blueteam-level-1)** | Defesa/SOC | Blocos 09 e 14 — análise e resposta |
| **[Certified AppSec](https://www.mosse-institute.com/certifications/mcpt-certified-penetration-tester.html)** / trilhas AppSec | Segurança de aplicação | Blocos 10–12 |
| **Cloud Security (AWS/Azure)** | Segurança em nuvem | IaC, identidade, detecção |

:::tip Roteiro sugerido
1. **Semana 1–2**: Juice Shop — resolver 10 desafios com Burp Community Edition
2. **Semana 3–4**: PortSwigger Academy — trilha de SQLi, XSS e autenticação
3. **Semana 5–6**: TryHackMe — salas "Web Fundamentals" + "SOC Level 1" iniciais
4. **Semana 7–8**: Um projeto de IaC com Checkov/Trivy rodando no pipeline do próprio repo
5. **Contínuo**: um CTF por mês + write-ups da sua jornada
:::

## Referências oficiais

- [OWASP Projects](https://owasp.org/projects/) · [PortSwigger Academy](https://portswigger.net/web-security) · [CTFtime](https://ctftime.org/)
- [MITRE ATT&CK](https://attack.mitre.org/) · [NIST CSF](https://www.nist.gov/cyberframework) · [SLSA](https://slsa.dev/)
