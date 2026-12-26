---
sidebar_position: 2
title: "Quiz de Revisão — 40 Questões"
sidebar_label: "✍️  Quiz — 40 Questões"
description: Simulado de 40 questões cobrindo os blocos 13–14 — Threat Modeling (Four Question Framework) e Prevenção à Fraudes (engenharia social, phishing, golpes físicos, Bybit, 3 pilares antifraude) — com gabarito comentado
---

# Quiz de Revisão — 40 Questões

:::note Como usar
40 questões de múltipla escolha cobrindo dois blocos da Foundation: **Threat Modeling (13)** e **Prevenção à Fraudes (14)**. Responda antes de abrir o gabarito colapsável — quem acerta a maioria aqui passa tranquilo em avaliações sobre o mesmo conteúdo.
:::

## Bloco 13 — Threat Modeling

### 1. Por que a modelagem de ameaças é subutilizada pelos times?

- a) Porque exige certificação internacional
- b) Porque só funciona depois que o sistema está em produção
- c) Por falta de tempo, de conhecimento técnico ou pela percepção errada de que é "complexa demais"
- d) Porque as ferramentas são todas pagas

<details>
<summary>Gabarito</summary>

**Correta: c** — A prática é essencial e negligenciada exatamente por esses motivos — e o Four Question Framework existe para provar que ela é simples e cabe no cotidiano ágil.

</details>

### 2. Quais são as quatro perguntas do framework de Adam Shostack, na ordem correta?

- a) O que pode dar errado? → No que trabalhamos? → Como mitigar? → Deu certo?
- b) No que estamos trabalhando? → O que pode dar errado? → O que vamos fazer sobre isso? → Fizemos um bom trabalho?
- c) Quem pode nos atacar? → Como nos defendemos? → Quando testamos? → O que aprendemos?
- d) Qual o risco? → Qual o impacto? → Quem aprova? → Quando revisamos?

<details>
<summary>Gabarito</summary>

**Correta: b** — Componente → ameaças → mitigações → validação. A ordem importa: não dá para caçar ameaça sem antes entender o que está sendo construído.

</details>

### 3. Situação: um time vai desenvolver uma nova funcionalidade de transferências. Qual deve ser a **primeira** pergunta da modelagem?

- a) O que pode dar errado?
- b) Fizemos um bom trabalho?
- c) Quais mitigações aplicar?
- d) No que estamos trabalhando?

<details>
<summary>Gabarito</summary>

**Correta: d** — Antes de levantar ameaças é preciso identificar o componente. Cada item do backlog pode ser a resposta da pergunta 1 — "funcionalidade de transferências" já é ponto de partida.

</details>

### 4. O que a segunda pergunta do framework ("O que pode dar errado?") produz?

- a) A lista de mitigações a implementar
- b) O levantamento das ameaças possíveis (ex.: brute force, SQLi, abuso de endpoint)
- c) O relatório de conformidade
- d) O diagrama de arquitetura completo

<details>
<summary>Gabarito</summary>

**Correta: b** — Pergunta 1 identifica o componente; pergunta 2 enumera o que pode dar errado nele; as mitigações só vêm na pergunta 3.

</details>

### 5. A modelagem de ameaças exige diagramas arquiteturais elaborados para funcionar?

- a) Sim — sem DFD não há threat modeling
- b) Sim — e só ferramentas pagas geram o diagrama correto
- c) Não — as perguntas estruturam o raciocínio mesmo sem diagramas; papel e conversa bastam para começar
- d) Não — diagramas são proibidos na metodologia ágil

<details>
<summary>Gabarito</summary>

**Correta: c** — Diagrama ajuda, mas não é pré-requisito. O framework existe justamente para tirar a modelagem do pedestal — "fazer algo simples é melhor que não fazer nada".

</details>

### 6. Qual é a frequência recomendada para aplicar o framework?

