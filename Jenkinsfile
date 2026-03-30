pipeline {
    agent any
    environment {
        DOCKER_IMAGE = 'username/repository'  // Replace with your Docker Hub repository
        DOCKER_TAG = 'latest'
        K8S_DEPLOYMENT_FILE = 'k8s/deployment.yaml'  // Path to your Kubernetes deployment YAML file
    }

    
    stages {
        stage('Checkout') {
            steps {
                    git branch: '${GIT_BRANCH}',
                    url: 'https://github.com/MohamedMagdy840/hello-lab.git',
                    credentialsId: 'github-token'

            }
        }
        stage('Run Hello World') {
            steps {
                script {
                    sh'''
                    chmod +x hello.sh
                    ./hello.sh
                    '''     
                }
            }
        }
        stage('Build and run') {
            steps {
                script {
                    sh'''
                    docker build -t ${DOCKER_IMAGE}:${DOCKER_TAG} .
                    '''     
                }
            }
        }
    }
}
