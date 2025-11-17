FROM node:20-alpine AS base

ENV PNPM_HOME="/pnpm"
ENV PATH="$PNPM_HOME:$PATH"
ENV NODE_ENV=production

RUN corepack enable
WORKDIR /app

# --- Dependencies layer ----------------------------------------------------
FROM base AS deps

COPY pnpm-workspace.yaml ./
COPY package.json pnpm-lock.yaml tsconfig.base.json ./

RUN mkdir -p apps/web apps/ingest-worker packages/core packages/db packages/ui

COPY apps/web/package.json apps/web/package.json
COPY apps/ingest-worker/package.json apps/ingest-worker/package.json
COPY packages/core/package.json packages/core/package.json
COPY packages/db/package.json packages/db/package.json
COPY packages/ui/package.json packages/ui/package.json

RUN pnpm install --frozen-lockfile

# --- Build layer -----------------------------------------------------------
FROM base AS build

COPY --from=deps /app/node_modules ./node_modules
COPY . .

RUN pnpm build
RUN chmod +x start.sh

# --- Runtime layer ---------------------------------------------------------
FROM base AS runner

WORKDIR /app
COPY --from=build /app /app

RUN mkdir -p .data/uploads

EXPOSE 3000
CMD ["./start.sh"]

