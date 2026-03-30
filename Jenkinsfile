pipeline {
    agent any
    environment {
        DOCKER_IMAGE = 'username/repository'  
        DOCKER_TAG = 'latest'
    }

    stages {
        stage('Checkout') {
            steps {
                git branch: "${GIT_BRANCH}",
                    url: 'https://github.com/MohamedMagdy840/hello-lab.git',
                    credentialsId: 'github-token'
            }
        }

        stage('Run Hello World') {
            steps {
                script {
                    sh '''
                    chmod +x hello.sh
                    ./hello.sh
                    '''
                }
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    sh '''
                    docker build -t ${DOCKER_IMAGE}:${DOCKER_TAG} .
                    '''
                }
            }
        }

        stage('Run Docker Container') {
            steps {
                script {
                    sh '''
                    docker run  -d --name my-container ${DOCKER_IMAGE}:${DOCKER_TAG}
                    docker ps -a
                    '''
                }
            }
        }
    }
}
