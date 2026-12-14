// Lab 8: pipeline jako kod dla projektu ML z lab. 5 (zbiór wine, StandardScaler + LogisticRegression)
pipeline {
    // Checkout i budowanie obrazu na węźle Jenkinsa (ma klienta docker i dostęp do demona hosta)
    agent any

    options {
        skipDefaultCheckout()           // checkout jako jawny, pierwszy etap pipeline'u
        timestamps()
        buildDiscarder(logRotator(numToKeepStr: '20'))
    }

    environment {
        IMAGE = 'ium-trainer:1.0'       // obraz z Dockerfile z lab. 4/5
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
                sh 'git log -1 --format="%h %s"'
            }
        }

        stage('Obraz Docker') {
            steps {
                // Dockerfile z repozytorium (lab. 5): python:3.11-slim + uv; warstwy z cache demona
                sh 'docker build -t "$IMAGE" .'
            }
        }

        // Kolejne etapy w kontenerze z obrazem z lab. 4/5, na tym samym workspace (reuseNode)
        stage('W kontenerze ium-trainer') {
            agent {
                docker {
                    image 'ium-trainer:1.0'
                    reuseNode true
                }
            }
            environment {
                // cache pakietów uv w workspace (wolumen jenkins_home): kolejne przebiegi nie
                // pobierają bibliotek ponownie; kontener działa jako uid 1000 bez katalogu domowego
                UV_CACHE_DIR = "${WORKSPACE}/.uv-cache"
                UV_NO_PROGRESS = '1'
            }
            stages {
                stage('Build') {
                    steps {
                        sh 'python --version && uv --version'
                        // wariant 2: projekt z pyproject.toml; --locked = dokładnie wersje z uv.lock,
                        // błąd, gdy uv.lock nie zgadza się z pyproject.toml
                        sh 'uv sync --locked'
                    }
                }

                // Fail fast: tani lint (sekundy) przed testami, które importują sklearn/pandas
                stage('Lint') {
                    steps {
                        sh 'uv run ruff format --check .'
                        sh 'uv run ruff check .'
                    }
                }

                stage('Test') {
                    steps {
                        // te same zależności co w Build (.venv z uv.lock); raport JUnit dla Jenkinsa
                        sh 'uv run pytest -v --junitxml=reports/junit.xml'
                    }
                    post {
                        always {
                            junit 'reports/junit.xml'
                        }
                    }
                }
            }
        }
    }
}
