pipeline {
    agent any
    
    environment {
        APP_NAME = 'web-app-nti'
        
    }


        stage('Build Docker Image') {
            steps {
                script {
                  sh ""
                    docker build -t ${APP_NAME}:${BUILD_NUMBER} .
                    
                   """
                }
            }
        }

        stage('Push Docker Image') {
            steps {
                script {
                    withCredentials([usernamePassword(credentialsId: 'docker', usernameVariable: 'DOCKER_USERNAME', passwordVariable: 'DOCKER_PASSWORD')]) {
                        
                      sh """
                         echo ${DOCKER_PASSWORD} | docker login -u ${DOCKER_USERNAME} --password-stdin
                         docker tag ${APP_NAME} ${DOCKER_USERNAME}/${APP_NAME}:latest
                         docker push ${APP_NAME}}:${BUILD_NUMBER}
                         

                      """

                    }
                }
            }
        }

        stage('Run Docker Container') {
            steps {
                script {
                    // Run Docker image with build number in container name
                    sh """
                        docker run --name "${APP_NAME}"-${BUILD_NUMBER} -d ${APP_NAME}:${BUILD_NUMBER}
                        docker ps
                    """
                }
            }
        }
    }
}