- a) Uma vez por ano, na revisão anual de arquitetura
- b) Só quando o sistema estiver completo
- c) Apenas após incidentes de segurança
- d) A cada sprint, daily ou conversa casual — a partir de qualquer item do backlog

<details>
<summary>Gabarito</summary>

**Correta: d** — Aplicabilidade ágil: não precisa esperar a arquitetura final nem o sistema completo — cada funcionalidade nova já pode passar pelas 4 perguntas.

</details>

### 7. Como o framework define ameaça, risco e vulnerabilidade?

- a) São sinônimos com nomes diferentes
- b) Ameaça = falha de proteção; risco = possibilidade de erro; vulnerabilidade = probabilidade de concretização
- c) Ameaça = possibilidade de algo dar errado; risco = probabilidade de ela se concretizar; vulnerabilidade = ausência/falha de proteção que permite a exploração
- d) Ameaça = o atacante; risco = o antivirus; vulnerabilidade = o firewall

<details>
<summary>Gabarito</summary>

**Correta: c** — Ameaça é o que pode acontecer, risco é a chance de acontecer de fato, e vulnerabilidade é a porta aberta que torna a exploração possível.

</details>

### 8. Qual a diferença entre modelagem de ameaças e resposta a incidentes, segundo a metáfora do leite?

- a) São a mesma atividade em momentos diferentes
- b) Modelar é limpar o fogão depois que o leite derramou; responder é vigiar o leite enquanto esquenta
- c) Modelar é não sair da frente do fogão enquanto o leite esquenta (prevenir); responder é limpar depois que derramou (reagir)
- d) Não há relação entre as duas atividades

<details>
<summary>Gabarito</summary>

**Correta: c** — Prevenir ≠ reagir. A modelagem atua **antes** do problema; a resposta a incidente atua **depois** — e quem só limpa o fogão nunca deixa de derramar leite.

</details>

### 9. Situação: o time desenha a tela de login web. Qual par ameaça → mitigação faz sentido?

- a) SQLi → validação de entrada; phishing → MFA; brute force → CAPTCHA e limite de tentativas
- b) Ransomware → backup; DDoS → CDN; XSS → CSP
- c) Nenhuma — login não tem ameaças relevantes
- d) Man-in-the-middle → seguro de vida

<details>
<summary>Gabarito</summary>

**Correta: a** — Os exemplos clássicos do bloco: login web enfrenta brute force (CAPTCHA/limite), login via API enfrenta abuso de endpoint (gateway/WAF/rate limit) e cadastro enfrenta injeção (validação de entrada).

</details>

### 10. Qual é a mensagem central do bloco sobre o custo de modelar ameaças?

- a) Modelar é caro, mas obrigatório por lei
- b) Fazer algo simples e contínuo é melhor que não fazer nada — introduzir o processo naturalmente no fluxo do time
- c) Modelagem só vale a pena em bancos
- d) Deve-se terceirizar a modelagem para consultorias

<details>
<summary>Gabarito</summary>

**Correta: b** — O valor está na prática habitual, não na cerimônia: quatro perguntas respondidas a cada sprint valem mais que um documento anual que ninguém lê.

</details>

## Bloco 14 — Prevenção à Fraudes

### 11. Por que prevenção a fraudes é considerada a "camada final" da segurança?

- a) Porque é o último controle a ser implementado no projeto
- b) Porque é onde todas as falhas e fraquezas se materializam em prejuízo real — e vai além da técnica, envolvendo psicologia humana e engenharia social
- c) Porque substitui todas as outras camadas de defesa
- d) Porque só existe no setor bancário

<details>
<summary>Gabarito</summary>

**Correta: b** — Fraude ≠ só falha técnica: um produto pode estar tecnicamente seguro e o usuário ainda ser enganado. É a abordagem holística — técnica + comportamento + engenharia social.

</details>

### 12. O que o panorama do crime digital no Brasil mostra (Anuário de Segurança Pública)?

