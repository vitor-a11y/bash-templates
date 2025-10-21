#!/usr/bin/env bash
#==========================================
# script: template.sh
# Autor: João Vitor
# Descrição: Gera um template básico para scripts Bash
# =========================================

if [[ -z "$1" ]]; then
        echo "Uso: $0 <nome_do_arquivo>"
        exit 1
fi

NOME="$1"

# Adiciona extensão .sh se não tiver
if [[ "$NOME" != *.sh ]]; then
        NOME="${NOME}.sh"
fi

if [[ -f "$NOME" ]]; then
        echo "O arquivo '$NOME' já existe."
        read -p "Deseja sobrescrever? (S/N): " resp
        if [[ "$resp" =~ ^[nN]$ ]]; then
                  echo "Operação cancelada."
                  exit 0
                   elif [[ "$resp" =~ ^[sS]$ ]]; then
        echo  "Sobrescrevendo arquivo..."
else
        echo "Resposta inválida. Operação cancelada."
        exit 1
        fi
fi

# Criar o template básico
cat > "$NOME" <<EOF
#!/usr/bin/env bash
# ==========================================
# Script: $NOME
# Autor: João Vitor
# Data: $(date +%d/%m/%Y)
# Descrição: [Descreva aqui o que o script faz]
# ==========================================

set -e  # Encerra se ocorrer erro

# --------- VARIÁVEIS ---------
# Exemplo: ARQ="/caminho/do/arquivo"

# --------- FUNÇÕES -----------
# Exemplo:
# minha_funcao() {
#     echo "Executando função..."
# }

# --------- EXECUÇÃO ----------
# Exemplo:
# minha_funcao
EOF

# Dá permissão de execução
chmod +x "$NOME"

echo "Template criado com sucesso: $NOME"

