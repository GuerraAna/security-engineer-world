---
sidebar_position: 8
title: "Weaknesses in Mobile Applications"
sidebar_label: 📱  Mobile Top 10
description: "OWASP Mobile Top 10 (2024) — as 10 vulnerabilidades de aplicações móveis (M1–M10): credenciais hardcoded, supply chain, autenticação, validação, comunicação, privacidade, proteção de binário, misconfiguration, storage e criptografia"
---

# Weaknesses in Mobile Applications

:::info Base do Foundation
Vários itens do ranking já têm aprofundamento próprio na trilha: credenciais em [Secret Management](/docs/foundation/autenticacao-e-controle-de-acesso/secret-management), supply chain em [LLM SCA](/docs/foundation/shift-left/llm-sca-software-composition-analysis), validação em [Validação de Entradas](/docs/foundation/validacao-de-entrada/validacao-de-entradas) e criptografia em [Introdução à Criptografia](/docs/foundation/criptografia/introducao). Aqui eles aparecem sob a ótica específica do **ecossistema mobile**.
:::

## Por que mobile pede segurança específica

O celular carrega o que há de mais sensível na vida do usuário — dados bancários, biometria, e-mails, fotos. O app está instalado em um dispositivo que **o dono não controla totalmente**: pode ser perdido, rootado, analisado por engenharia reversa ou conviver com apps maliciosos.

Mesmo com os avanços de sandboxing e permissões do Android/iOS, **a responsabilidade final é do desenvolvedor** — o OWASP Mobile Top 10 (edição 2024) é o mapa oficial das falhas mais críticas.

## O ranking — OWASP Mobile Top 10 (2024)

| # | Vulnerabilidade | O que é | Impacto | Boa prática |
|---|---|---|---|---|
| **M1** | **Improper Credential Usage** | Credenciais (senhas, API keys, tokens) hardcoded no código | Extração via engenharia reversa (descompilar APK) | Nunca hardcodar — usar secret vault / keystore do SO |
| **M2** | **Inadequate Supply Chain Security** | Bibliotecas/SDKs de terceiros sem validação | Vulnerabilidades entram empacotadas no app | **SCA** (Software Composition Analysis) + validar dependências |
| **M3** | **Insecure Authentication & Authorization** | Autenticação/autorização fraca, tokens previsíveis | Acesso indevido e escalação de privilégio | Padrões robustos (OAuth 2.0) e tokens fortes |
| **M4** | **Insufficient Input/Output Validation** | Falta de validação de entradas e saídas | Injections, exposição de dados | Validar rigorosamente input **e** output |
| **M5** | **Insecure Communication** | Tráfego app ↔ servidor sem criptografia/validação | Dados em trânsito expostos (MITM) | HTTPS/TLS sempre, certificados válidos (pinning quando cabível) |
| **M6** | **Inadequate Privacy Controls** | Controles fracos sobre dados pessoais | Vazamento de dados do usuário; apps maliciosos explorando dados de apps legítimos | Minimizar coleta, criptografar, permissões corretas |
| **M7** | **Insufficient Binary Protections** | Binário sem proteção contra análise | Engenharia reversa e tampering facilitados | Ofuscação de código + anti-tampering |
| **M8** | **Security Misconfiguration** | Configurações inseguras/default ativas | Porta aberta para exploração | Revisar e endurecer configs antes de publicar |
| **M9** | **Insecure Data Storage** | Dados sensíveis locais sem criptografia/controle | Vazamento via acesso físico ou apps maliciosos | Criptografar storage local; não armazenar o desnecessário |
| **M10** | **Insufficient Cryptography** | Criptografia incorreta ou inexistente | Interceptação/leitura de dados sensíveis | Algoritmos atualizados e uso correto (não inventar a sua) |

## Cruzando com o módulo

O ranking mobile não vive isolado — ele conversa com as vulnerabilidades já aprofundadas aqui:

- **M4** é o [Improper Input Validation](/docs/trained/vulnerabilidades/improper-input-validation-and-sql-injection) aplicado ao mobile — mesma causa raiz (CWE-20);
- **M3** é a família do [Improper Access Control](/docs/trained/vulnerabilidades/improper-access-control) — autenticação/autorização fraca e escalação;
- **M1** é o caso mais comum de segredo mal guardado: a credencial **no código-fonte** que vaza na descompilação;
- **M9 + M10** fecham o ciclo: dado sensível armazenado local só está seguro se a criptografia estiver **correta** — e, como no cookie em Base64, *ofuscação não é criptografia*.

:::warning O app roda em território hostil
Diferente de uma API — que roda no seu servidor — o app roda **no dispositivo do usuário** (e às vezes do atacante). Tudo que está no binário é potencialmente legível: por isso M1 (credenciais) e M7 (proteção de binário) existem como categorias próprias no mobile.
:::

## Boas práticas e recomendações

- **Nada de segredo no código** — keystore/secret vault do sistema operacional;
- **Dependências sob controle** — SCA contínuo em libs e SDKs;
- **Padrões provados** — OAuth 2.0, TLS, criptografia consolidada — nunca implementação caseira;
- **Valide entrada E saída** — o app não é fronteira de confiança;
- **Minimize dados** — o dado mais seguro é o que não é coletado nem armazenado;
- **Endureça o binário** — ofuscação e anti-tampering como barreira, não como garantia;
- **Pense como o fraudador** — threat modeling no design: quem ganha o que ao abusar do app?

### Checklist rápido para apps mobile

- [ ] Nenhuma credencial/token/API key hardcoded?
- [ ] Dependências auditadas (SCA) e SDKs validados?
- [ ] Autenticação/autorização em padrão robusto (OAuth 2.0, tokens não previsíveis)?
- [ ] Entradas e saídas validadas (inclusive dados que vão a diretórios/storage)?
- [ ] Todo tráfego em TLS com certificado válido?
- [ ] Coleta mínima de dados pessoais + permissões corretas?
- [ ] Storage local de dados sensíveis criptografado?
- [ ] Criptografia com algoritmos atuais e uso correto?
- [ ] Ofuscação/anti-tampering no build de release?
- [ ] Configurações revistas antes da publicação?

## O que anotar depois

- [ ] Os 10 itens do OWASP Mobile Top 10 (2024) — M1 a M10 em ordem
- [ ] M1: por que "credencial no código" = credencial vazada (engenharia reversa)
- [ ] M7: proteção de binário é barreira de custo, não garantia — ofuscação ≠ impossibilidade
- [ ] M9 × M10: storage inseguro só se resolve com criptografia **correta**
- [ ] A diferença estrutural do mobile: o código roda em território hostil
- [ ] Pensar como fraudador = threat modeling aplicado a features de app

## Referências oficiais

- [OWASP Mobile Top 10](https://owasp.org/www-project-mobile-top-10/) — o ranking oficial de vulnerabilidades mobile
- [OWASP MASVS — Mobile Application Security Verification Standard](https://mas.owasp.org/MASVS/) — requisitos de verificação de segurança para apps
- [OWASP MASTG — Mobile Application Security Testing Guide](https://mas.owasp.org/MASTG/) — guia oficial de testes de segurança mobile
