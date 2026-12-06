FROM debian:13-slim

RUN apt update
RUN apt install -y curl
RUN curl -L https://github.com/luvit/lit/raw/master/get-lit.sh | sh
RUN mv luvit /usr/bin && mv luvi /usr/bin && mv lit /usr/bin

WORKDIR /usr/src/app
COPY . /usr/src/app

CMD ["/usr/bin/luvit", "bot.lua"]