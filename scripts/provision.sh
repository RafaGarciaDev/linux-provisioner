#!/bin/bash
# Provisionamento automatizado de ambiente Linux
# Uso: bash provision.sh [dev|prod|staging]

set -e

ENV=${1:-dev}
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
LOG="/var/log/provision_${ENV}.log"

log() { echo "[$TIMESTAMP] $1" | tee -a "$LOG"; }

log "🚀 Iniciando provisionamento do ambiente: $ENV"

# Verificar root
if [ "$EUID" -ne 0 ]; then
  log "⚠️  Execute como root ou com sudo"
  exit 1
fi

# Atualizar sistema
log "📦 Atualizando pacotes..."
apt-get update -qq && apt-get upgrade -y -qq

# Instalar dependências base
log "🔧 Instalando dependências..."
apt-get install -y -qq python3 python3-pip curl wget git unzip

# Instalar Docker
if ! command -v docker &> /dev/null; then
  log "🐳 Instalando Docker..."
  curl -fsSL https://get.docker.com | bash
  systemctl enable docker
  systemctl start docker
else
  log "✅ Docker já instalado: $(docker --version)"
fi

# Criar usuário da aplicação
APP_USER="appuser"
if ! id "$APP_USER" &>/dev/null; then
  log "👤 Criando usuário $APP_USER..."
  useradd -m -s /bin/bash "$APP_USER"
  usermod -aG docker "$APP_USER"
fi

# Criar diretórios padrão
log "📁 Criando estrutura de diretórios..."
mkdir -p /opt/app /var/log/app /etc/app

# Configurar permissões
chown -R "$APP_USER":"$APP_USER" /opt/app /var/log/app

log "✅ Provisionamento do ambiente '$ENV' concluído!"
