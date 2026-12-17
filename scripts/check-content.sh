#!/usr/bin/env bash
# check-content.sh — varre docs/, src/, static/ por conteúdo proibido.
#
# Duas fontes de detecção:
#   1. Padrões genéricos (regex) — seguros para commitar, embutidos aqui.
#   2. Wordlist sensível — NÃO commitada; lida de $PROHIBITED_TERMS
#      (lista separada por vírgula, configurada como Actions variable) ou,
#      localmente, de scripts/.prohibited-terms (gitignored, um termo por
#      linha ou separados por vírgula).
#
# Exceção auditável: uma linha contendo `denylist:allow <termo>` libera a
# ocorrência daquele termo naquela linha — ex.:
#   <!-- denylist:allow itau -->  (para citar programa público como exemplo)
# A exceção vale por linha, por termo, e fica registrada no histórico do git.
#
# O log nunca imprime o valor encontrado — apenas arquivo:linha + categoria.
# Exit 0 = limpo · Exit 1 = achados encontrados.

set -uo pipefail

TARGETS=(docs src static)
findings=0
allowed=0
no_wordlist=1

report() { printf '  [%-16s] %s\n' "$1" "$2"; }

# scan_pattern <categoria> <regex> [regex-de-exclusao]
# Marcador denylist:allow <categoria> na linha libera o achado (exceção auditável).
scan_pattern() {
  local category="$1" pattern="$2" exclude="${3:-}" hits
  local marker="denylist:allow $(printf '%s' "$category" | tr '[:upper:]' '[:lower:]')"
  hits=$(grep -rInE "$pattern" "${TARGETS[@]}" 2>/dev/null || true)
  [ -n "$exclude" ] && hits=$(printf '%s' "$hits" | grep -viE "$exclude" || true)
  [ -z "$hits" ] && return
  while IFS= read -r hit; do
    [ -z "$hit" ] && continue
    if printf '%s' "$hit" | cut -d: -f3- | grep -qiF "$marker"; then
      report "ALLOWED" "$(printf '%s' "$hit" | cut -d: -f1-2) ($marker)"
      allowed=$((allowed + 1))
    else
      report "$category" "$(printf '%s' "$hit" | cut -d: -f1-2)"
      findings=$((findings + 1))
    fi
  done <<< "$hits"
}

echo "=== Security content check ==="

# ---------- padrões genéricos (seguros para commitar) -------------------------

# e-mail real (exclui domínios de exemplo/fictícios documentados, noreply, placeholders)
scan_pattern "EMAIL" \
  '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' \
  'example|invalid|noreply|localhost|\.test\b|placeholder|seu-|sua-|juice-sh\.op|teste\.com|site-externo|allowlisted'

# CPF no formato NNN.NNN.NNN-NN
scan_pattern "CPF" \
  '[0-9]{3}\.[0-9]{3}\.[0-9]{3}-[0-9]{2}'

# segredos por formato conhecido (exclui placeholders/exemplos)
scan_pattern "SECRET-FORMAT" \
  'AKIA[0-9A-Z]{16}|ghp_[A-Za-z0-9]{30,}|gho_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{20,}|xox[bapors]-[A-Za-z0-9-]{10,}|sk_(live|test)_[A-Za-z0-9]{10,}|sk-(proj|ant)-[A-Za-z0-9_-]{10,}|eyJ[A-Za-z0-9_-]{10,}\.eyJ[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,}|-----BEGIN [A-Z ]*PRIVATE KEY-----' \
  'EXAMPLE|FAKE|\*\*\*|denylist:allow'

# IP público real (exclui ranges de documentação RFC 5737, privadas, reservadas,
# data-URIs e arquivos .svg — path data de coordenadas falso-positiva como N.N.N.N)
scan_pattern "IP" \
  '\b[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\b' \
  '\b(192\.0\.2\.|198\.51\.100\.|203\.0\.113\.|10\.|172\.(1[6-9]|2[0-9]|3[01])\.|192\.168\.|127\.|169\.254\.|0\.0\.0\.0|255\.)|data:image|\.svg:'

# hosts internos por TLD corporativo (aceita ponto final de frase/FQDN, sem casar subdomínio público)
scan_pattern "INTERNAL-HOST" \
  '[A-Za-z0-9.-]+\.(internal|corp|intranet|lan|priv|private)(\.?([^A-Za-z0-9.-]|$))'

# ---------- wordlist sensível (env ou arquivo local gitignored) ---------------

if [ -z "${PROHIBITED_TERMS:-}" ] && [ -f scripts/.prohibited-terms ]; then
  PROHIBITED_TERMS="$(tr '\n' ',' < scripts/.prohibited-terms)"
fi

if [ -n "${PROHIBITED_TERMS:-}" ]; then
  no_wordlist=0
  IFS=',' read -ra terms <<< "$PROHIBITED_TERMS"
  for term in "${terms[@]}"; do
    term="$(printf '%s' "$term" | xargs)"   # trim
    [ -z "$term" ] && continue
    while IFS= read -r hit; do
      [ -z "$hit" ] && continue
      file_line="$(printf '%s' "$hit" | cut -d: -f1-2)"
      content="$(printf '%s' "$hit" | cut -d: -f3-)"
      if printf '%s' "$content" | grep -qiF "denylist:allow" && \
         printf '%s' "$content" | grep -qiF "$term"; then
        report "ALLOWED" "$file_line (marcador denylist:allow presente)"
        allowed=$((allowed + 1))
      else
        report "WORDLIST" "$file_line"
        findings=$((findings + 1))
      fi
    done < <(grep -rIniF "$term" "${TARGETS[@]}" 2>/dev/null || true)
  done
fi

# ---------- resultado ---------------------------------------------------------

echo "==="
if [ "$no_wordlist" -eq 1 ]; then
  echo "Nota: PROHIBITED_TERMS não definido — wordlist pulada (só padrões genéricos)."
fi
if [ "$findings" -gt 0 ]; then
  echo "FALHOU: $findings achado(s), $allowed ocorrência(s) permitida(s) por marcador."
  echo "Corrija o conteúdo ou marque exceções públicas com: denylist:allow <termo>"
  exit 1
fi
echo "OK: conteúdo limpo ($allowed ocorrência(s) permitida(s) por marcador)."
exit 0
