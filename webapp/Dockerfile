# Build stage
FROM node:18-alpine as build
WORKDIR /app
COPY webapp/package.json webapp/package-lock.json* ./
RUN npm ci --silent
COPY webapp/ ./
RUN npm run build

# Production stage
FROM nginx:stable-alpine
COPY --from=build /app/build /usr/share/nginx/html
# copy a basic nginx.conf if needed (not required for simple static serve)
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
