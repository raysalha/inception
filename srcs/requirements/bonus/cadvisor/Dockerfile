FROM debian:stable

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y wget \
    && rm -rf /var/lib/apt/lists/*

RUN wget https://github.com/google/cadvisor/releases/download/v0.57.0/cadvisor-v0.57.0-linux-amd64

RUN chmod +x cadvisor-v0.57.0-linux-amd64

CMD ["./cadvisor-v0.57.0-linux-amd64"]
