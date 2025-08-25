# Usa uma imagem base leve para servir arquivos estáticos
FROM node:18-alpine AS build

# Define o diretório de trabalho dentro do container
WORKDIR /app

# Copia os arquivos de dependência e instala
COPY package*.json ./
RUN npm install

# Copia o restante do código da aplicação
COPY . .

# Comando de build do projeto, se necessário (ex: React, Vue)
# Para um site estático como o seu, essa etapa pode não ser necessária,
# mas é uma boa prática para projetos maiores.
# RUN npm run build

# Imagem final para servir a aplicação
FROM nginx:alpine

# Copia os arquivos da aplicação estática para o diretório do Nginx
# No seu caso, o html e o js estão na raiz
COPY . /usr/share/nginx/html

# Expõe a porta que o Nginx está usando
EXPOSE 80

# O comando padrão do Nginx já inicia o servidor, então não é necessário um CMD