---
sidebar_position: 1
title: "Configuração do Laboratório"
sidebar_label: "⚙️  Configuração do Lab"
description: Setup do ambiente local de prática — Burp Suite, OWASP ZAP, OWASP Juice Shop via Colima/Docker e ferramentas de linha de comando (nmap, nuclei, ffuf, sqlmap, semgrep, trivy, gitleaks, checkov)
---

import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';

# Configuração do Laboratório

:::note Origem do conteúdo
Notas de estudo — como o laboratório local foi montado no macOS (Apple Silicon) com Homebrew, e as configurações necessárias para usar as ferramentas OWASP (Juice Shop e ZAP) junto ao Burp Suite.
:::

## Para que serve o lab

Um **ambiente local e controlado** para praticar o que a teoria documenta: interceptar tráfego, explorar vulnerabilidades conhecidas e — mais importante — entender **como detectar e corrigir** cada falha. Tudo roda na própria máquina, sem alvo externo, sem risco legal.

```text
Browser ──► Burp Suite (proxy :8080) ──► OWASP Juice Shop (:3000)
                │                            │
                └── OWASP ZAP (alternativa)  └── container Docker via Colima
```

## Ferramentas instaladas

| Ferramenta | Papel no lab | Instalação |
|---|---|---|
| **Burp Suite Community** | Proxy de interceptação — o padrão da indústria | `brew install --cask burp-suite` |
| **OWASP ZAP** | Proxy alternativo open source — bom para comparar achados | `brew install --cask zap` |
| **OWASP Juice Shop** | Alvo de prática — app web intencionalmente vulnerável | container Docker (abaixo) |
| **Wireshark** | Análise de pacotes — ver a falha "no fio" | `brew install --cask wireshark` (pede sudo) |
| **nmap** | Recon e descoberta de portas/serviços | `brew install nmap` |
| **nuclei** | Scanner de vulnerabilidades por templates | `brew install nuclei` |
| **ffuf** | Fuzzer de rotas, parâmetros e diretórios | `brew install ffuf` |
| **sqlmap** | Automação de testes de SQL Injection | `brew install sqlmap` |
| **semgrep** | SAST — acha a falha no código-fonte | `brew install semgrep` |
| **trivy** | SCA + scan de imagem container e IaC | `brew install trivy` |
| **gitleaks** | Detecção de segredos em repositórios | `brew install gitleaks` |
| **checkov** | Análise estática de IaC | `brew install checkov` |
| **colima + docker** | Runtime Docker leve para macOS (sem Docker Desktop) | `brew install colima docker` |

:::info Requisito
O Burp Suite roda sobre Java — qualquer JDK recente (Temurin/OpenJDK) resolve. O cask do Homebrew já embute o necessário na maioria dos casos.
:::

## Alvo de prática — OWASP Juice Shop

