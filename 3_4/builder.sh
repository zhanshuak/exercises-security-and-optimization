cd ~/exercises-security-and-optimization/3_4

cat << 'EOF' > builder.sh
#!/bin/sh
set -e

usage() {
  echo "Usage: $0 <github-repo> <docker-image>"
  exit 1
}

cleanup() {
  rm -rf "$TEMP_DIR"
}

if [ "$#" -ne 2 ]; then
  usage
fi

GITHUB_REPO=$1
DOCKER_IMAGE=$2
TEMP_DIR=$(mktemp -d)
GITHUB_URL="https://github.com"

trap cleanup EXIT

echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin

git clone "${GITHUB_URL}${GITHUB_REPO}.git" "$TEMP_DIR"
cd "$TEMP_DIR"

docker build -t "$DOCKER_IMAGE" .
docker push "$DOCKER_IMAGE"
EOF

chmod +x builder.sh
