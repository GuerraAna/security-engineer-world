---
sidebar_position: 2
title: "Criptografia e Tratamento de Dados"
sidebar_label: "🧬  Criptografia e Dados"
description: "Tratamento de dados sensíveis no back-end (CWE-327/916) — PII e sensibilidade contextual, criptografia × hashing × tokenização, bcrypt/Argon2 para senhas e gestão de chaves em cofre."
---

# Criptografia e Tratamento de Dados

:::info Base do Foundation e do Trained
Este tema conecta diretamente com o que já foi documentado:

- **[Criptografia (Foundation)](/docs/foundation/criptografia/introducao)** — os fundamentos (o que é simétrica/assimétrica, por que existe) ficam lá; aqui é a **aplicação**: senhas, PII e chaves no back-end.
- **[Proteção de Dados em Trânsito](/docs/trained/seguranca-no-front-end/protecao-de-dados-em-transito)** — TLS cobre o dado *em movimento*; esta página cobre o dado *em repouso* e *em uso*.
- **[Cookies e Local Storage](/docs/trained/seguranca-no-front-end/cookies-e-local-storage)** — o **token referencial** de lá é a mesma ideia da **tokenização** daqui: o cliente carrega um identificador, o segredo mora no servidor.
:::

## Primeiro: o que é dado sensível?

**PII (Personally Identifiable Information)** — informação que identifica (ou ajuda a identificar) uma pessoa: nome completo, CPF, RG, endereço, dados bancários, registros médicos.

Mas a lista real vai além do "óbvio":

- **Credenciais técnicas**: tokens de acesso, chaves de API, strings de conexão, JWTs.
- **Sensibilidade contextual**: dado que não é PII clássico mas é crítico *no seu negócio* — parâmetros operacionais de uma fábrica, hábitos de consumo, dados de produção.

:::tip Pergunta de bolso
"Se esse dado vazar amanhã, o que acontece?" — a resposta define se é sensível, não o nome da coluna.
:::

## A tabela decisiva: criptografar × hashear × mascarar

| Técnica | Reversível? | Quando usar |
|---|---|---|
| **Criptografia** | ✅ com a chave | Dado que **precisa voltar** ao original (nº de cartão, dado médico) |
| **Hashing** | ❌ via única | Dado que só precisa **ser comparado** (senha, integridade de arquivo) |
| **Tokenização** | ❌ (sem o vault) | Substituir o dado por identificador aleatório — o original fica no cofre |
| **Mascaramento** | ❌ (só exibição) | Mostrar parcial: `****1234` — proteção visual, não de armazenamento |
| **Codificar/embaralhar** | ⚠️ trivialmente | **Não é proteção** — Base64, XOR, "cifra própria" |

:::warning Codificar ≠ criptografar
Base64, mascaramento e "ofuscar" não garantem sigilo — é a mesma lição da página de Ofuscação do módulo 02 aplicada a dados: sem chave, não é criptografia. E nunca invente seu próprio algoritmo — use bibliotecas confiáveis e atualizadas.
:::

## Criptografia: os dois sabores

| Tipo | Como funciona | Exemplo | Uso típico |
|---|---|---|---|
| **Simétrica** | Uma chave só: cifra e decifra | AES | Dados em repouso — banco de dados, arquivos |
| **Assimétrica** | Par público/privado | RSA, ECC | Comunicação e troca de chaves — é a base do TLS |

Boas práticas essenciais:

- **Chaves em cofre** — HSM ou serviço gerenciado de chaves (Vault, KMS); **nunca** em código, `.env` ou repositório.
- **Rotação** — chaves e tokens com validade limitada e troca periódica; um segredo antigo vazado continua vazado.
- **Bibliotecas confiáveis** — algoritmos auditados, nunca implementação caseira.

## Senhas: hashing é o jeito certo

Senha é o caso especial: você **nunca quer recuperá-la** — só comparar. Por isso o caminho é **hash**, não criptografia.

A analogia: o hash é o "DNA" do dado — com ele você **verifica identidade** ("essa senha gera esse hash?"), mas **não reconstrói** o original.

