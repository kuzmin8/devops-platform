#!/bin/bash

set -euo pipefail
cd "$HOME/devops-platform"
NEW_TAG="${1:?Usage: ./rollback-test.sh IMAGE_TAG}"

PREVIOUS_TAG=$(sed -n 's/^IMAGE_TAG=//p' .env)

echo "Previous version: $PREVIOUS_TAG"
echo "Requested version: $NEW_TAG"

if [[ -z "$PREVIOUS_TAG" ]]; then
    echo "ERROR: Previous image tag is empty"
    exit 1
fi

deploy() {
	
  export IMAGE_TAG="$1"
  echo "Deploying image: $IMAGE_TAG"
  docker compose pull app || return 1 
  docker compose up -d --wait --wait-timeout 60 || return 1 
  curl --fail --silent --show-error --max-time 10 http://127.0.0.1:5000/health || return 1 
  echo 
  return 0 

}

if deploy "$NEW_TAG"; then
	printf 'IMAGE_TAG=%s\n' "$NEW_TAG" > .env
	echo "Deploymnet completed successfully"
else
	echo "Deployment failed"
	if deploy "$PREVIOUS_TAG"; then
		echo "Rollback completed successfully"
	else
		echo "CRITICAL: Rollback failed!"
	fi
	exit 1
fi