- a) Crimes digitais caindo e roubos físicos subindo
- b) Crimes físicos (roubos) em declínio e estelionatos digitais em crescimento — WhatsApp, falsas vendas, falsos investimentos, invasão de contas
- c) Os dois tipos de crime estáveis
- d) Desaparecimento total dos crimes físicos

<details>
<summary>Gabarito</summary>

**Correta: b** — O perfil do crime mudou, impulsionado pela digitalização da economia: o crime migrou do físico para o digital. Estimativa de ~R$ 186 bilhões perdidos em fraudes digitais em 2024.

</details>

### 13. O que torna o crime digital atraente para o fraudador?

- a) Alto risco e baixo retorno
- b) Escala massiva com baixo risco — milhões de alvos alcançáveis remotamente, com baixa chance de punição
- c) Necessidade de presença física no local do crime
- d) Falta de internet no país

<details>
<summary>Gabarito</summary>

**Correta: b** — O crime digital escala (uma campanha atinge milhões) e o risco para o criminoso é baixo — daí grupos organizados investigados por polícias federal e civis, e a migração crescente para alvos empresariais.

</details>

### 14. Por que um aplicativo "tecnicamente seguro" ainda pode ser veículo de fraude?

- a) Porque segurança técnica é inútil
- b) Porque a aplicação é o canal entre vítima e fraudador — mesmo segura, pode ser **mal utilizada** por falta de conscientização do usuário
- c) Porque o código-fonte está sempre disponível
- d) Porque toda aplicação tem backdoor

<details>
<summary>Gabarito</summary>

**Correta: b** — O canal funciona: o problema é a vítima sendo conduzida por ele. A resposta madura combina mecanismos técnicos + campanhas de conscientização + processos internos.

</details>

### 15. Quais são as quatro peças do framework dos golpes?

- a) Vírus + exploit + payload + persistência
- b) Engenharia social + falsa urgência/ameaça + falta de informação da vítima + ferramentas legítimas simulando confiança
- c) Recon + intrusão + escalação + exfiltração
- d) E-mail + senha + token + cartão

<details>
<summary>Gabarito</summary>

**Correta: b** — Golpes diferentes seguem a mesma estrutura metodológica em qualquer canal. Prevenir exige mais que sistema seguro: detecção de comportamento, alertas na jornada e educação contínua.

</details>

### 16. Como funciona o golpe da falsa central de atendimento?

- a) O criminoso invade o datacenter do banco
- b) O criminoso falsifica o caller ID, simula a URA com áudios idênticos aos reais, alega um problema "grave" na conta e coleta dados ou pede o token
- c) O criminoso envia cartas físicas às vítimas
- d) O criminoso depende de encontrar senhas fracas no app

<details>
<summary>Gabarito</summary>

**Correta: b** — As ferramentas (URA, mascaramento de número) são obtidas ilegalmente, mas são **verossímeis** — a URA falsa soa exatamente como a verdadeira. É operação estruturada, não improviso.

</details>

### 17. Quais são os ingredientes típicos do golpe do falso investimento?

- a) Ameaças de bloqueio judicial
- b) Nomes de fundos reais + linguagem técnica + promessa de ganho alto e rápido + depoimentos falsos de "investidores de sucesso"
- c) Apenas e-mails mal escritos e fáceis de identificar
- d) Interceptação de boleto em agências

<details>
<summary>Gabarito</summary>

**Correta: b** — O alvo é o desejo de lucro fácil + o desconhecimento sobre o mercado. Caso real: página falsa anunciando "IPO" de empresa que **nem capital aberto tem**.

</details>

### 18. O que revelou o estudo da ANBIMA sobre sites falsos de corretora?

- a) Que ninguém cai nesses golpes
- b) Que 48% de quem acessou o site falso quase caiu no golpe
- c) Que apenas idosos são alvo
- d) Que o golpe só funciona por telefone

<details>
<summary>Gabarito</summary>

**Correta: b** — Quase metade dos visitantes do site falso quase foi enganada — evidência de que **não existe perfil de vítima**, existe contexto de manipulação bem montado.

