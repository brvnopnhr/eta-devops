FROM alpine:3.18
RUN apk add --no-cache bash curl
COPY test.sh /test.sh
RUN chmod +x /test.sh
CMD ["/test.sh"]