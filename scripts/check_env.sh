#!/bin/bash
# Verifica se o ambiente está provisionado corretamente

echo "🔍 Verificando ambiente..."

check() {
  if command -v $1 &>/dev/null; then
    echo "  ✅ $1: $(command -v $1)"
  else
    echo "  ❌ $1: NÃO ENCONTRADO"
  fi
}

check python3
check pip3
check docker
check git
check curl

echo ""
echo "📊 Recursos do sistema:"
echo "  CPU cores: $(nproc)"
echo "  Memória total: $(free -h | awk '/^Mem:/{print $2}')"
echo "  Disco /: $(df -h / | awk 'NR==2{print $4}') disponível"
echo "  Uptime: $(uptime -p)"
