# Python 3.14 slim, pinned by digest so a rebuilt upstream base (Debian
# security updates under the same tag) shows up as a change to release.
FROM python:3.14.11-slim@sha256:03d49e06b761277805c529646a538515c22d7b1e2240fc62b704b0e027a2ae2e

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
