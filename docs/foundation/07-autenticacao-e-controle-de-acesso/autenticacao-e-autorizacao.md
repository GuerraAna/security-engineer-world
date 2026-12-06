---
sidebar_position: 2
title: "Autenticação, Autorização e Controle de Acesso"
sidebar_label: "🪪 Autenticação e Autorização"
description: Fundamentos do controle de acesso — autenticação × autorização, fatores (2FA/MFA), tokens e sessões, controles complementares e políticas de senha
---

# Autenticação, Autorização e Controle de Acesso

:::note Origem do conteúdo
Notas de estudo — os fundamentos universais do controle de acesso: quem é você (autenticação), o que pode fazer (autorização) e como isso se sustenta na prática.
:::

## A analogia da porta

> **Autenticação = a chave. Autorização = o que a chave abre.**

Só quem tem a chave entra na casa; no sistema, só quem é **autenticado** acessa — e **autorizado** decide até onde vai.

## Autenticação — "quem é você"

Validação de identidade do usuário ou sistema (físico: RG; digital: login + senha).

O problema da senha sozinha: pode ser **fraca, reutilizada, roubada ou vazada**. Por isso existem os fatores:

### Os 3 fatores

| Fator | Descrição | Exemplo |
|---|---|---|
| **Algo que você tem** | Objeto físico/digital | Cartão, token, smartphone |
| **Algo que você sabe** | Informação memorizada | Senha, PIN |
| **Algo que você é** | Biometria | Digital, face, íris |

- **2FA** = sabe + tem (senha + código no app/SMS)
- **MFA** = tem + sabe + é (senha + autenticador + face)

:::warning
Nem MFA é infalível: celular/e-mail comprometido anula o 2FA; deepfakes e dispositivos desbloqueados pressionam a biometria. Camadas ajudam — nenhuma resolve sozinha.
:::

## Autorização — "o que você pode fazer"

Permissões concedidas **depois** da autenticação:

- Entra no prédio (autenticado) → acessa só certas salas (autorizado)
- API retorna `403` quando o usuário não tem permissão

**Dimensões de permissão:** leitura/escrita/exclusão — por função, cargo, grupo, tempo ou local.

## Tokens e sessões

- Após autenticar: **token** (ex.: JWT) carrega sessão + permissões
- Token tem **expiração** → reautenticação periódica
- Sessão vazada não vale para sempre

## Controles complementares

- **Certificados digitais** como fator de autenticação
- Restrições por **IP, VPN, geografia**
- **Autenticação mútua** entre serviços/APIs via certificados ou chaves privadas — validar a identidade do *chamador* é a base da segurança de APIs

## Políticas de senhas

| Tipo | Característica |
|---|---|
| Fraca | Curta, previsível ("1234") |
| Forte | Longa + tipos variados — tempo de quebra cresce **exponencialmente** com complexidade |
| Memorável forte | Frase/junção de palavras ("gato sol casa rua") — usabilidade sem perder segurança |
| De sistema | Hash longo — não se memoriza, guarda no [Secret Manager](/docs/foundation/autenticacao-e-controle-de-acesso/secret-management) |

## Os pilares

Tríade clássica **CID** — e literaturas modernas adicionam autenticação/autorização como pilares ou camadas de proteção dos três. Função crítica: **só usuários legítimos acessam e modificam dados adequadamente**.

:::important
OAuth, SAML, AD — as implementações variam, mas **todo sistema implementa autenticação e autorização**. Os princípios são universais; a ferramenta é detalhe.
:::

## O que anotar depois

- [ ] Autenticação (identidade) × autorização (permissão) — a analogia da porta
- [ ] Os 3 fatores e o que diferencia 2FA de MFA
- [ ] O papel da expiração do token contra sequestro de sessão
- [ ] Autenticação mútua entre APIs (o chamador também se prova)
- [ ] Senha de sistema ≠ senha de usuário (hash longo no vault)

## Referências oficiais

- [NIST SP 800-63 — Digital Identity Guidelines](https://csrc.nist.gov/pubs/sp/800/63/4/final)
- [OWASP Authentication Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Authentication_Cheat_Sheet.html)
- [JWT (RFC 7519)](https://datatracker.ietf.org/doc/html/rfc7519)
- [OWASP — Authorization](https://owasp.org/www-community/Access_Control)
