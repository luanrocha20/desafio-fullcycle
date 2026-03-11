FROM golang:1.22-alpine AS builder

WORKDIR /app

COPY main.go .

RUN go build -ldflags="-s -w" -o app main.go

FROM scratch

WORKDIR /app

COPY --from=builder /app/app .

CMD ["./app"]