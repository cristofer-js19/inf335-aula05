pipeline {
    agent any

    stages {
        stage('Build Docker Image') {
            steps {
                echo 'Iniciando a construção da imagem Docker da aplicação...'
                sh 'docker build -t hello-unicamp-app:latest .'
            }
        }

        stage('Run Application Container') {
            steps {
                echo 'Executando o container para verificar o output...'
                sh 'docker run --rm hello-unicamp-app:latest'
            }
        }
    }

    post {
        always {
            echo 'Pipeline finalizado.'
            sh 'docker image prune -f'
        }
    }
}