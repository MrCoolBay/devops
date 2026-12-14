# Image de base maintenue (Debian 13) : l'ancienne python:3.9-slim-buster reposait sur une
# Debian en fin de vie, sans plus aucun correctif de sécurité.
FROM python:3.12-slim
# Correctifs de sécurité Debian publiés après la construction de l'image de base
# (sinon le scan Trivy bloque sur des vulnérabilités HIGH déjà corrigées en amont).
RUN apt-get update && apt-get upgrade -y --no-install-recommends && rm -rf /var/lib/apt/lists/*
# Rattache le package ghcr.io au dépôt (visibilité et droits hérités du dépôt).
LABEL org.opencontainers.image.source="https://github.com/MrCoolBay/devops"
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .
ARG VERSION=dev
ENV VERSION=$VERSION
EXPOSE 8080
USER 1000
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "--workers", "1", "app:creer_app()"]
