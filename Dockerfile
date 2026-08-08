# Dockerfile — running the Vite dev server in mock mode.
# No backend needed: MSW serves fake API responses from src/mocks.

FROM node:20-alpine

WORKDIR /app

# Install deps first so this layer is cached unless package*.json changes
COPY package*.json ./
RUN npm ci

# Copy the rest of the source
COPY . .

# Vite's dev server default port
EXPOSE 5173

# --host is required so the server accepts connections from outside
# the container (not just from localhost inside it)
CMD ["npm", "run", "start-with-mocks", "--", "--host"]