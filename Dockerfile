# ---- Bot er node_modules ----
FROM node:22-bookworm AS deps
WORKDIR /app
COPY package.json ./
RUN npm install --omit=dev

# ---- Final image: Node (bot) + Java (Lavalink) ----
FROM node:22-bookworm-slim
ENV LAVALINK_VERSION=4.2.2
RUN apt-get update \
 && apt-get install -y --no-install-recommends openjdk-17-jre-headless curl ca-certificates fontconfig fonts-dejavu-core fonts-noto-core \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app/lavalink
RUN curl -fL -o Lavalink.jar "https://github.com/lavalink-devs/Lavalink/releases/download/${LAVALINK_VERSION}/Lavalink.jar"
RUN curl -fL --create-dirs -o plugins/soundy-plugin-2.0.0.jar "https://github.com/lpaiu-cs/soundy-plugin/releases/download/v2.0.0/soundy-plugin-2.0.0.jar" \
 && echo "a727e0e805ea039a93332d018362423b8a425de9cd18911bc2fca57c9fac326d  plugins/soundy-plugin-2.0.0.jar" | sha256sum -c -

WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .
RUN sed -i 's/\r$//' start.sh && chmod +x start.sh
CMD ["./start.sh"]
