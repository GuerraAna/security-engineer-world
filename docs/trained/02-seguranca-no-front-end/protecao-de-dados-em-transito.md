---
sidebar_position: 5
title: "Proteção de Dados em Trânsito"
sidebar_label: "🔒  Dados em Trânsito"
description: HTTPS e TLS (CWE-319) — as três garantias do canal criptografado, os riscos do texto claro (sniffing, credenciais em logs, reuso) e por que a criptografia em trânsito não é opcional.
---

# Proteção de Dados em Trânsito

:::info Base do Foundation e do Trained
Este tema conecta diretamente com o que já foi documentado:

- **[Session Fixation](/docs/trained/seguranca-no-front-end/session-fixation)** — sem HTTPS, o `session ID` trafega em claro e a flag `Secure` nem entra em vigor: esta página é o pré-requisito daquela.
- **[Criptografia](/docs/foundation/criptografia/introducao)** — os fundamentos de criptografia simétrica/assimétrica que o TLS combina no handshake.
- **[Weaknesses in Mobile Applications](/docs/trained/vulnerabilidades/weaknesses-in-mobile-applications)** — o item **M5 (Insecure Communication)** do Mobile Top 10 é exatamente esta falha aplicada a apps.
:::

## HTTPS e TLS: quem faz o quê

Dados como login, senha, informações pessoais e tokens **não podem trafegar em texto claro** — qualquer ponto no caminho (roteador, ISP, Wi-Fi público) poderia lê-los. A resposta é o canal criptografado:

- **HTTPS** = HTTP + TLS. É o que o usuário vê (o cadeado no navegador).
- **TLS (Transport Layer Security)** = o protocolo que faz o trabalho: atua entre a camada de transporte e a aplicação, protegendo tudo que trafega na conexão.

O canal TLS entrega **três garantias** juntas:

| Garantia | O que significa |
|---|---|
| **Confidencial** | O conteúdo vai criptografado — terceiros leem apenas ruído |
| **Íntegro** | Alterações nos dados no caminho são detectadas |
| **Autenticado** | O certificado digital prova que o servidor é quem diz ser |

```text
HTTP:   navegador ══════ "senha123" ══════► servidor
              ↑ qualquer um na rota lê em claro

HTTPS:  navegador ══════ "X9#f...kQ" ══════► servidor
              ↑ mesmo interceptado, é só criptograma
```

## O que acontece sem criptografia em trânsito

Mapeado como **[CWE-319](https://cwe.mitre.org/data/definitions/319.html)** (*Cleartext Transmission of Sensitive Information*), o tráfego em texto claro abre três riscos principais:

1. **Interceptação (sniffing)** — na mesma rede (Wi-Fi público, ISP comprometido), ferramentas de captura de pacotes mostram senhas e tokens de sessão **em texto legível**, sem esforço.
2. **Credenciais em logs** — mesmo com canal cifrado, se o back-end registra o que recebe sem cuidado, credenciais caem em logs em claro: violação de privacidade (**LGPD/GDPR**), segredo exposto e porta de entrada para quem tiver acesso ao log — interno ou externo.
3. **Reutilização de credenciais** — e-mail e senha capturados não morrem no ponto da interceptação: o atacante testa em outros sistemas da vítima (credential stuffing artesanal).

:::warning HTTPS não resolve tudo sozinho
O canal criptografado protege o **caminho**, não o **destino**: se a aplicação loga a senha recebida, aceita input malicioso ou guarda o segredo em claro no banco, o TLS não ajuda. Criptografia em trânsito é camada, não solução completa.
:::

## Boas práticas

| Prática | Justificativa |
|---|---|
| **HTTPS com TLS válido** | Criptografia em trânsito + autenticidade — a base obrigatória |
| **Evitar certificado autoassinado** | Não prova identidade para o cliente — quebra a terceira garantia (autenticado); ok em lab local, nunca em produção |
| **Não logar dados sensíveis** | Credencial em log é credencial exposta — mascarar/excluir senhas, tokens e PII |
| **Validação server-side** | O cliente pode enviar qualquer coisa, canal cifrado ou não — validar e tratar no back-end sempre |
| **Criptografia ponta a ponta** | Proteger todos os trechos, não só o último hop (pensar em proxies internos, service mesh, filas) |
| **Avaliação de impacto** | Priorizar a criptografia nos dados realmente sensíveis — custo/benefício consciente, não criptografia por criptografia |

:::info Conexão com o resto do módulo
- **[Session Fixation](/docs/trained/seguranca-no-front-end/session-fixation)**: a flag `Secure` do cookie **só funciona em HTTPS** — canal em claro = session ID à vista, e a mitigação de fixation perde uma camada.
- **[CSRF](/docs/trained/seguranca-no-front-end/csrf-entendendo-a-vulnerabilidade)**: `SameSite` também depende de contexto seguro — sem TLS, as defesas de cookie do módulo todo ficam comprometidas.
:::

## O que anotar depois

- [ ] HTTPS = HTTP sobre TLS; as três garantias: **confidencial, íntegro, autenticado** (certificado).
- [ ] Sem criptografia: sniffing lê senhas/tokens em claro na mesma rede — CWE-319.
- [ ] Segundo risco silencioso: **credenciais em logs** = LGPD + segredo exposto — mascarar dados sensíveis no logging.
- [ ] TLS protege o caminho, não o destino: validação server-side e storage seguro continuam necessários.
- [ ] Certificado autoassinado não autentica — apenas para laboratório local.
- [ ] Gancho com o módulo: `Secure` e `SameSite` dependem de HTTPS — criptografia em trânsito **não é opcional**, é a base.

## Referências oficiais

- [MITRE CWE-319 — Cleartext Transmission of Sensitive Information](https://cwe.mitre.org/data/definitions/319.html) — a entrada do catálogo para dado sensível trafegando sem criptografia.
- [OWASP Cheat Sheet — Transport Layer Security](https://cheatsheetseries.owasp.org/cheatsheets/Transport_Layer_Security_Cheat_Sheet.html) — configuração segura de TLS, versões e cifras.
- [OWASP Cheat Sheet — Logging](https://cheatsheetseries.owasp.org/cheatsheets/Logging_Cheat_Sheet.html) — o que nunca deve cair em log (credenciais, tokens, PII).
- [MDN — Transport Layer Security](https://developer.mozilla.org/docs/Web/Security/Transport_Layer_Security) — como o TLS funciona na prática.
