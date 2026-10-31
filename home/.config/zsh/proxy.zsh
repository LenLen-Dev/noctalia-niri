# proxy.zsh — terminal proxy management for FlClash.
#
# Current setup: FlClash exposes a single mixed port (HTTP + SOCKS on 7890).
# HTTP and SOCKS are still kept as separate variables so they can diverge later.

PROXY_HOST="${PROXY_HOST:-127.0.0.1}"
PROXY_HTTP_PORT="${PROXY_HTTP_PORT:-7890}"
PROXY_SOCKS_PORT="${PROXY_SOCKS_PORT:-7890}"
PROXY_NO_PROXY="${PROXY_NO_PROXY:-localhost,127.0.0.1,::1}"

# Turn the proxy on.
# all_proxy uses the HTTP URL on purpose: several tools (e.g. DSH) do not
# support SOCKS URLs and would otherwise warn and bypass the proxy.
proxy_on() {
  local http_url="http://${PROXY_HOST}:${PROXY_HTTP_PORT}"

  export http_proxy="$http_url"
  export https_proxy="$http_url"
  export all_proxy="$http_url"

  export HTTP_PROXY="$http_url"
  export HTTPS_PROXY="$http_url"
  export ALL_PROXY="$http_url"

  export no_proxy="$PROXY_NO_PROXY"
  export NO_PROXY="$PROXY_NO_PROXY"

  # Kept for tools that explicitly need a SOCKS URL.
  export PROXY_SOCKS_URL="socks5h://${PROXY_HOST}:${PROXY_SOCKS_PORT}"
}

# Turn the proxy off.
proxy_off() {
  unset http_proxy https_proxy all_proxy no_proxy
  unset HTTP_PROXY HTTPS_PROXY ALL_PROXY NO_PROXY
  unset PROXY_SOCKS_URL
}

# Show the current proxy state.
proxy_status() {
  if [[ -n ${http_proxy:-} ]]; then
    print -r -- "proxy: ON  (${http_proxy})"
  else
    print -r -- "proxy: OFF"
  fi
  print -r -- "  http_proxy : ${http_proxy:-（未设置）}"
  print -r -- "  https_proxy: ${https_proxy:-（未设置）}"
  print -r -- "  all_proxy  : ${all_proxy:-（未设置）}"
  print -r -- "  socks      : ${PROXY_SOCKS_URL:-（未设置）}"
  print -r -- "  no_proxy   : ${no_proxy:-（未设置）}"
}

# Quick connectivity test: through the proxy, then directly.
proxy_test() {
  if ! command -v curl >/dev/null 2>&1; then
    print -u2 "curl not found"
    return 1
  fi
  if [[ -z ${http_proxy:-} ]]; then
    print -u2 "proxy is OFF; run proxy_on first"
    return 1
  fi

  local url="https://www.gstatic.com/generate_204"
  local code

  code=$(curl -fsS -m 8 -o /dev/null -w '%{http_code}' -x "$http_proxy" "$url" 2>&1) || code="failed"
  print -r -- "via proxy : ${code}"

  code=$(curl -fsS -m 8 -o /dev/null -w '%{http_code}' "$url" 2>&1) || code="failed"
  print -r -- "direct    : ${code}"
}

# Use SOCKS for all_proxy (only for tools that require it; DSH warns on this).
proxy_socks_on() {
  PROXY_SOCKS_URL="socks5h://${PROXY_HOST}:${PROXY_SOCKS_PORT}"
  export all_proxy="$PROXY_SOCKS_URL"
  export ALL_PROXY="$PROXY_SOCKS_URL"
  print -r -- "all_proxy -> ${PROXY_SOCKS_URL}"
}
