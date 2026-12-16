---
sidebar_position: 4
title: "Política de Desenvolvimento Seguro"
sidebar_label: "💻  Desenvolvimento Seguro"
description: Política de desenvolvimento seguro — diretrizes agnósticas de stack, segurança de senhas, etapas obrigatórias no SDLC e subdocumentos técnicos por tecnologia
---

# Política de Desenvolvimento Seguro

:::note Origem do conteúdo
Notas de estudo — como uma política de desenvolvimento seguro se estrutura: diretrizes independentes de tecnologia, etapas obrigatórias no ciclo de desenvolvimento e documentos de apoio por stack.
:::

## Natureza: estratégica e orientadora

A política **não define tecnologia específica** — define boas práticas, requisitos e etapas obrigatórias de segurança. É abrangente e independente de linguagem de programação.

:::tip Diretriz genérica > regra de stack
Em vez de "use a função X da linguagem Y", a política define o *princípio* — válido para qualquer stack. As especificidades técnicas ficam nos subdocumentos.
:::

## Temas cobertos

| Tema | Boas práticas |
|---|---|
| **Autenticação e autorização** | Controles de identidade e acesso |
| **Tratamento de dados** | Sanitização e escape de dados, SQL parametrizado |
| **Criptografia** | Algoritmos fortes, padrões auditados |

## Segurança de senhas

Um dos pontos mais críticos:

- **Proibição de senhas fixas no código** (hard-coded credentials)
- Armazenamento seguro das credenciais
- Senhas **fora do código-fonte**

A política define **o que** se espera — não obriga ferramentas específicas como Vault ou AWS Secrets Manager. Essa é uma característica de boas políticas: prescrevem o resultado, não a ferramenta.

## Etapas obrigatórias no ciclo de desenvolvimento

| Etapa | Função |
|---|---|
| Classificação da aplicação (ex.: via DefectDojo) | Contextualizar o risco do sistema |
| SAST e validações automatizadas | Detectar falhas antes da produção |

:::important
Não são opcionais: fazem parte do processo de qualidade e segurança esperado — o Shift Left institucionalizado em política.
:::

## Subdocumentos

A política se ramifica em documentos complementares:

### Diretrizes específicas por tecnologia

Boas práticas por stack — COBOL, .NET, Java etc.:

- Configurações recomendadas (ex.: flags e propriedades de segurança)
- Apoio técnico para desenvolvedores seguirem o padrão

### Mascaramento de dados

- Quais técnicas de mascaramento aplicar
- **Quais dados são sensíveis** e exigem tratamento específico

## Aplicabilidade

Mesmo quando algumas diretrizes miram equipes específicas, a política vale para **todo o desenvolvimento interno** — referência comum de quem quer segurança desde a origem.

## O que anotar depois

- [ ] Por que a política evita prescrever tecnologia específica?
- [ ] A regra de senhas: proibido hardcode, armazenamento seguro, fora do código
- [ ] As etapas obrigatórias: classificação + SAST/validações
- [ ] O papel dos subdocumentos (diretrizes por stack, mascaramento)

## Referências oficiais

- [OWASP Secure Coding Practices](https://owasp.org/www-project-secure-coding-practices-quick-reference-guide/)
- [OWASP Top 10 — A07 Identification and Authentication](https://owasp.org/Top10/)
- [DefectDojo](https://www.defectdojo.org/)
- [NIST — Secure Software Development Framework (SSDF)](https://csrc.nist.gov/Projects/ssdf)
