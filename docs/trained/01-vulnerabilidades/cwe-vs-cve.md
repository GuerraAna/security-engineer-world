---
sidebar_position: 1
title: "CWE vs CVE: Entendendo as Diferenças e Relações"
sidebar_label: 🔗  CWE vs CVE
description: "Aprofundamento prático na diferença e na relação N:N entre CWE e CVE, analogia médica, caso real Log4Shell (CVE-2021-44228) e aplicação em SAST, SCA e DAST"
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# CWE vs CVE: Entendendo as Diferenças e Relações

:::info Base do Foundation
Os conceitos introdutórios de fraqueza × vulnerabilidade, tríade CID e pontuação de severidade já foram cobertos em [Vulnerabilidades e Fraquezas](/docs/foundation/fundamentos-de-seguranca/vulnerabilidades-e-fraquezas) e [CVSS](/docs/foundation/fundamentos-de-seguranca/cvss). Aqui aprofundamos a **estrutura**, a **relação muitos-para-muitos (N:N)** e o **uso prático em ferramentas de AppSec**.
:::

## A analogia médica: enciclopédia × prontuário

Uma forma direta de fixar a fronteira entre **CWE** e **CVE** é comparar segurança da informação com medicina:

| Comparação médica | Segurança da Informação | O que representa |
|---|---|---|
| **Enciclopédia de sintomas e condições** | **CWE** (*Common Weakness Enumeration*) | Taxonomia padronizada de **fraquezas** de projeto, arquitetura ou implementação que podem levar a falhas — mas não são, isoladamente, uma vulnerabilidade em um produto específico |
| **Prontuário de um paciente específico** | **CVE** (*Common Vulnerabilities and Exposures*) | Diagnóstico público e único de uma **vulnerabilidade real** já identificada em um sistema, biblioteca ou produto concreto (com vendor e versões afetadas) |

- **CWE** descreve **sintomas e padrões de erro** (ex.: `CWE-89` — *Improper Neutralization of Special Elements Used in a SQL Command*).
- **CVE** registra o **diagnóstico real** em um software específico (ex.: `CVE-2021-44228` — *Log4Shell*, no Apache Log4j2).

## Anatomia prática de cada padrão

### CWE — Taxonomia de fraquezas

- **Propósito**: criar um vocabulário comum entre desenvolvedores, analistas de segurança e scanners para classificar a **causa raiz** de falhas antes mesmo de existirem exploits públicos.
- **Onde nasce**: pode surgir em qualquer fase do ciclo — **projeto**, **arquitetura** ou **implementação**.
- **Exemplo clássico**: `CWE-89` (neutralização inadequada de elementos especiais em comandos SQL), que caracteriza o padrão de falha por trás de ataques de SQL Injection.

### CVE — Registro público de vulnerabilidades reais

Cada registro CVE permite que organizações rastreiem, compartilhem e corrijam falhas de forma coordenada, contendo:

- **Identificador único**: `CVE-ANO-NÚMERO` (ex.: `CVE-2021-44228`), onde o ano indica quando a falha foi atribuída/descoberta;
- **Produto afetado**: fabricante (*vendor*), componente e faixa exata de versões vulneráveis (frequentemente descritos via **CPE** — *Common Platform Enumeration*);
- **Descrição técnica e referências**: resumo do impacto, advisories oficiais do fornecedor, patches disponíveis e links para análise (como no **NVD**).

## A relação N para N entre CWE e CVE

Um erro frequente ao iniciar em gestão de vulnerabilidades é achar que existe correspondência 1 para 1 entre CWE e CVE. Na prática, a relação é **N para N (muitos-para-muitos)**:

```text
1 CWE  ──►  N CVEs   (um mesmo padrão de erro aparece em centenas de produtos diferentes)
1 CVE  ──►  N CWEs   (uma vulnerabilidade real pode combinar múltiplas fraquezas técnicas)
```

### Caso real: `CVE-2021-44228` (Log4Shell)

O **Log4Shell** (`CVE-2021-44228`), falha crítica na biblioteca Java **Apache Log4j2**, ilustra bem o mapeamento N:N:

