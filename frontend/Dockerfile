FROM node:18-alpine
WORKDIR /app
COPY package.json server.js ./
COPY build/web ./build/web
RUN npm install --only=production
EXPOSE 8080
ENV PORT=8080
CMD ["node", "server.js"]
