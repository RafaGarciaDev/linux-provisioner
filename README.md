# 🐧 Linux Provisioner

Scripts Shell para provisionamento automatizado de ambientes Linux: instalação de dependências, configuração de serviços, criação de usuários e permissões.

## 🛠️ Stack
`Shell Script` `Python 3.11` `Docker` `Linux (Ubuntu/CentOS)`

## ⚙️ Como Rodar
```bash
git clone https://github.com/RafaGarciaDev/linux-provisioner.git
cd linux-provisioner

# Provisionar ambiente
sudo bash scripts/provision.sh dev

# Verificar ambiente
bash scripts/check_env.sh

# Validar via Python
python3 src/validator.py
```

## 🧪 Testes
```bash
pytest tests/ -v
```

## 📌 Funcionalidades
- ✅ Provisionamento por ambiente (dev/staging/prod)
- ✅ Instalação automática de Docker e dependências
- ✅ Criação de usuários e permissões
- ✅ Verificação e validação do ambiente
- ✅ Log completo de provisionamento
