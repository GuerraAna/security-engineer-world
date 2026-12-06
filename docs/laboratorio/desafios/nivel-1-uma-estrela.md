---
sidebar_position: 1
title: "Desafios ⭐ — Nível 1 (13 desafios)"
sidebar_label: "🏆  ⭐ Nível 1"
description: Os 13 desafios de uma estrela do Juice Shop — aquecimento — cada um com objetivo, conceito em linguagem simples e passo a passo de resolução
---

# Desafios ⭐ — Nível 1

:::note Como ler este guia
Cada desafio traz: **o que é** (objetivo em português simples), **vocabulário** (termos/siglas explicados) e **como resolver** (caminho direto). Os marcados ✅ já têm missão completa em [Exercícios](/docs/laboratorio/exercicios/). Em dúvida de ferramenta: [Configuração do Lab](/docs/laboratorio/configuracao-do-lab).
:::

## ✅ Score Board

Encontrar a página de pontuação escondida — já resolvido na prática (o endereço `/#/score-board` não tem link no menu; é a página que mostra seu progresso).

## ✅ DOM XSS

Executar JavaScript no campo de busca — [Missão 03 completa](/docs/laboratorio/exercicios/missao-03-dom-xss).

## ✅ Confidential Document

Baixar documento da pasta `/ftp/` exposta — [Missão 04 completa](/docs/laboratorio/exercicios/missao-04-diretorio-exposto).

## ✅ Error Handling

Provocar uma mensagem de erro que vaza detalhes internos — resolvido naturalmente ao mandar um JSON malformado no Repeater (ex.: body `{"email":`). O servidor responde com stack trace = vazamento de informação.

## Privacy Policy

**O que é:** simplesmente **ler a política de privacidade** da loja — o app recompensa quem lê os termos.

**Como resolver:** acesse `http://localhost:3000/#/privacy-security/privacy-policy` — a página carrega e o desafio resolve sozinho.

## Exposed Metrics

**O que é:** encontrar o endpoint que serve métricas para um sistema de monitoramento.

**Vocabulário:** **endpoint** = um endereço de URL que a API expõe. **Prometheus** = sistema popular de monitoramento que "raspa" (`scrapes`) métricas de um endpoint `/metrics` em texto puro.

**Como resolver:**
1. Chute o caminho padrão: `http://localhost:3000/metrics`
2. Aparece uma página de texto com métricas (CPU, requests por segundo etc.) → resolvido

A lição: endpoints de observabilidade expostos sem auth vazam o comportamento interno do servidor.

## Bonus Payload

**O que é:** uma variação do DOM XSS — mesmo campo de busca, payload mais elaborado.

**Como resolver:** no campo de busca 🔍, cole o payload oficial (um iframe de SoundCloud que toca uma música troll):

```html
<iframe width="100%" height="166" scrolling="no" frameborder="no" allow="autoplay" src="https://w.soundcloud.com/player/?url=https%3A//api.soundcloud.com/tracks/771984076&color=%23ff5500&auto_play=true"></iframe>
```

Prova que o XSS não serve só para `alert` — renderiza **qualquer** HTML externo (phishing, minerador, propaganda).

## Missing Encoding

**O que é:** recuperar a foto do gato do Bjoern em "modo de combate corpo a corpo" — um arquivo cujo nome tem caractere especial.

**Vocabulário:** **URL encoding** = caracteres especiais precisam virar `%XX` na URL. `#` (hash) é especialmente traiçoeiro — corta tudo que vem depois (lembra do fragment da Missão 03?).

**Como resolver:**
1. Abra a **Photo Wall** (`/#/photo-wall`) e ache a foto do gato — ela não carrega porque o nome tem `#` no meio
2. No DevTools → Elements, veja o `src` quebrado da imagem
3. Acesse a imagem trocando `#` por `%23` na URL — ex.: `http://localhost:3000/assets/public/images/uploads/😼-#zatschi...jpg` → `.../%F0%9F%98%BC-%23zatschi...jpg`
4. Imagem carrega → resolvido

## Repetitive Registration

**O que é:** registrar um usuário **sem repetir a senha** — o formulário exige `passwordRepeat`, mas quem exige de verdade?

**Vocabulário:** **DRY** = *Don't Repeat Yourself* — a piada do desafio é que a repetição de senha só existe no **frontend**; a API não a valida.

**Como resolver:**
1. Registre um usuário normal → Burp → HTTP history → `POST /api/Users/` → Send to Repeater
2. Remova o campo `"passwordRepeat"` do body → **Send**
3. Usuário criado mesmo assim → resolvido

A lição (gêmea da Missão 06): **validação no frontend é decorativa** — o servidor precisa validar de novo.

## Zero Stars

**O que é:** enviar um feedback com **0 estrelas** — o widget do formulário não deixa clicar em zero.

**Como resolver:**
1. Envie um feedback normal (1⭐) → HTTP history → `POST /api/Feedbacks` → Send to Repeater
2. No body, troque `"rating":1` por `"rating":0` → **Send** → resolvido

Mesmo padrão: limite existe só na interface, API aceita.

## Mass Dispel

**O que é:** fechar **várias** notificações de "desafio resolvido" de uma vez.

**Como resolver:** quando as faixinhas verdes de "challenge solved" empilharem na tela, segure **`Shift`** e clique no **✕** de uma delas — todas fecham juntas. (Um meta-desafio de funcionalidade escondida.)

## Outdated Allowlist

**O que é:** usar o redirect da loja para ir a um endereço de criptomoeda que a loja **não promove mais**, mas que continuou na lista de permitidos.

**Vocabulário:** **allowlist** = lista de destinos permitidos. **Open redirect** = URL que redireciona o usuário para outro site — clássico para phishing (`juiceshop.com/redirect?to=site-do-mal` parece legítimo).

**Como resolver:**
1. O app tem links de redirect tipo `/redirect?to=<url>` (estão no código-fonte do frontend — `main.js`, procure por `redirect?to=`)
2. Na lista há endereços de blockchain antigos. Um conhecido: `/redirect?to=https://blockchain.info/address/1AbKfgvw9psQ41NbLi8kufDQTezwG8DRZm`
3. Acesse → resolvido

## Web3 Sandbox

**O que é:** achar um sandbox de código Web3 (smart contracts) que subiu em produção por acidente.

**Vocabulário:** **sandbox** = ambiente de teste isolado para rodar código. Subir um em produção = superfície de ataque grátis.

**Como resolver:** acesse a rota escondida `http://localhost:3000/#/web3-sandbox` — página carrega → resolvido. É "security through obscurity" de novo: existia, só não tinha link.

## O que anotar depois

- [ ] Todos os desafios ⭐ dependem mais de **olhar** (recon, DevTools, history) do que de atacar
- [ ] O padrão "limite só no frontend" (Zero Stars, Repetitive Registration) se repete em todos os níveis
- [ ] Endpoints administrativos (`/metrics`, `/score-board`, `/web3-sandbox`) = superfície esquecida

## Referências oficiais

- [Pwning the Juice Shop — soluções ⭐](https://pwning.owasp-juice.shop/companion-guide/latest/appendix/solutions.html)
- [OWASP Top 10](https://owasp.org/Top10/)
