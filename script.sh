#!/usr/bin/bash
echo "Script a funcionar"

# exemplo de um comando para verificar as portas abertas
netstat -tulnp | grep -E :[0-9]+

# exemplo de um comando para verificar o CPU
echo "Utilizacao do CPU"
top -bn1 | head -5

echo "Memoria RAM"
free -h