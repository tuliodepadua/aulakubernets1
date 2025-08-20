# Dockerfile para produção - Node.js 18 Alpine
FROM node:18-alpine

# Definir diretório de trabalho
WORKDIR /app

# Copiar package.json e package-lock.json (se existir)
COPY package*.json ./

# Instalar apenas dependências de produção
RUN npm install --only=production

# Copiar código da aplicação
COPY app.js ./

# Expor porta 3000
EXPOSE 3000

# Comando para iniciar a aplicação
CMD ["node", "app.js"]
