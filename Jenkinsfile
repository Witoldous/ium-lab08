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
            stages {
                stage('Build') {
                    steps {
                        sh 'python --version && uv --version'
                    }
                }
            }
        }
    }
}