</details>

### 19. Por que o phishing é economicamente viável mesmo com taxas de sucesso baixíssimas?

- a) Porque cada vítima paga milhões
- b) Porque vai para milhões de pessoas — 1% de queda já paga a operação
- c) Porque os ISPs subsidiam o envio
- d) Porque não existe lei contra phishing

<details>
<summary>Gabarito</summary>

**Correta: b** — Escala muda tudo: ao contrário do golpe personalizado, o phishing é "pescaria" de volume — não precisa ser perfeito, só volumoso. Os sinais de farsa são os mesmos em milhões de mensagens.

</details>

### 20. Como opera o falso e-commerce descrito no bloco?

- a) Vírus que rouba o carrinho
- b) Plataforma legítima (ex.: Shopify) + aparência de loja conhecida + Pix direcionado para CNPJ de terceiros
- c) Clonagem do chip do cartão na entrega
- d) Envio de produtos falsificados em caixas oficiais

<details>
<summary>Gabarito</summary>

**Correta: b** — A farsa se apoia em uma plataforma **legítima** (a loja existe tecnicamente) + skin de marca conhecida — a pegada está no recebedor do Pix, que é um CNPJ de terceiro.

</details>

### 21. O que significa dizer que "o golpe não é o clique — é a jornada"?

- a) Que o clique é inofensivo
- b) Que a vítima não é enganada num instante: é **conduzida** por um processo gradual de convencimento até a ação final
- c) Que o fraudador desiste se o primeiro contato falha
- d) Que o golpe só funciona em jornadas longas de compra

<details>
<summary>Gabarito</summary>

**Correta: b** — O envio dos dados ou o pagamento é a ação final de um processo — o "transe" de quem acredita falar com o gerente ou ter achado a promoção da vida. Por isso barreiras na jornada interrompem o golpe.

</details>

### 22. Qual é a diferença entre identificação, autenticação e autorização?

- a) São três nomes para a mesma etapa
- b) Identificação = dados públicos (CPF, nome); autenticação = prova via fatores (sabe/tem/é); autorização = acesso liberado ao recurso
- c) Autenticação vem antes da identificação
- d) Autorização é a digitação da senha

<details>
<summary>Gabarito</summary>

**Correta: b** — Distinção central: ter CPF e nome da vítima é ter **identificação** — dados públicos por natureza. O golpe precisa transformar isso em autenticação (senha, token, transferência) — e é aí que a engenharia social entra.

</details>

### 23. Por que PAN + validade + CVV são uma forma fraca de autenticação?

- a) Porque são criptografados por padrão
- b) Porque são dados estáticos e fáceis de obter — quem os captura reutiliza; herança das compras por telefone dos anos 80–90
- c) Porque mudam a cada transação
- d) Porque nunca foram usados em e-commerce

<details>
<summary>Gabarito</summary>

**Correta: b** — Dado estático que serve como "autenticação" = credencial copiável. O phishing existe porque essa base nunca foi totalmente substituída — a evolução é MFA dinâmico (chip + PIN) e autenticação baseada em risco.

</details>

### 24. O que é RBA (Risk-Based Authentication)?

- a) Autenticação que exige os mesmos fatores sempre
- b) Autenticação que pede fatores extras conforme o risco do contexto — dispositivo novo, local suspeito, comportamento atípico
- c) Autenticação sem senha para usuários VIP
- d) Um tipo de antivírus comportamental

<details>
<summary>Gabarito</summary>

**Correta: b** — A autenticação **escala com o risco**: login habitual passa liso; contexto anômalo dispara step-up. É a ponte entre segurança e jornada sem fricção desnecessária.

</details>

### 25. Qual é a checagem mais direta para detectar uma página de phishing?

- a) Conferir se a página tem o logo certo
- b) Verificar a URL e o domínio — `cliente-empresa.com.br` ≠ `empresa.com.br` — além de desconfiar de urgência e promessas boas demais
- c) Verificar se a página carrega rápido
- d) Conferir o número de imagens na página

