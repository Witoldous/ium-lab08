#!/usr/bin/env bash
# Jenkins z lab. 7 (ten sam wolumen jenkins_home: konto, pluginy, joby) z dostępem do Dockera hosta.
#  -v /var/run/docker.sock  kontener Jenkinsa steruje demonem Dockera hosta (obrazy i kontenery agentów
#                           powstają obok Jenkinsa, nie w nim)
#  --group-add 0            gniazdo w Docker Desktop ma właściciela root:root (0660), więc użytkownik
#                           jenkins (uid 1000) musi należeć do grupy 0, żeby z niego korzystać
set -euo pipefail
cd "$(dirname "$0")"
docker build -t ium-jenkins:lts-docker .
docker rm -f jenkins 2>/dev/null || true
docker run -d --name jenkins --restart unless-stopped \
  -p 8080:8080 -p 50000:50000 \
  -v jenkins_home:/var/jenkins_home \
  -v /var/run/docker.sock:/var/run/docker.sock \
  --group-add 0 \
  ium-jenkins:lts-docker
