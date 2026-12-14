# Jenkins z lab. 7 + klient Dockera, żeby Jenkinsfile mógł używać agent { docker { ... } }
# i budować obraz z lab. 5. Demon Dockera jest na hoście (gniazdo montowane w run_jenkins.sh).
FROM jenkins/jenkins:lts
COPY --from=docker:27.3.1-cli /usr/local/bin/docker /usr/local/bin/docker