<details>
<summary>Gabarito</summary>

**Correta: b** — Logo e layout se copiam; o domínio é mais difícil de falsificar. Checklist da doc: URL legítima? Remetente confere? Tom de urgência ou promessa boa demais? O que está sendo pedido — e por quê?

</details>

### 26. Quais são as 4 etapas do golpe, em ordem?

- a) Contato → exploração → preparação → ação
- b) Preparação → contato → exploração → ação final
- c) Exploração → preparação → ação → contato
- d) Ação → contato → preparação → exploração

<details>
<summary>Gabarito</summary>

**Correta: b** — Preparação (coleta dados) → contato (telefone/SMS, com credibilidade via dados reais) → exploração (urgência, medo, ganância) → ação final — que depende sempre **da ação da vítima** (token, senha, transferência).

</details>

### 27. Que proporção dos golpes digitais tem origem na engenharia social?

- a) Menos de 10%
- b) Cerca de 30%
- c) Mais de 70%
- d) 100% — falha técnica nunca participa

<details>
<summary>Gabarito</summary>

**Correta: c** — Mais de 70% dos golpes vêm pela porta da frente: manipulação psicológica que leva a vítima a agir contra o próprio interesse. Nenhuma tecnologia defende quem entrega a chave voluntariamente.

</details>

### 28. Qual é o papel das "contas laranja" (contas de passagem) no ciclo da fraude?

- a) São contas que os bancos usam para isca
- b) Recebem o dinheiro roubado e dificultam o rastreamento — facilitam a triangulação e sustentam a impunidade, pois quem empresta a conta raramente sofre consequência
- c) São contas de teste dos fraudadores
- d) São contas internacionais obrigatórias por lei

<details>
<summary>Gabarito</summary>

**Correta: b** — O dinheiro passa por contas de terceiros (emprestadas por pagamento ou engano) antes de se dissipar — é por isso que a remediação tem taxa de sucesso baixa.

</details>

### 29. Qual é a crença mais perigosa em relação a golpes?

- a) "Golpes são sofisticados demais para eu entender"
- b) "Isso nunca vai acontecer comigo" — não existe perfil de vítima, existe comportamento de risco (senha repetida, pressa, urgência induzida)
- c) "Só idosos precisam de proteção"
- d) "Tecnologia resolve tudo"

<details>
<summary>Gabarito</summary>

**Correta: b** — App seguro + comportamento de risco = brecha aberta. Os comportamentos de risco listados: mesma senha em vários serviços, cliques impensados por pressa e racionalidade desligada por urgência.

</details>

### 30. Qual é a diferença entre o roubo de celular e o golpe clássico de engenharia social?

- a) Não há diferença — ambos são engenharia social
- b) No golpe clássico a vítima é **convencida** a transacionar; no roubo, terceiros agem **sem consentimento** pelo aparelho
- c) O roubo exige clonagem de chip
- d) A engenharia social exige violência física

<details>
<summary>Gabarito</summary>

**Correta: b** — O mecanismo é diferente (ação induzida × acesso forçado), por isso a defesa também muda: no roubo, o que protege é MFA + recursos do SO (biometria, bloqueio) + jornada blindada.

</details>

### 31. Por que a "habitualidade" não é suficiente para detectar o acesso indevido em caso de aparelho roubado?

- a) Porque habitualidade só funciona em desktops
- b) Porque quando a transação "parte do próprio cliente" em ambiente habitual, regras automáticas têm dificuldade de bloquear — o acesso parece legítimo
- c) Porque os fraudadores desativam os modelos
- d) Porque a habitualidade é proibida pela LGPD

<details>
<summary>Gabarito</summary>

**Correta: b** — Habitualidade é central na detecção de anomalias, mas se o ladrão opera o aparelho do dono de forma que se pareça com o uso normal, a detecção falha — daí a necessidade de barreiras adicionais na jornada.

</details>

