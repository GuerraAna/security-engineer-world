---
sidebar_position: 1
title: "Secret Management — Gerenciamento de Segredos"
sidebar_label: "🏦  Secret Management"
description: Gerenciamento de segredos sob a ótica de controle de acesso — autenticação da aplicação no cofre, políticas granulares, rotação automática e comparação com métodos manuais
---

# Secret Management — Gerenciamento de Segredos

:::note Origem do conteúdo
Notas de estudo — secret management pela ótica de **autenticação e controle de acesso**: como a aplicação prova identidade ao cofre, políticas granulares e rotação. O conceito de vault e o problema do armazenamento estão no [bloco 02](/docs/foundation/shift-left/llm-secret-manager).
:::

## O que gerencia

Não é só "cofre de senhas" — é o ciclo completo de **armazenar, proteger, fornecer e rotacionar** segredos em runtime:

- Senhas e strings de conexão
- Chaves de API e tokens
- Certificados TLS/SSL

## O problema clássico

| Anti-padrão | Falha |
|---|---|
| Arquivo de configuração (`web.config`) | Credencial no servidor — e a chave de descriptografia também precisa estar lá |
| **Loop de segredos** | Guardar um segredo requer outro segredo... ad infinitum |

## O que o Secret Manager resolve

- Armazenamento **seguro e criptografado**
- Políticas de acesso **baseadas em identidade** (aplicação, serviço, usuário)
- O segredo certo, à aplicação certa, **no momento certo**
- **Ciclo de vida** completo: validação, rotação, expiração

Ferramentas: **HashiCorp Vault**, **AWS Secrets Manager**, **Azure Key Vault**, **Google Secret Manager**.

## A autenticação da aplicação

O ponto-chave do módulo: como a aplicação **prova quem é** para o cofre:

| Método | Como funciona |
|---|---|
| Usuário de rede | Identidade do Active Directory |
| Token de IdP | Token emitido por Identity Provider |
| Chave de autenticação | ⚠️ Evitar hardcoded — recria o problema original |

O manager valida a identidade e entrega **somente os segredos autorizados** daquela aplicação.

:::tip É controle de acesso, não só criptografia
O cofre não apenas esconde o segredo — ele **autentica quem pede** e **autoriza o que pode ser lido**. Identidade primeiro, segredo depois.
:::

## Controle granular

- Segredos organizados em **diretórios, pastas ou namespaces**
- Políticas por operação: **ler, gravar, rotacionar, excluir**
- Ex.: só o grupo "Aplicações Críticas" acessa senhas de produção

## Rotação automática

```text
Nova credencial → armazena no cofre → atualiza o sistema-alvo → invalida a antiga
```

Elimina credenciais comprometidas ou esquecidas em uso contínuo.

## Manual × Secret Manager

| Método | Criptografia | Rotação | Exposição | Manutenção |
|---|---|---|---|---|
| Arquivo de configuração | Manual | Manual | **Alta** | Alta |
| Variável de ambiente | Manual | Manual | Média | Alta |
| **Secret Manager** | Automática | Automática | **Baixa** | Baixa |

:::important
Texto plano ou hardcoded é o pior cenário — e bots varrem `.env` e `web.config` o tempo todo. Variável de ambiente "escondida" é falsa sensação de segurança.
:::

## Analogias

- **Cofre de hotel:** cada hóspede (aplicação) abre só o próprio cofre — o sistema garante identidade, sigilo e separação
- **Documento de identidade:** a aplicação apresenta a credencial (token) e o manager confere com o órgão emissor (AD, IdP)

## O que anotar depois

- [ ] O "loop de segredos" e por que criptografar o config não resolve
- [ ] As 3 formas de a aplicação se autenticar no cofre
- [ ] Controle granular: namespaces + operações por política
- [ ] As 4 etapas da rotação automática
- [ ] Por que variável de ambiente não é secret management

## Referências oficiais

- [HashiCorp Vault](https://www.vaultproject.io/)
- [AWS Secrets Manager](https://docs.aws.amazon.com/secretsmanager/)
- [Azure Key Vault](https://learn.microsoft.com/en-us/azure/key-vault/)
- [OWASP Secrets Management Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Secrets_Management_Cheat_Sheet.html)