```text
login:      senha_digitada → hash() → compara com hash_no_banco
            a senha em claro nunca é armazenada nem comparada diretamente
```

**Algoritmos:**

| Status | Algoritmos | Por quê |
|---|---|---|
| ❌ Obsoletos | MD5, SHA-1 | Vulneráveis a colisões e rápidos demais — força bruta viável |
| ✅ Recomendados | **bcrypt, scrypt, Argon2** | Projetados para senha: lentos por design, com *cost* ajustável |

Boas práticas de hash de senha:

- **Salt** por usuário — hashes iguais para senhas iguais são um vazamento por si só.
- **Cost** calibrado — tempo de cálculo propositalmente alto para desacelerar força bruta.
- **Comparação segura** — funções resistentes a timing attack; comparar **hashes**, nunca plaintext.
- **[CWE-916](https://cwe.mitre.org/data/definitions/916.html)** — hash de senha com esforço computacional insuficiente é categoria própria de fraqueza.

## Proteção em camadas para dados críticos

```text
PII / financeiro / médico / tokens / chaves
        │
        ├─ em trânsito  → TLS (ver Dados em Trânsito)
        ├─ em repouso   → criptografia simétrica (AES) + chave no cofre
        ├─ em exibição  → mascaramento (****1234)
        ├─ referenciado → tokenização / token referencial
        └─ no acesso    → RBAC + menor privilégio (ver página anterior)
```

E os pontos cegos que derrubam tudo:

- **Logs** — senha, token ou header sensível em log = exposição sem exploit nenhum.
- **Backups** — produção criptografada com backup em claro é proteção pela metade.
- **`.env` e repositórios** — chave em arquivo de configuração é chave compartilhada com todo o histórico do Git.

:::info Paranoia é virtude
"Evite paranoia excessiva, mas cultive prudência constante" — assuma que qualquer lugar onde o dado toca (disco, log, backup, memória, front-end) precisa de uma decisão consciente.
:::

## Resumo em uma tabela

| Elemento | Prática recomendável |
|---|---|
| **Senhas** | Hash + salt (bcrypt/Argon2), sem recuperação — só comparação de hashes |
| **Dados sensíveis recuperáveis** | Criptografia (AES) com chave em cofre — nunca plaintext |
| **Dados referenciáveis** | Tokenização/token referencial — original fora do caminho comum |
| **Transmissão** | TLS obrigatório |
| **Exibição** | Mascaramento parcial |
| **Chaves** | HSM/Vault gerenciado, rotação periódica, fora de código e `.env` |

## O que anotar depois

- [ ] PII vai além do clássico: tokens, connection strings, chaves — e a sensibilidade **contextual** do negócio.
- [ ] A decisão: precisa voltar? → criptografia. Só compara? → hash. Referencia? → tokenização.
- [ ] MD5/SHA-1 obsoletos; senha é bcrypt/scrypt/Argon2 + salt + cost.
- [ ] Hash = "DNA do dado" — verifica, não reconstrói.
- [ ] Chave em cofre (HSM/Vault), rotação, nunca em `.env`/código — CWE-327/916.
- [ ] Pontos cegos: logs, backups, repositório Git — o dado vaza onde você não olha.

## Referências oficiais

- [OWASP Cheat Sheet — Password Storage](https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html) — bcrypt/Argon2, salt, pepper, trabalho computacional.
- [OWASP Cheat Sheet — Cryptographic Storage](https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Storage_Cheat_Sheet.html) — o que criptografar, algoritmos e gestão de chaves.
- [MITRE CWE-327 — Broken or Risky Crypto Algorithm](https://cwe.mitre.org/data/definitions/327.html) — algoritmo fraco ou mal aplicado.
- [MITRE CWE-916 — Password Hash With Insufficient Computational Effort](https://cwe.mitre.org/data/definitions/916.html) — hash de senha rápido demais.
- [NIST Glossary — PII](https://csrc.nist.gov/glossary/term/personally_identifiable_information) — definição formal de informação pessoal identificável.
