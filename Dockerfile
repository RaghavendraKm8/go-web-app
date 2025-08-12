# Build stage
FROM golang:1.23 AS build

WORKDIR /app

# Copy go.mod and go.sum first to leverage caching
COPY go.mod ./
COPY go.sum ./

RUN go mod download

# Copy the entire source code
COPY . .

RUN go build -o main .

# Runtime stage
FROM gcr.io/distroless/base-debian12

WORKDIR /app

COPY --from=build /app/main .

EXPOSE 8080

CMD ["./main"]
