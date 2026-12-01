#!/bin/sh
# Runs automatically before nginx starts (nginx's official entrypoint executes
# every script in /docker-entrypoint.d/). Renders config.js from the values
# the container was started with, so the backend URL/PIN can change without
# rebuilding the image.
set -eu

envsubst '${BACKEND_URL} ${ADMIN_PIN}' \
  < /usr/share/nginx/html/config.js.template \
  > /usr/share/nginx/html/config.js