O [Juice Shop](https://owasp.org/www-project-juice-shop/) é a aplicação vulnerável "oficial" da OWASP: um e-commerce completo com dezenas de desafios que cobrem o OWASP Top 10 inteiro, com score board próprio.

```bash
# Sobe o runtime Docker (uma vez por sessão de estudo)
colima start --cpu 2 --memory 4

# Baixa e sobe o Juice Shop na porta 3000
docker run -d --name juice-shop -p 3000:3000 bkimminich/juice-shop

# Verifica
docker ps
curl -s -o /dev/null -w "%{http_code}" http://localhost:3000   # espera: 200
```

Comandos do dia a dia:

```bash
docker stop juice-shop      # pausa o alvo
docker start juice-shop     # retoma (progresso persiste no container)
docker rm -f juice-shop     # reseta o lab do zero
colima stop                 # desliga a VM do Docker
```

:::warning Porta 3000
O Juice Shop ocupa a `localhost:3000`. Se um dev server seu (Docusaurus, React etc.) precisar da mesma porta, pare o container antes — ou mude o mapeamento para `-p 3001:3000`.
:::

## Burp Suite — configuração

1. Abra o app → **Temporary project** → **Start Burp** (a Community Edition não salva projetos em disco)
2. Aba **Proxy → Intercept** — o listener padrão é `127.0.0.1:8080`

<Tabs>
  <TabItem value="embedded" label="Chromium embutido (recomendado)" default>

Proxy → Intercept → **Open browser**. O Chromium interno já sai com proxy e certificado CA configurados — zero setup. Ideal para o lab.

  </TabItem>
  <TabItem value="firefox" label="Firefox">

1. Settings → Network Settings → **Manual proxy**: `127.0.0.1:8080` (HTTP + HTTPS)
2. Com o proxy ativo, acesse `http://burpsuite` e baixe o certificado CA
3. Settings → Privacy & Security → Certificates → **Import** → marque *"Trust this CA to identify websites"*

O Firefox tem key store próprio — não usa o Keychain do macOS.

  </TabItem>
  <TabItem value="chrome" label="Chrome / Safari">

1. Ajustes do macOS → Wi-Fi → Details → **Proxies**: `127.0.0.1:8080` (Web + Secure Web)
2. Com o proxy ativo, acesse `http://burpsuite` e baixe o `.der`
3. Arraste o certificado para o **Keychain Access** → duplo clique → Trust → **Always Trust**

  </TabItem>
</Tabs>

## OWASP ZAP — configuração

O ZAP cumpre o mesmo papel do Burp (proxy + scanner), com a vantagem de ser 100% gratuito — o scanner ativo e o spider AJAX não têm restrições de edição.

- **Quick Start** na tela inicial: cole `http://localhost:3000` e use **Automated Scan** para um baseline de achados
- **Manual Explore** abre um browser já instrumentado pelo proxy do ZAP
- Paridade com o Burp: *Requester* ≈ Repeater, *Sites/History* ≈ HTTP history, *Active Scan* ≈ Scanner (Community só tem manual)

:::warning Conflito de porta
O proxy local do ZAP também usa **8080** por padrão — a mesma do Burp. Se rodar os dois ao mesmo tempo, mude um deles: ZAP em Tools → Options → Local Proxies (ex.: `8090`), ou Burp em Proxy → Proxy settings.
:::

## Verificação do ambiente

```bash
docker ps --format '{{.Names}} {{.Status}}'      # juice-shop Up
curl -s -o /dev/null -w "%{http_code}" http://localhost:3000
nmap -p 3000 localhost                            # porta do alvo aberta
nuclei -version && sqlmap --version               # CLIs respondendo
```

## O que anotar depois

- [ ] Diferença de capacidades: Burp Community × Pro, e o que o ZAP cobre de graça
- [ ] Como o certificado CA do Burp possibilita interceptar HTTPS (MITM consensual)
- [ ] O que acontece no request quando o Intercept está ON (a requisição trava antes de sair)
- [ ] Quando faz sentido rodar ZAP e Burp ao mesmo tempo (chain de proxies)

## Referências oficiais

- [OWASP Juice Shop](https://owasp.org/www-project-juice-shop/) e [companion guide (Pwning)](https://pwning.owasp-juice.shop/)
- [OWASP ZAP — documentação](https://www.zaproxy.org/docs/)
- [PortSwigger — Burp Suite documentation](https://portswigger.net/burp/documentation)
- [Colima](https://github.com/abiosoft/colima) — runtime Docker para macOS
- [Nuclei](https://docs.projectdiscovery.io/tools/nuclei/overview) · [ffuf](https://github.com/ffuf/ffuf) · [sqlmap](https://sqlmap.org/)
- [Semgrep](https://semgrep.dev/docs/) · [Trivy](https://trivy.dev/) · [Gitleaks](https://github.com/gitleaks/gitleaks) · [Checkov](https://www.checkov.io/)
