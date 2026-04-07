FROM python:3.12-slim-bookworm

# System packages from ansible packages.yaml
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    libxml2 \
    libxml2-dev \
    ffmpeg \
    imagemagick \
    gcc \
    g++ \
    libmagic1 \
    libpcre3-dev \
    curl \
    mime-support\
 && rm -rf /var/lib/apt/lists/*

# Install uWSGI
RUN pip install --no-cache-dir uWSGI

WORKDIR /app

COPY signbank.ini /app/signbank.ini
COPY docker-entrypoint.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh

# base config in the repo loaded here
ENV DJANGO_SETTINGS_MODULE=signbank.settings.base
ENV PYTHONUNBUFFERED=1

EXPOSE 8000
ENTRYPOINT ["/docker-entrypoint.sh"]
