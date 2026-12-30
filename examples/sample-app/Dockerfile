FROM node:20.12-alpine

# renovate: datasource=github-releases depName=aquasecurity/trivy
ARG TRIVY_VERSION=0.58.2

WORKDIR /app
COPY package.json ./
RUN npm install --omit=dev --ignore-scripts

CMD ["node", "-e", "console.log('renovate sample app')"]
