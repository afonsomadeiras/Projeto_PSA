#!/usr/bin/bash
echo "Script a funcionar"

# exemplo de um comando para verificar as portas abertas
netstat -tulnp | grep -E :[0-9]+
