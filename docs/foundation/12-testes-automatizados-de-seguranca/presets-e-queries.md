---
sidebar_position: 2
title: Presets e Queries
sidebar_label: 🎛️ Presets e Queries
description: Como direcionar o scan SAST — presets como conjuntos de regras, queries individuais, customização por override e alinhamento com threat modeling
---

# Presets e Queries

:::note Origem do conteúdo
Notas de estudo — como configurar o foco do scan SAST: presets, queries, customização e a estratégia para não afogar o time de desenvolvimento em findings.
:::

## O que são presets

**Presets** são coleções de queries (regras) de vulnerabilidades — pré-definidas ou customizadas — que determinam **quais** tipos de falha o scan vai buscar. Sem preset, o SAST rodaria todas as queries disponíveis: tempo de análise dispara e o resultado vira ruído.

**Exemplos:**

- Severidade: High, Medium
- Frameworks de referência: OWASP Top 10, PCI
- Vetores específicos: XSS, SQL Only
- **Customizados**: nome próprio + seleção manual de queries

## Presets na prática

| Característica | Comportamento |
|---|---|
| Linguagem | Regras são por linguagem — o scan detecta primária/secundária e aplica só as relevantes; **não precisa preset por linguagem** |
| Tempo de scan | Mais queries no preset → scan mais longo |
| Por projeto | **Um preset ativo por vez** — trocável a qualquer momento |
| Gestão | Criar do zero, excluir customizados ou pré-definidos (ex.: Preset Manager do Checkmarx) |

## O que são queries

Regras específicas de detecção — Code Injection, Command Injection, SQL Injection, Unsafe Reflection, problemas de JWT. Cada query pode ser aberta e inspecionada para entender exatamente o que ela busca.

## Customização por override

**Override** = sobrescrever a query original para:

- Ajustar a lógica aos padrões do projeto
- Eliminar falsos positivos da regra padrão

:::tip O diferencial raro
Nem toda ferramenta SAST permite esse nível de customização — o Checkmarx é uma das poucas comerciais com essa flexibilidade; ferramentas open source geralmente só permitem visualizar as regras.
:::

## Estratégia: alinhar com threat modeling

A escolha do preset deve refletir a **modelagem de ameaças** do projeto — não o ego do scanner:

```text
Preset "All" + findings demais → sobrecarga → sem priorização → desmotivação → nada é corrigido
```

:::important Começar pequeno
Recorte menor → priorizar por criticidade → avançar gradualmente, conforme a maturidade de desenvolvimento seguro da organização. Um scan que ninguém corrige é pior que nenhum scan.
:::

## Conclusão

Presets direcionam o scan; queries detectam. **Customização + alinhamento com threat modeling** = resultados relevantes, menos falsos positivos e um time que continua corrigindo.

## O que anotar depois

- [ ] Preset × query — quem direciona e quem detecta
- [ ] Por que não existe preset por linguagem
- [ ] Override: o que permite e por que elimina falsos positivos
- [ ] A lógica do "começar pequeno" contra a sobrecarga de findings

## Referências oficiais

- [OWASP DevSecOps Guideline](https://owasp.org/www-project-devsecops-guideline/)
- [OWASP Threat Modeling](https://owasp.org/www-community/Threat_Modeling)
- [OWASP Top 10](https://owasp.org/Top10/)
