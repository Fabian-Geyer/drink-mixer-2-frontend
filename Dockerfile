FROM node:22-slim AS build

WORKDIR /app

RUN corepack enable

# Install dependencies first so this layer is cached unless they change.
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
RUN pnpm install --frozen-lockfile

COPY . .
RUN pnpm build

FROM nginx:1.27-alpine

COPY --from=build /app/dist /usr/share/nginx/html
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY docker/config.js.template /usr/share/nginx/html/config.js.template
COPY docker/20-render-runtime-config.sh /docker-entrypoint.d/20-render-runtime-config.sh
RUN chmod +x /docker-entrypoint.d/20-render-runtime-config.sh

EXPOSE 80
