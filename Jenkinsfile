pipeline {
    agent any
    
    stages {

        stage('Checkout') {
            steps {
                echo 'Clonando código...'
                checkout scm
            }
        }

        stage('Build Docker') {
            steps {
                echo 'Construyendo imagen Docker...'
                sh 'docker build -t crud_usuarios:latest .'
            }
        }

        stage('Listar imágenes') {
            steps {
                sh 'docker images'
            }
        }

        stage('Cargar imagen en Minikube') {
            steps {
                echo 'Cargando imagen al Docker de Minikube...'
                sh 'eval $(minikube docker-env)'
                sh 'docker build -t crud_usuarios:latest .'
            }
        }

        stage('Deploy Kubernetes') {
            steps {
                echo 'Aplicando deployment en Kubernetes...'
                sh 'kubectl apply -f deployment.yaml'
                sh 'kubectl apply -f service.yaml'
            }
        }
    }
}
