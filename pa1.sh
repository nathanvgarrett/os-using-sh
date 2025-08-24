#!/bin/bash

# Script para a Prática Avaliada 1 (PA1)

echo "====================================="
echo "Iniciando a Prática Avaliada 1 (PA1)"
echo "====================================="
echo ""

# Limpeza inicial
rm -rf pa1_dados notas.txt alunos.txt

# --- Parte 1: Manipulação de arquivos e diretórios ---
echo "### Parte 1: Manipulação de arquivos e diretórios ###"
echo ""

# Tarefa 1.1
echo "--- Tarefa 1.1: Criando diretórios pa1_dados, originais e backup ---"
mkdir -p pa1_dados/originais pa1_dados/backup
echo "Diretórios criados."
echo ""
ls pa1_dados
echo ""
echo ">>> 1.1: A tela acima com a saída do comando"
read -p "Press Enter para continuar..."
echo ""

# Tarefa 1.2
echo "--- Tarefa 1.2: Criando arquivos vazios em 'originais' ---"
cd pa1_dados/originais
touch a.txt b.txt c.txt
echo "Arquivos criados. Listando o conteúdo de 'originais':"
echo ""
ls -l
echo ""
echo ">>> 1.2: A tela acima com a saída do comando 'ls -l'."
read -p "Press Enter para continuar..."
echo ""

# Tarefa 1.3
echo "--- Tarefa 1.3: Copiando a.txt e b.txt para 'backup' ---"
cp a.txt b.txt ../backup
echo "Arquivos copiados. Listando o conteúdo de 'backup':"
echo ""
ls -l ../backup
echo ""
echo ">>> 1.3: A tela acima com a saída do comando 'ls -l ../backup'."
read -p "Press Enter para continuar..."
echo ""

# Tarefa 1.4
echo "--- Tarefa 1.4: Renomeando c.txt e removendo a.txt ---"
echo "Estado ANTES das operações:"
ls -l
echo ""
echo ">>> 1.4 (Parte 1): A tela acima (ANTES do rm)."
mv c.txt copia_final.txt
rm a.txt
echo ""
echo "Estado DEPOIS das operações:"
ls -l
echo ""
echo ">>> 1.4 (Parte 2): A tela acima (DEPOIS do rm)."
cd ../.. # Volta para o diretório inicial
read -p "Press Enter para continuar..."
echo ""


# --- Parte 2: Leitura e busca de arquivos ---
echo "### Parte 2: Leitura e busca de arquivos ###"
echo ""

# Tarefa 2.1
echo "--- Tarefa 2.1: Criando e exibindo notas.txt ---"
# Usando 'cat' com Here Document para criar o arquivo facilmente
cat > notas.txt << EOF
João Guimarães Rosa: 7.2
Ariano Suassuna: 6.0
Carlos Drummond de Andrade: 8.8
Jorge Amado: 5.5
Machado de Assis: 10.0
EOF
echo "Arquivo notas.txt criado. Exibindo conteúdo:"
echo ""
cat notas.txt
echo ""
echo ">>> 2.1: A tela acima com a saída do 'cat notas.txt'."
read -p "Press Enter para continuar..."
echo ""

# Tarefa 2.2
echo "--- Tarefa 2.2: Exibindo 3 primeiras e 2 últimas linhas ---"
echo "As 3 primeiras linhas:"
head -n 3 notas.txt
echo ""
echo "As 2 últimas linhas:"
tail -n 2 notas.txt
echo ""
echo ">>> 2.2: A tela acima mostrando a saída de ambos os comandos."
read -p "Press Enter para continuar..."
echo ""

# Tarefa 2.3
echo "--- Tarefa 2.3: Filtrando notas maiores que 7 ---"
# O comando awk é ideal para comparações numéricas por colunas.
# '$NF' se refere à última coluna (a nota).
echo "Linhas com notas maiores que 7:"
awk '$NF > 7' notas.txt
echo ""
echo ">>> 2.3: A tela acima com o resultado do filtro."
read -p "Press Enter para continuar..."
echo ""

# Tarefa 2.4
echo "--- Tarefa 2.4: Ordenando o arquivo por nome ---"
echo "Arquivo ordenado alfabeticamente:"
sort notas.txt
echo ""
echo ">>> 2.4: A tela acima com o resultado do comando 'sort'."
read -p "Press Enter para continuar..."
echo ""

# Tarefa 2.5
echo "--- Tarefa 2.5: Criando alunos.txt e comparando com notas.txt ---"
touch alunos.txt
echo "Arquivo 'alunos.txt' criado. Verificando as diferenças com 'diff':"
diff notas.txt alunos.txt
echo ""
echo ">>> 2.5: A tela acima com a saída do comando 'diff'."
read -p "Press Enter para continuar..."
echo ""


# --- Parte 3: Edição com vim ---
echo "### Parte 3: Edição com vim ###"
echo ""

# Tarefa 3.1
echo "--- Tarefa 3.1: Inserindo nova linha no notas.txt com vim ---"
echo "Instruções:"
echo "1. Execute o comando: vim notas.txt"
echo "2. Vá para a última linha (Press 'G')."
echo "3. Press 'o' para entrar no modo de inserção em uma nova linha."
echo "4. Digite: Graciliano Ramos: 7.8"
echo "5. Press a tecla 'Esc' para sair do modo de inserção."
echo "6. Digite ':wq' e Press Enter para salvar e sair."
echo ""
read -p "Press Enter QUANDO TIVER CONCLUÍDO a edição no vim..."
echo ""
echo "Exibindo o arquivo modificado para a captura de tela:"
cat notas.txt
echo ""
echo ">>> 3.1: A tela acima mostrando a nova linha no arquivo."
read -p "Press Enter para continuar..."
echo ""

# Tarefa 3.2
echo "--- Tarefa 3.2: Adicionando comentário no início do arquivo com vim ---"
echo "Instruções:"
echo "1. Execute o comando: vim notas.txt"
echo "2. Vá para o início do arquivo (Press 'gg')."
echo "3. Press 'O' (letra O maiúscula) para inserir uma linha acima da primeira e entrar no modo de inserção."
echo "4. Digite: # Arquivo de notas da turma."
echo "5. Press 'Esc' para sair do modo de inserção."
echo "6. Digite ':wq' e Press Enter para salvar e sair."
echo ""
echo ">>> 3.2: A para esta tarefa é a entrega do arquivo 'notas.txt' modificado."
read -p "Press Enter para finalizar o script."
echo ""

echo "========================================================"
echo "Prática Avaliada 1 (PA1) concluída!"
echo "========================================================"