### 32. Como funciona o sequestro de conta no WhatsApp?

- a) O criminoso invade os servidores do WhatsApp
- b) O criminoso inicia a troca de dispositivo, a vítima recebe o código por SMS e — ao compartilhá-lo — ativa a conta no aparelho do golpista
- c) O criminoso precisa do celular físico da vítima
- d) O sequestro acontece sozinho, sem ação da vítima

<details>
<summary>Gabarito</summary>

**Correta: b** — É "phishing de código": o SMS de verificação **é a autenticação** — quem entrega o código entrega a conta. O golpe depende da colaboração da vítima; sem ela, não há sequestro.

</details>

### 33. Como prevenir o golpe do falso perfil no WhatsApp ("mãe, troquei de número")?

- a) Trocar de número toda semana
- b) Restringir a visibilidade da foto de perfil a contatos salvos nas configurações de privacidade
- c) Nunca usar foto de perfil
- d) Desinstalar o WhatsApp

<details>
<summary>Gabarito</summary>

**Correta: b** — O golpe precisa da **foto pública** para parecer convincente aos contatos da vítima. Restringir a foto a contatos salvos corta a matéria-prima do falso perfil.

</details>

### 34. Quais são os dois objetivos do golpe da falsa venda online?

- a) Apenas vender produtos falsificados
- b) Capturar os dados do cartão para reuso em outras compras **ou** vender algo que nunca será entregue — com desconto atrativo mas não exagerado, para parecer verossímil
- c) Instalar antivírus falsos
- d) Vender seguros de vida

<details>
<summary>Gabarito</summary>

**Correta: b** — Sites imitando lojas conhecidas com FOMO como acelerador: ou o pagamento vira venda fantasma, ou o dado do cartão é aproveitado em outras compras — as duas coisas podem coexistir.

</details>

### 35. Por que a contestação é difícil no golpe da maquininha que exibe um valor e cobra outro?

- a) Porque maquininhas não geram comprovante
- b) Porque a vítima digitou cartão + senha reais — para o sistema a transação foi legítima: a autenticação forte vira prova **contra** a vítima
- c) Porque o valor cobrado é sempre pequeno
- d) Porque a operadora da maquininha some imediatamente

<details>
<summary>Gabarito</summary>

**Correta: b** — É a armadilha da autenticação forte aplicada ao golpe físico: tecnicamente tudo "correto" (cartão + PIN válidos), mas o valor exibido foi manipulado — daí a importância de canal de contestação mesmo para transações autenticadas.

</details>

### 36. No golpe do aniversário, por que o fraudador pede uma "foto de confirmação" da entrega?

- a) Para comprovar a entrega ao remetente
- b) Para usar a selfie como prova de vida — abrir contas falsas e solicitar empréstimos no nome da vítima
- c) Para postar nas redes sociais da vítima
- d) É um procedimento normal das transportadoras

<details>
<summary>Gabarito</summary>

**Correta: b** — **Sua foto é uma credencial**: a selfie de "confirmação" vira prova de vida para fraude de identidade. Nenhum serviço legítimo pede foto para confirmar recebimento.

</details>

### 37. O que caracteriza o ataque à Bybit (fev/2025)?

- a) Phishing massivo contra os clientes da exchange
- b) Roubo de ~US$ 1,5 bilhão em ETH pelo Lazarus Group — engenharia social contra desenvolvedores e comprometimento da supply chain (SafeWallet)
- c) Um erro de digitação de um funcionário da exchange
- d) Falha do algoritmo de criptografia do Ethereum

<details>
<summary>Gabarito</summary>

**Correta: b** — O maior roubo de cripto da história. O ataque não mirou a Bybit diretamente: infiltrou a cadeia de suprimentos — engenharia social sobre o time da SafeWallet via GitHub, colaborador open source, workstation do dev e payload direcionado só à warm wallet.

</details>

### 38. Por que a proteção por multiassinatura não impediu o ataque à Bybit?

