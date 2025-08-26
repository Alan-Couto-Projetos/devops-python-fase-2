# Dockerfile
FROM node:18-alpine AS build

# Define o diretório de trabalho dentro do container
WORKDIR /app

# Copia os arquivos de dependência e instala
COPY package*.json ./
RUN npm install

# Copia o restante do código da aplicação
COPY . .



# Imagem final para servir a aplicação
FROM nginx:alpine

# Copia os arquivos da aplicação estática para o diretório do Nginx
COPY . /usr/share/nginx/html

#  Porta que o Nginx está usa
EXPOSE 80

