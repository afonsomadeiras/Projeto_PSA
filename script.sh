#!/usr/bin/bash
echo "Script a funcionar"

# exemplo de um comando para verificar as portas abertas
netstat -tulnp | grep -E :[0-9]+

echo "Informacoes do Servidor"

servidor=$HOSTNAME
utilizador=$USER
data=$(data +%Y-%m-%d)
kernel=$(uname -r)
