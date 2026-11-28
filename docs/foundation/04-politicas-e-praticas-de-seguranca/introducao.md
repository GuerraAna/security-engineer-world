---
sidebar_position: 1
title: "Introdução às Políticas e Práticas de Segurança"
sidebar_label: "📖 Introdução"
description: Introdução ao bloco — estrutura hierárquica de políticas de segurança, patch management, hardening com baselines, gestão integrada de riscos (IRM) e score de segurança
---

# Introdução às Políticas e Práticas de Segurança

:::note Origem do conteúdo
Notas de estudo sobre cultura de segurança — como políticas, normas e procedimentos se organizam em hierarquia, e como isso aterrissa em patch management, hardening, gestão de vulnerabilidades e score de segurança.
:::

## Por que políticas importam

Políticas de segurança são **documentos estratégicos** que estabelecem regras e diretrizes para proteção da informação — e a tradução formal da tríade **CID** (Confidencialidade, Integridade, Disponibilidade) para a operação. O Security Engineer não só conhece essas políticas: ele é parte ativa da cultura que elas sustentam, protegendo produtos, serviços e informações da organização.

## Estrutura hierárquica

| Nível | Documento | Escopo | Exemplo |
|---|---|---|---|
| Estratégico | **Políticas e diretrizes** | Princípios e atribuições gerais | Política Corporativa de Segurança da Informação |
| Tático | **Regras / normas** | Processos e orientações por tema | Norma de gestão de vulnerabilidades |
| Operacional | **Procedimentos** | Execução das atividades | Procedimento de patch management, procedimento de hardening |

:::tip Alinhamento
Uma política só funciona se estiver alinhada com: **estratégia da organização**, **regulamentações e contratos** (ex.: PCI-DSS), **frameworks e boas práticas** de mercado, e **melhoria contínua**.
:::

## Exemplos aplicados

### Patch management

Procedimento que normatiza a aplicação de patches e correções de vulnerabilidades.

- Protege contra ataques em massa como o ransomware **WannaCry**, que explorou sistemas sem patch
- Define **SLAs** de atualização por criticidade do ativo — conexão direta com a [classificação de risco](/docs/foundation/classificacao-de-risco/conceitos-e-exemplos)

### Configuração segura (hardening)

Garante que configurações estejam alinhadas a padrões de segurança:

- **Baselines** de referência, como os do CIS (Center for Internet Security)
- **Ferramentas de compliance check** (ex.: Qualys) para verificar conformidade
- Práticas: menor privilégio, desativar serviços desnecessários, política de senha forte, corrigir configurações inseguras

## IRM — Integrated Risk Management

Evolução do GRC (Governança, Risco e Conformidade): uma visão **holística e centralizada** dos riscos.

```text
Identificação → Avaliação → Resposta → Monitoramento
```

Técnicas modernas incluem **IA e Machine Learning** para análises preditivas. Na prática: mapa de riscos + gestão de apontamentos.

## Gestão de vulnerabilidades de infraestrutura

### De onde vêm as vulnerabilidades

| Causa | Exemplo |
|---|---|
| Software desatualizado | SO ou aplicação sem patches |
| Configuração inadequada | Serviço exposto, porta aberta |
| Falha de design | Arquitetura sem controle de acesso |
| Políticas deficientes | Ausência de regra de senha |
| Ausência de monitoramento | Vulnerabilidade nunca detectada |

### Como tratar

- Patches (patch management) e baselines (hardening)
- Ferramentas de scan e monitoramento (ex.: Qualys)
- **Validar correções em ambiente não produtivo** antes da produção
- Migrar sistemas obsoletos — o estado "back level" é vulnerabilidade por natureza

### Quem corrige o quê

| Tipo de vulnerabilidade | Responsável |
|---|---|
| Aplicação | Dono da aplicação/sistema |
| Sistema operacional | Suporte técnico executa; dono da aplicação aprova |
| Plataforma | Dono do produto/plataforma |

:::important
Definir o responsável é parte da classificação de risco: sem dono, a vulnerabilidade não entra em SLA e não é corrigida.
:::

## Score de segurança (security score)

Consolida indicadores de segurança num placar — processado periodicamente (ex.: mensal) — para apoiar **tomada de decisão e mitigação de riscos**. Pilares típicos:

1. **Desenvolvimento Seguro**
2. **Gestão de Vulnerabilidades**
3. **Gestão de Acessos**
4. **Cloud Security**
5. **Capacitação**

## Vocabulário de inventário

| Termo | Significado |
|---|---|
| Identificador de sistema | Código que identifica o ativo interno (a "sigla" do sistema) |
| CMDB | Inventário de dispositivos de tecnologia |
| Catálogo de tecnologia | Softwares homologados e obsoletos da organização |
| Back level | Versão de SO/software obsoleta |

## Checklist de boas práticas

- [ ] Configurações alinhadas aos baselines
- [ ] Princípio do menor privilégio implementado
- [ ] Serviços não utilizados desativados
- [ ] Senhas padrão trocadas após instalação
- [ ] Ferramentas de compliance em uso (ex.: Qualys, soluções GRC)
- [ ] Sistemas atualizados e fora de back level
- [ ] Conformidade com regulações e frameworks aplicáveis

## Referências oficiais

- [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks)
- [Qualys](https://www.qualys.com/)
- [NIST — Patch and Vulnerability Management](https://csrc.nist.gov/)
- [PCI-DSS](https://www.pcisecuritystandards.org/)
