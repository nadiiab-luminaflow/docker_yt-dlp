# Наслідуємо базовий образ
FROM jauderho/yt-dlp:latest

# Додаємо додаткові програми (якщо потрібно)
RUN apk add --no-cache curl ffmpeg

# Копіюємо ваш скрипт або конфігурацію (опційно)
COPY my-script.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/my-script.sh

# Встановлюємо робочий каталог (як у базовому образі)
WORKDIR /downloads

# За потреби — змінюємо точку входу
ENTRYPOINT ["dumb-init", "yt-dlp"]
CMD ["--help"]