- a) Porque multisig não funciona em Ethereum
- b) Porque o código comprometido estava na própria ferramenta de aprovação — a brecha não estava na assinatura, estava na cadeia de confiança (supply chain)
- c) Porque o Lazarus desligou a internet da exchange
- d) Porque as assinaturas estavam todas com uma pessoa só

<details>
<summary>Gabarito</summary>

**Correta: b** — Os aprovadores assinaram uma transação que **parecia** legítima — o código alterado na origem mudou o destino. O elo fraco migrou do cliente para o desenvolvedor: open source mal gerenciado = vetor de ataque.

</details>

### 39. Quais são os três pilares da estratégia antifraude e quando cada um atua?

- a) Firewall (rede) → Antivírus (endpoint) → Backup (dados)
- b) Prevenção (antes — security by design) → Detecção (durante — ML em tempo real + biometria comportamental + alertas na jornada) → Remediação (depois — recuperação e investigação, cara e de baixa taxa)
- c) Pentest → Correção → Reteste
- d) Senha → Token → Biometria

<details>
<summary>Gabarito</summary>

**Correta: b** — Na analogia automotiva: prevenção = corrigir a falha no projeto; detecção = perceber o erro na linha de montagem; remediação = recall com o carro já nas ruas. A remediação prova que prevenir é prioridade.

</details>

### 40. Qual é o dilema clássico da detecção de fraude em tempo real?

- a) Escolher entre processador Intel ou AMD
- b) Equilibrar a fricção: travar demais prejudica o cliente legítimo; travar de menos deixa a fraude passar
- c) Decidir entre salvar os logs ou deletá-los
- d) Rodar os modelos de dia ou de noite

<details>
<summary>Gabarito</summary>

**Correta: b** — É o equilíbrio central do pilar de detecção: o objetivo é barrar a fraude sem travar a experiência de quem não fez nada errado — por isso alertas contextualizados na jornada em vez de bloqueio cego.

</details>

---

## Mapa de revisão rápida

| Bloco | Temas cobertos |
|---|---|
| **13 · Threat Modeling** | 4 perguntas de Shostack (ordem e finalidade), aplicabilidade ágil por item de backlog, ameaça × risco × vulnerabilidade, prevenir (leite no fogão) × reagir |
| **14 · Fraudes** | Fraude ≠ falha técnica, panorama Brasil (físico ↓ estelionato ↑, ~R$186 bi), framework dos golpes, falsa central × falso investimento, phishing (escala, dados estáticos, RBA), 4 etapas do funil, >70% engenharia social, contas laranja, roubo de celular, WhatsApp (sequestro + foto), maquininha/aniversário, Bybit (supply chain), 3 pilares + fricção |

:::tip Métrica de aprovação
Acertou **32+**? Você está pronto(a). Abaixo disso, revisite as seções onde errou usando o [resumo dos blocos 13–14](/docs/foundation/revisao-e-simulado-13-14/resumo) — cada tema aponta direto para a página correspondente.
:::

## Referências oficiais

- [Threat Modeling Manifesto](https://www.threatmodelingmanifesto.org/) · [Adam Shostack](https://shostack.org/books/threat-modeling-book)
- [Anuário Brasileiro de Segurança Pública](https://forumseguranca.org.br/anuario-brasileiro-seguranca-publica/) · [Verizon DBIR](https://www.verizon.com/business/resources/reports/dbir/)
- [CISA — Social Engineering / Phishing](https://www.cisa.gov/secure-our-world/recognize-and-report-phishing) · [APWG](https://apwg.org/) · [ANBIMA](https://www.anbima.com.br/)
- [FBI IC3](https://www.ic3.gov/) · [MITRE ATT&CK — Lazarus Group](https://attack.mitre.org/groups/G0032/)
- [NIST SP 800-63B](https://pages.nist.gov/800-63-3/sp800-63b.html) · [OWASP Threat Modeling](https://owasp.org/www-community/Threat_Modeling)
