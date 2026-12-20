pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build Blue and Green Images') {
            steps {
                bat '"C:/Users/SANDEEP/AppData/Local/Programs/DockerDesktop/resources/bin/docker-compose.exe" up -d --build'
            }
        }

        stage('Deploy Blue and Green') {
            steps {
                bat '"C:/Users/SANDEEP/AppData/Local/Programs/DockerDesktop/resources/bin/docker-compose.exe" up -d --build'
            }
        }

        stage('Verify Deployment') {
            steps {
                bat '"C:/Users/SANDEEP/AppData/Local/Programs/DockerDesktop/resources/bin/docker-compose.exe" ps'
                bat 'docker exec nginx-proxy nginx -t'
                bat 'docker exec nginx-proxy nginx -s reload'
            }
        }
    }
}