- Está associado ao **`CWE-20`** (*Improper Input Validation* — validação inadequada de entrada nos dados registrados em log);
- Dependendo da camada técnica analisada no encadeamento do ataque (resolução JNDI/LDAP e avaliação de expressões), também se relaciona a fraquezas como **`CWE-502`** (*Deserialization of Untrusted Data*), **`CWE-917`** (*Expression Language Injection*) e **`CWE-400`** (*Uncontrolled Resource Consumption*).

Por outro lado, o próprio **`CWE-20`** está vinculado a milhares de outros CVEs em produtos completamente distintos do Log4j2.

## Como ferramentas de AppSec usam CWE × CVE

No dia a dia do Security Engineer, cada categoria de ferramenta fala predominantemente uma dessas "línguas" — e entender isso evita confusão na triagem:

| Ferramenta / Fonte | Reporta principalmente | Por quê? |
|---|---|---|
| **SAST** (análise estática) | **CWE** | Analisa código-fonte proprietário da aplicação, que não possui CVE público; aponta o padrão de fraqueza (ex.: `CWE-89`, `CWE-79`) |
| **DAST / IAST** (dinâmico / interativo) | **CWE** | Testa o comportamento da aplicação em execução e classifica o tipo de falha encontrada pela categoria da fraqueza |
| **SCA / Container Scan** (dependências e imagens) | **CVE** (+ CWE associado) | Compara bibliotecas e pacotes de terceiros contra bases públicas (NVD, GitHub Advisory) para alertar versões afetadas por CVEs conhecidos |
| **Gestão de Vulnerabilidades** (ex.: DefectDojo) | **CVE + CWE** | Consolida achados de múltiplos scanners: usa **CVE** para rastrear patches de terceiros e **CWE** para medir quais erros o time mais repete |

## Atuação prática na triagem

<Tabs>
  <TabItem value="cwe" label="Achado de CWE (código próprio)" default>

Quando o **SAST** ou **DAST** aponta um `CWE-89` em um endpoint interno:

1. **Não procure um CVE** — código interno não recebe CVE público.
2. **Consulte a definição do CWE** para entender a causa raiz e as mitigações recomendadas (ex.: queries parametrizadas).
3. **Corrija o padrão na base de código** e verifique se o mesmo erro se repete em outros módulos.
4. **Previna reincidência** com regra de linter, teste automatizado ou ajuste de preset no SAST.

  </TabItem>
  <TabItem value="cve" label="Achado de CVE (dependência de terceiro)">

Quando o **SCA** aponta um `CVE-2021-44228` em uma biblioteca de terceiros:

1. **Verifique aplicabilidade real**: a versão vulnerável está em uso em runtime ou apenas como dependência transitiva não alcançável?
2. **Aplique o patch ou upgrade** para a versão corrigida indicada no advisory oficial.
3. **Aplique mitigação temporária** (ex.: regra de WAF ou flag de configuração) se o upgrade imediato não for possível.
4. **Estude o CWE associado** (`CWE-20`, `CWE-917`) para evitar padrões semelhantes em integrações próprias.

  </TabItem>
</Tabs>

:::tip Regra prática para o dia a dia
- Use **CVE** para **responder rápido** a falhas conhecidas em componentes de terceiros (atualizar, isolar, mitigar).
- Use **CWE** para **evoluir a engenharia** — treinar o time, ajustar guardrails no CI/CD e eliminar classes inteiras de bugs no código próprio.
:::

## O que anotar depois

- [ ] Escolher um CVE recente de uma biblioteca usada na sua stack, abrir o registro no [NVD](https://nvd.nist.gov/) e listar todos os CWEs associados
- [ ] Verificar no relatório de um scanner SAST/SCA que você já utilizou onde aparecem os identificadores de CWE e de CVE
- [ ] Mapear os 3 CWEs mais recorrentes em projetos que você acompanha para propor prevenção no pipeline

## Referências oficiais

- [MITRE CWE — Common Weakness Enumeration](https://cwe.mitre.org/)
- [CWE-89 — Improper Neutralization of Special Elements used in an SQL Command](https://cwe.mitre.org/data/definitions/89.html)
- [CWE-20 — Improper Input Validation](https://cwe.mitre.org/data/definitions/20.html)
- [CVE Program — Common Vulnerabilities and Exposures](https://www.cve.org/)
- [NVD — CVE-2021-44228 (Apache Log4j2 / Log4Shell)](https://nvd.nist.gov/vuln/detail/CVE-2021-44228)
