FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
EXPOSE 5173
# --host is required so the server accepts connections from outside
# the container (not just from localhost inside it)
CMD ["npm", "run", "start-with-mocks", "--", "--host"]