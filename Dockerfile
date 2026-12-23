# Single-container Dockerfile: Groove Music Bot (Node.js) + Lavalink v4 (Java 17)
FROM node:20-bookworm-slim

# Install Java 17 (required for Lavalink v4) + curl/bash + python3/build-essential (for native modules like better-sqlite3 / @napi-rs/canvas)
RUN apt-get update && apt-get install -y --no-install-recommends \
    openjdk-17-jre-headless \
    curl \
    bash \
    ca-certificates \
    python3 \
    make \
    g++ \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Download Lavalink v4 jar
RUN curl -sSL -o /app/Lavalink.jar https://github.com/lavalink-devs/Lavalink/releases/latest/download/Lavalink.jar

# Copy package files and install Node.js dependencies
COPY package*.json ./
RUN npm install --omit=dev

# Copy the rest of the project files
COPY . .

# Make start script executable
RUN chmod +x /app/start.sh

# Set default environment variables for internal Lavalink connection
ENV LAVALINK_HOSTS=127.0.0.1
ENV LAVALINK_PORTS=2333
ENV LAVALINK_PASSWORDS=youshallnotpass
ENV LAVALINK_SECURES=false
ENV LAVALINK_SERVER_PASSWORD=youshallnotpass

EXPOSE 2333

CMD ["/app/start.sh"]
