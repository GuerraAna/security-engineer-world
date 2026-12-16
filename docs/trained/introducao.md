---
sidebar_position: 0
title: "Introdução ao Trained — Segurança na Prática"
sidebar_label: ⚡  Introdução
description: "Segunda etapa da trilha de Security Engineering: do domínio dos fundamentos à aplicação prática em APIs, mobile, bancos de dados, autenticação moderna, low-code e criptografia"
---

# Trained — Segurança na Prática (LVL 02)

:::info 🚧 Etapa em construção
Esta seção reúne os estudos da etapa **Trained (LVL 02)** da trilha de Security Engineering. Os módulos, exercícios e resumos estão sendo publicados gradualmente conforme o avanço da formação.
:::

Com a conclusão da etapa **[Foundation (LVL 01)](/docs/foundation/introducao)**, você consolidou o vocabulário essencial, o pensamento baseado em risco e a mentalidade de *Shift Left*. No nível **Trained (LVL 02)**, a jornada muda de marcha: o foco deixa de ser apenas *conhecer os conceitos* e passa a ser **operar e desenhar segurança na prática diante de arquiteturas e cenários reais**.

Em engenharia de segurança, a diferença entre saber o que é uma vulnerabilidade e impedir que ela chegue em produção está na capacidade de adaptar controles ao contexto do sistema — equilibrando **proteção, performance, experiência de desenvolvimento e conformidade**.

## Da Foundation ao Trained: o que muda

| Dimensão | Foundation (LVL 01) | Trained (LVL 02) |
|---|---|---|
| **Foco principal** | Fundamentos, vocabulário, tríade CID, políticas e visão geral de controles | Aplicação técnica profunda em cenários reais e riscos críticos |
| **Escopo técnico** | Conceitos transversais de AppSec, ciclo de vida e visão de ferramentas | Superfícies específicas: APIs, mobile, bancos de dados, identidade moderna, low-code e criptografia aplicada |
| **Papel no time** | Entender como a segurança se conecta ao desenvolvimento | Elevar a maturidade técnica da squad, propor contramedidas concretas e influenciar decisões de arquitetura |
| **Prática** | Revisões teóricas, simulados e exercícios iniciais | Laboratórios hands-on, análise de riscos críticos e trade-offs entre segurança, latência e conformidade |

## Domínios técnicos desta etapa

Ao longo do **Trained**, o aprofundamento acontece sobre as superfícies onde ocorrem a maioria dos incidentes modernos em produção:

- **Segurança em APIs**: controle de acesso em nível de objeto e função (BOLA/BFLA), validação de schemas, rate limiting, gestão de inventário e proteção contra abuso de fluxos de negócio (baseado no *OWASP API Security Top 10*).
- **Segurança Mobile**: proteção de dados armazenados no dispositivo, comunicação segura (TLS e certificate pinning), resiliência do binário, gestão de sessão e controles alinhados ao *OWASP MASVS* e *MASTG*.
- **Segurança em Bancos de Dados**: privilégio mínimo, segregação de papéis, proteção contra injeção em consultas dinâmicas, cifragem em trânsito e em descanso, e trilhas de auditoria eficazes.
- **Autenticação e Autorização Modernas**: fluxos OAuth 2.0 e OpenID Connect (OIDC), uso seguro de tokens e JWTs, autenticação resistente a phishing (FIDO2/WebAuthn), gestão de sessões e princípios de *Zero Trust*.
- **Plataformas Low-Code e No-Code**: governança de conectores, controle de permissões, prevenção de vazamento de dados e mitigação de riscos específicos mapeados pelo *OWASP Low-Code/No-Code Top 10*.
- **Criptografia Aplicada**: escolha correta de primitivas homologadas, gerenciamento e rotação de chaves (KMS), *envelope encryption* e prevenção de erros clássicos de implementação (modos inseguros, IVs reutilizados, comparação não constante).
- **Segurança com Performance e Conformidade**: como projetar controles que protegem dados críticos e atendem marcos regulatórios (como LGPD e PCI-DSS) sem degradar a experiência do usuário nem travar a entrega contínua.

:::tip Material de apoio e uso com LLMs
Além das páginas de cada módulo, este repositório mantém o arquivo [`llms.txt`](/llms.txt) com o índice estruturado de toda a documentação — útil como material de consulta rápida ou como contexto estruturado para apoiar revisões e estudos com assistentes de IA.
:::

## Livros e documentações de referência para esta etapa

Para aprofundar os temas do Trained além das anotações de estudo, vale combinar **documentações canônicas** com **livros clássicos de Security Engineering**:

| Referência | Autor / Organização | Por que ler no Trained |
|---|---|---|
| **Security Engineering (3ª ed.)** | Ross Anderson | Visão sistêmica de como projetar sistemas resilientes a falhas técnicas, humanas e de negócio |
| **Designing Secure Software** | Loren Kohnfelder | Ponte direta entre fundamentos e decisões práticas de design seguro no dia a dia de engenharia |
| **API Security in Action** | Neil Madden | Referência prática em autenticação moderna (OAuth 2.0, OIDC, JWT), autorização e hardening de APIs |
| **Real-World Cryptography** | David Wong | Explica criptografia aplicada sob a ótica de quem implementa e audita sistemas reais, sem teoria abstrata solta |
| **Threat Modeling: Designing for Security** | Adam Shostack | Aprofundamento prático para conduzir modelagem de ameaças com times de produto e arquitetura |
| **[OWASP API Security Top 10](https://owasp.org/API-Security/)** | OWASP | Catálogo dos riscos mais críticos em APIs modernas (BOLA, autenticação quebrada, SSRF, consumo inseguro) |
| **[OWASP MASVS & MASTG](https://mas.owasp.org/)** | OWASP | Padrão de verificação e guia de testes para segurança em aplicativos mobile (Android e iOS) |
| **[OWASP Low-Code/No-Code Top 10](https://owasp.org/www-project-top-10-low-code-no-code-security-risks/)** | OWASP | Mapeamento dos principais riscos de segurança em plataformas low-code e automações corporativas |
| **[OWASP ASVS](https://owasp.org/www-project-application-security-verification-standard/)** | OWASP | Checklist técnico verificável para requisitos de segurança de aplicações em diferentes níveis de maturidade |

## O que anotar depois

- [ ] Identificar quais dos domínios do Trained (APIs, mobile, banco de dados, identidade, low-code, criptografia) têm maior impacto imediato na sua stack atual
- [ ] Mapear um caso real de cada domínio para aplicar em laboratório (ex.: testar controles de BOLA em uma API de treino ou revisar um fluxo OAuth 2.0)
- [ ] Escolher ao menos uma referência da tabela acima (ex.: *OWASP API Security Top 10* ou *API Security in Action*) para acompanhar em paralelo aos módulos

## Referências oficiais

- [OWASP API Security Project](https://owasp.org/API-Security/) · [OWASP Mobile Application Security (MASVS/MASTG)](https://mas.owasp.org/)
- [OWASP Low-Code/No-Code Top 10](https://owasp.org/www-project-top-10-low-code-no-code-security-risks/) · [OWASP ASVS](https://owasp.org/www-project-application-security-verification-standard/)
- [OAuth 2.0 — RFC 6749](https://datatracker.ietf.org/doc/html/rfc6749) · [OpenID Connect Core](https://openid.net/specs/openid-connect-core-1_0.html)
- [NIST SP 800-63B (Digital Identity Guidelines)](https://pages.nist.gov/800-63-3/sp800-63b.html) · [NIST SSDF (SP 800-218)](https://csrc.nist.gov/Projects/ssdf)
