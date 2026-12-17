FROM node:20-alpine

ENV NODE_ENV=production
WORKDIR /usr/src/app

# Dependencias de producción (bcrypt trae binarios precompilados para musl)
COPY package*.json ./
# Se verifica la instalación: npm a veces termina con código 0 sin instalar todo.
RUN npm ci --omit=dev \
    && node -e "require('express'); require('sequelize'); require('mysql2'); require('bcrypt')" \
    && npm cache clean --force

COPY --chown=node:node . .
RUN mkdir -p uploads/samples uploads/audio_cache uploads/tmp && chown -R node:node uploads

USER node
EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
  CMD wget -qO- http://127.0.0.1:3000/api/v1/health > /dev/null || exit 1

# Un proceso por contenedor. Para más capacidad se escalan contenedores
# detrás del proxy (Socket.IO ya usa el adaptador de Redis).
CMD ["node", "server.js"]
