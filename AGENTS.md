# AGENTS.md

Documentação pessoal de estudos de Security Engineering, organizada pelas
etapas de uma trilha de estudos (Foundation → Trained → Expert → Master, até 2028).
Site estático com [Docusaurus](https://docusaurus.io). Conteúdo defensivo e
educacional — técnicas de ataque aparecem no contexto de detecção/defesa.

## Fluxo de trabalho

```text
feat/* ──► PR → develop ──► PR → main ──► deploy automático no GitHub Pages
```

- Todo trabalho entra via **PR para `develop`** (squash merge, história linear).
- `main` recebe apenas promoções de `develop`; o merge em `main` dispara `.github/workflows/deploy.yml`.
- **Ao trabalhar em uma branch já existente** (ex.: `feat/trained-docs`):
  - Verificar `git branch --show-current`, `git status` e `git diff --stat origin/develop...HEAD` antes de editar.
  - Respeitar e incorporar alterações já presentes na branch (renomeações, novos módulos, `_category_.json`, ajustes de sidebar/XP).
  - Não sobrescrever nem reverter trabalho em andamento na branch.
- Skills versionadas do ecossistema do agente em `.devin/skills/` (`/add-doc`, `/security-audit`, `/security-review`) — copiáveis para `~/.config/devin/skills/` para uso global em qualquer projeto. `/security-audit` e `/security-review` requerem também o perfil de subagente `security-engineer` em `~/.config/devin/agents/security-engineer.md` (ver `docs/laboratorio/agente-security-engineer/anatomia.md`); `/add-doc` funciona de forma independente.

## Comandos

```bash
npm install        # dependências
npm start          # dev server (porta 3000, baseUrl /security-engineer-world/)
npm run build      # build de produção — rodar antes de commitar para validar
                   # NÃO usar `| tail` — o pipe retorna o status do tail e
                   # mascara falhas do build (usar `> /tmp/build.log` ou nada)
npm run serve      # serve o build localmente
npm run typecheck  # checa TS
npm audit fix      # só non-breaking — NUNCA `npm audit fix --force`:
                   # regride @docusaurus/core para 3.7.0 (piora, não corrige).
                   # Deps transitivas com fix publicado fora do range dos pais
                   # são pinadas via `overrides` no package.json (tinypool 2,
                   # serialize-javascript 7, websocket-driver 0.8, uuid 11,
                   # css-what 8, parse5 8). domutils permanece vulnerável:
                   # o fix só existe no 4.x, que removeu `isTag` e quebra
                   # css-select 4/5 — esperar cheerio-select/renderkid subirem
                   # a stack. Dependabot monitora semanalmente.
```

## Convenções de conteúdo (docs/)

- Cada pasta em `docs/` = uma etapa da trilha (ordem via `_category_.json`)
- Níveis futuros não têm pasta — ficam "locked" no array `segments` em
  `src/pages/index.tsx` até a etapa começar
- Páginas usam `sidebar_label` com emoji; título limpo no `title`
- Após o emoji do label, incluir thin space (U+2009) antes do espaço —
  `🛡️  Foundation` — para o ícone não colar no texto
- Seção "O que anotar depois" ao final das páginas como checklist de estudo
- Seção "Referências oficiais" ao final de TODA página com links canônicos
- Front matter com dois-pontos no `title` precisa de aspas (YAML)
- `static/llms.txt` = índice estruturado pra IAs — atualizar ao criar/mover página
- Abas `<Tabs>`/`<TabItem>` para código comparativo (ex: Linux vs Windows,
  ataque vs defesa)
- `scripts/check-content.sh` bloqueia conteúdo proibido no CI (e-mails reais,
  CPF, formatos de segredo, IPs públicos, hosts internos + wordlist via
  `PROHIBITED_TERMS` — variable do Actions, NÃO commitada). Exceção
  auditável por linha: `<!-- denylist:allow <categoria-ou-termo> -->` —
  usar só para menções legitimamente públicas (ex.: programa público de
  bug bounty de uma empresa)
- Pre-commit hook (`.githooks/`, ativado por `npm install` via `prepare`)
  roda o mesmo check + gitleaks staged localmente; wordlist local vai em
  `scripts/.prohibited-terms` (gitignored, um termo por linha)
- Privacidade semântica (antes de commitar docs): revisar o diff contra o
  checklist da skill `.devin/skills/add-doc/SKILL.md` (Etapa 4) — garantir
  ausência de nomes de empresas em contexto interno, domínios privados,
  times/projetos internos, NDA ou conteúdo prejudicial à carreira

### Template canônico de página (`docs/`)

```markdown
---
sidebar_position: 1
title: "Título Limpo da Página"
sidebar_label: "📘  Rótulo Curto"
description: Resumo objetivo de 1 linha para SEO e cards
---

# Título Limpo da Página

:::note Origem do conteúdo
Resumo de uma linha sobre a origem/contexto do estudo.
:::

## Seção principal

Conteúdo em pt-BR (termos técnicos, CWE/CVE e código em inglês).

## O que anotar depois

- [ ] Ponto de revisão prática 1
- [ ] Ponto de revisão prática 2

## Referências oficiais

- [Nome da Fonte Oficial](https://exemplo-oficial.org) — breve descrição
```

## Design (src/css/custom.css + src/pages/)

- Tema "game": pixel font (Press Start 2P) em títulos/badges, cards LVL,
  barras de XP, sombras offset retro
- Paleta de transição: red team `#FF3B5B`/`#1A0B12` → blue team `#38BDF8`/`#0B1220`
- Primária light: violeta `#7C3AED` (ponto médio); dark: `#38BDF8`
- Raios do hero em `index.tsx`: `hue: 345 - angle/360 * 130` (vermelho→azul)
- Ícones da navbar via CSS `mask` + data-URI SVG (evitar `viewBox` negativo)
- Cuidado: `.navbar { color: #fff }` herda para `.navbar-sidebar` — cores da
  sidebar mobile precisam de override explícito (ver seção mobile no CSS)
- Todo elemento novo precisa funcionar nos dois temas (light e dark)
- XP dos cards: `index.module.css` nth-child — atualizar conforme a trilha avança
- Sidebar: respiro via `--ifm-menu-link-padding-vertical/horizontal` +
  margin entre `.menu__list-item` (ver seção Sidebar no custom.css)

## Pegadinhas responsivas (herdadas do react-native-world, 2026-11)

- O breakpoint mobile do Docusaurus é fixo em **996px no JS e no CSS**
  (`useWindowSize`) — o drawer `.navbar-sidebar` NÃO renderiza acima disso.
  Não dá pra antecipar o hamburger com CSS; a faixa 997–1200px precisa
  COMPRIMIR os itens para caberem.
- Especificidade: `.navbar__items .navbar__link{display:inline-flex}` (0-2-0)
  sobrescreve o `.navbar__item{display:none}` nativo (0-1-0) — links ficavam
  visíveis no mobile. O hide é reforçado com seletor mais específico
  (`.navbar .navbar__items .navbar__item`) no bloco `@media (max-width:996px)`.
- Plugin de busca: ≤576px o input colapsa num botão-ícone (expande no focus).
  Não esconder o `svg` da lupa nessa faixa — senão vira uma caixa vazia.
  O container fica `position:absolute` na direita: reservar espaço em
  `.navbar__items--right` para não sobrepor o título.
- Dois glows radiais no hero (`::before`/`::after`) criam "costura" vertical
  visível — usar um único `linear-gradient` cobrindo o hero.
- Validar mobile com Playwright real (`devices['Pixel 7']`,
  `devices['iPhone SE']`) — Edge headless força viewport mínimo ~477px.
- swizzle usado: `src/theme/Navbar/MobileSidebar/SecondaryMenu` injeta os
  itens da navbar no topo do drawer + `.navbar-sidebar__divider`.
