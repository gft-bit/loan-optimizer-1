
#!/usr/bin/env bash
# deploy.sh - Build and push Docker images locally, then optionally trigger remote deploys.
set -e
DOCKERHUB_REPO="${DOCKERHUB_REPO:-youruser/loan-optimizer}"
echo "Building backend..."
docker build -t ${DOCKERHUB_REPO}-backend:latest ./backend
echo "Building frontend..."
docker build -t ${DOCKERHUB_REPO}-frontend:latest ./frontend
echo "Pushing images..."
docker push ${DOCKERHUB_REPO}-backend:latest
docker push ${DOCKERHUB_REPO}-frontend:latest
echo "Images pushed. Now trigger your provider deploy manually or via API."
