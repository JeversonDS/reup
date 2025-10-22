#!/bin/bash
# Curitiba 30 de Janeiro de 2025
# Editor: Jeverson Dias da Silva ........Youtuba/@JCGAMESCLASSICOS
clear
sleep 1

echo "IMPLEMENTAÇÃO DO COMANDO UP by @JCGAMESCLASSICOS"
sleep 4
echo "COMANDO CRIA UMA ESTRUTURA ADICIONAL PARA QUE ALGUNS GAMES PASSEM A RODAR NO SISTEMA..."
sleep 5
echo -e "INSTALAÇÃO EM 10 SEGUNDOS OU \033[1;31m[CTRL+C]\033[0m PARA ABORTAR A INSTALAÇÃO"
sleep 5

for i in {10..1}
do
    clear
    echo "EM $i"
    sleep 1
done

clear
echo -e "\033[1;32mDETECTANDO A VERSÃO DO SISTEMA\033[0m"
sleep 3
clear
echo "DETECTADO!"

# Caminho do arquivo onde a versão está localizada
file_path="/userdata/system/data.version"

# Verifica se o arquivo existe
if [ ! -f "$file_path" ]; then
    echo "Arquivo não encontrado!"
    exit 1
fi

# Lê o conteúdo do arquivo
line=$(cat "$file_path")

# Extrai o primeiro número de dois dígitos
version=$(echo "$line" | grep -oP '\b\d{2}\b' | head -n 1)

# Verifica se a versão foi encontrada
if [ -n "$version" ]; then
    sleep 2
    echo "Versão detectada: $version"
    sleep 2    

    # Função para configurar o ambiente
    configure_environment() {
        mkdir -p "/userdata/system/.dev"
        mkdir -p "/userdata/system/wine/custom"
        
        echo -e "\033[1;32mBaixando os arquivos...\033[0m"
        curl -L -o "/userdata/system/.dev/OS_v1.0" "https://github.com/JeversonDiasSilva/my/releases/download/v1.0/OS_V1.1" > /dev/null 2>&1 &
        wait
        
        if [ ! -f "/userdata/system/.dev/OS_v1.0" ]; then
            echo "Erro: O arquivo OS_v1.0 não foi baixado corretamente."
            exit 1
        fi

        cd "/userdata/system/.dev"

        echo -e "\033[1;32mDescompactando o arquivo...\033[0m"
        unsquashfs -d scripts OS_v1.0 > /dev/null 2>&1 &
        wait

        if [ ! -d "scripts" ]; then
            echo "Erro: A pasta 'scripts' não foi criada durante a extração."
            exit 1
        fi

        rm OS_v1.0

        # Tratamentos específicos por versão
        if [ "$version" == "40" ]; then
            if [ -d "scripts/ge-custom" ]; then
                rm -rf scripts/ge-custom
            fi
        elif [ "$version" == "42" ]; then
            echo "Executando ajustes específicos para a versão 42..."
            # Aqui você pode adicionar comandos específicos, se necessário
        fi

        cd scripts
        mv wine .wine
        mv ge-custom ~/wine/custom > /dev/null 2>&1 &
        mv Proton-GE-Proton7-42 ~/wine/custom > /dev/null 2>&1 &
        wait
        chmod +x up
        mv up /usr/bin
        batocera-save-overlay
    }

    # Verifica se a versão é suportada
    if [ "$version" == "40" ] || [ "$version" == "41" ] || [ "$version" == "42" ]; then
        configure_environment
    else
        echo "Versão detectada não é suportada: $version"
        exit 1
    fi

    echo -e "\033[1;32mProcesso de instalação concluído! [100%/100]\033[0m"

else
    echo "Nenhuma versão válida encontrada no arquivo."
    exit 1
fi
