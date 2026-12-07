# Mealie Backup Automation

This repository contains a simple tool and a Helm chart to automate backups of your Mealie instance.

## Features
- Triggers a backup via Mealie API.
- Downloads the backup file locally.
- Notifies a success URL (e.g. Healthchecks.io).
- Deployed as a Kubernetes CronJob.
- Durable storage via hostPath mount.

## Components
- `src/backup.py`: Python script that performs the backup operations.
- `Dockerfile`: Container image based on Python 3.14.
- `chart/mealie-backup`: Helm chart for deploying the backup job.

## Configuration (Helm Values)
| Parameter | Description | Default |
|-----------|-------------|---------|
| `mealie.url` | Your Mealie instance URL | `https://demo.mealie.io` |
| `mealie.token` | Admin API token | `""` |
| `backup.hostPath` | Path on the host node to store backups | `/opt/mealie/backups` |
| `backup.mountPath` | Path inside the container | `/backups` |
| `backup.successUrl` | URL to ping after successful backup | `""` |
| `cronSchedule` | Cron schedule for the backup | `0 2 * * *` |

## GitHub Actions
- **Lint**: Runs on every push to `main` and pull requests. Lints Python code and the Helm chart.
- **Publish**: Runs on new version tags (e.g. `v1.0.0`). Builds/pushes the Docker image and publishes the Helm chart using `chart-releaser`.
- **Auto Release**: After a dependency PR merges, releases the next patch version automatically when everything since the last `vX.Y.Z` tag is a dependency update (`Auto-Release: patch` trailer, or Dependabot/Renovate), CI/docs-only, or a merge. Otherwise it opens a `release-needed` issue.
- **Release**: Cut a release by hand from the Actions tab (patch/minor/major). It bumps the chart version, tags `vX.Y.Z` and runs Publish.

Auto Release and Release call the shared actions in [akarnani/release-actions](https://github.com/akarnani/release-actions); see [`.github/RELEASING.md`](.github/RELEASING.md).

## Deployment (Secure Method)

To keep your Mealie API token secure and out of Helm history, follow these steps:

1. **Create the Namespace**:
   ```bash
   kubectl create namespace mealie-backup
   ```

2. **Add Your Token as a Secret**:
   ```bash
   kubectl create secret generic mealie-token \
     --from-literal=token="YOUR_ADMIN_API_TOKEN" \
     -n mealie-backup
   ```

3. **Install the Chart**:
   ```bash
   helm install mealie-backup ./chart/mealie-backup \
     -n mealie-backup \
     --set mealie.url="https://mealie.yourdomain.com" \
     --set mealie.existingSecret="mealie-token" \
     --set backup.hostPath="/Users/andrew/mealie-backups"
   ```
