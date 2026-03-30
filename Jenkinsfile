pipeline {
    agent any
    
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
    }
}
