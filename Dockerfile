FROM node:18 AS build-env

WORKDIR /app

COPY main.js .

FROM gcr.io/distroless/nodejs18-debian11

COPY --from=build-env /app /app

WORKDIR /app

CMD ["main.js"]