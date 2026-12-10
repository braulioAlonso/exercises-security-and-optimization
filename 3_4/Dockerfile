FROM docker:latest
RUN apk add coreutils
WORKDIR /app
COPY builder.sh .
RUN chmod +x builder.sh
ENTRYPOINT ["/app/builder.sh"]