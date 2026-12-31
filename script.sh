#!/usr/bin/bash
echo "Script a funcionar"

# exemplo de um comando para verificar as portas abertas
netstat -tulnp | grep -E :[0-9]+

echo "Informacoes do Servidor"

servidor=$HOSTNAME
utilizador=$USER
data=$(data +%Y-%m-%d)
kernel=$(uname -r)

echo "Nome do servidor: $servidor"
echo "Utilizador: $utilizador"
echo "Data: $data"
echo "Kernel: $kernel"
echo "Versão do Bash: $BASH_VERSION"

pasta="relatorios"

# exemplo para verificar o comando da pasta
if [ -d "$pasta" ]
then
 echo "A pasta $pasta existe"
 else
  mkdir "$pasta"
  echo "Pasta criada"
  fi
   
# verificar se a pasta foi criada
if [ -d "$pasta" ]
then
    echo "Pasta pronta a utilizar"
else
    echo "Erro ao criar a pasta"
    exit 1
fi

#como criar um ficheiro
relatorio="$pasta/relatorio_$data.md"

echo "# Auditoria rapida de servidor" > "$relatorio"
echo "" >> "$relatorio"
echo "Autores: Afonso Madeiras e Mariana Reduto" >> "$relatorio"
echo "Data: $data" >> "$relatorio"

# verifiquei que o ficheiro existe
if [ -f "$relatorio" ]
then
    echo "Relatorio criado"
else
    echo "Erro ao criar o relatorio"
    exit 1
fi

echo "" >> "$relatorio"
echo "## Informacoes do servidor" >> "$relatorio"
echo "Servidor: $servidor" >> "$relatorio"
echo "Utilizador: $utilizador" >> "$relatorio"
echo "Kernel: $kernel" >> "$relatorio"

# verificar a memoria RAM
echo "A vrerificar a memoria RAM"

memoria=$(free -h)


echo "$memoria"

# verificar se a variavel esta vazia
if [ -z "$memoria" ]
then
    echo "Nao foi possivel obter a memoria RAM"
else
    echo "Memoria RAM verificada"

# guardar o resultado no relatorio
    echo "" >> "$relatorio"
    echo "## Memoria RAM" >> "$relatorio"
    echo '```' >> "$relatorio"
    echo "$memoria" >> "$relatorio"
    echo '```' >> "$relatorio"
fi

# exemplo de como verificar o espaco em disco
echo "A verificar o espaco em disco"

disco=$(df -h)

echo "$disco"

# testar se existem resultados
if [ -z "$disco" ]
then
    echo "Erro ao verificar o disco"
else
    echo "Disco verificado"

    # guardar as informacoes
    echo "" >> "$relatorio"
    echo "## Espaco em disco" >> "$relatorio"
    echo '```' >> "$relatorio"
    echo "$disco" >> "$relatorio"
    echo '```' >> "$relatorio"
fi

# como verificar as portas abertas
echo "A verificar as portas abertas"

portas=$(netstat -tulnp | grep -E ':[0-9]+')

# verificar se existem resultados
if [ -z "$portas" ]
then
    echo "Nao foram encontradas portas"
else
    echo "$portas"

# contar as portas encontradas
    quantidade=$(echo "$portas" | wc -l)

    echo "Quantidade de entradas: $quantidade"

    # guardar os resultados
    echo "" >> "$relatorio"
    echo "## Portas abertas" >> "$relatorio"
    echo '```' >> "$relatorio"
    echo "$portas" >> "$relatorio"
    echo '```' >> "$relatorio"
    echo "Quantidade de entradas: $quantidade" >> "$relatorio"
fi

count=0

# ciclo for
for file in "$pasta"/*.md
do

# verificar se o ficheiro existe
    if [ -f "$file" ]
    then
        # obter o tamanho do ficheiro
        size=$(stat -c%s "$file")

        echo "Nome: $file"
        echo "Tamanho: $size bytes"

        # aumentar o contador
        count=$((count + 1))
    fi
done

echo "Quantidade de relatorios: $count"

# ler uma resposta
resposta=""

# repetir enquanto a resposta for invalida
while [ "$resposta" != "s" ] && [ "$resposta" != "n" ]
do
    echo "Pretende visualizar o relatorio? (s/n)"
    read resposta

    if [ "$resposta" = "s" ]
    then
        cat "$relatorio"
    elif [ "$resposta" = "n" ]
    then
        echo "Relatorio guardado"
    else
        echo "Resposta invalida"
    fi
done

# mensagem final
echo "Auditoria terminada"
echo "Relatorio guardado em: $relatorio"