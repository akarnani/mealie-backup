# Python 3.14 slim, pinned by digest so a rebuilt upstream base (Debian
# security updates under the same tag) shows up as a change to release.
FROM python:3.14.10-slim@sha256:f57c4c23b985d95deea5bc5249e2f9c8a512b4cc9d5d3fd31900cbd2f5f0a604

WORKDIR /app

# Ensure logs are sent to the terminal immediately
ENV PYTHONUNBUFFERED=1

COPY src/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY src/ .

# Default values for environment variables
ENV BACKUP_PATH=/backups
ENV MEALIE_URL=""
ENV MEALIE_TOKEN=""
ENV SUCCESS_URL=""

ENTRYPOINT ["python", "backup.py"]
