FROM golang:1.27

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && update-ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /usr/src/app

COPY . .

RUN go build -o server .

ENV PORT=8080

EXPOSE 8080

CMD ["./server"]
