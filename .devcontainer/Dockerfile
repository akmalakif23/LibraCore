FROM mcr.microsoft.com/devcontainers/base:bookworm
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends php-cli php-mysql php-mbstring mariadb-server mariadb-client && rm -rf /var/lib/apt/lists/*
