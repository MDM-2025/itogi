FROM golang:1.19-alpine

WORKDIR /app

# Копируем модули
COPY go.mod go.sum ./

RUN go mod download

# Копируем исходный код
COPY cmd/server/ ./cmd/server/

# Собираем приложение
WORKDIR /app/cmd/server
RUN go build -o /app/main .

WORKDIR /app
EXPOSE 8080

CMD ["./main"]