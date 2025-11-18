pipeline {
    agent any

    environment {
        REGISTRY = "crud_usuarios"
        IMAGE_TAG = "latest"
    }

    stages {

        stage('Checkout') {
            steps {
                echo "Clonando código..."
                checkout scm
            }
        }

        stage('Instalar dependencias') {
            steps {
                sh '''
                    pip3 install -r requirements.txt
                '''
            }
        }

        stage('Pruebas') {
            steps {
                echo "Ejecutando pruebas (si existieran)..."
                sh '''
                    python3 manage.py check
                '''
            }
        }

        stage('SonarQube') {
            steps {
                echo "Analizando con SonarQube (pendiente configuración)..."
            }
        }

        stage('Build Docker') {
            steps {
                echo "Construyendo imagen Docker..."
                sh '''
                    docker build -t crud_usuarios:latest .
                '''
            }
        }

        stage('Cargar imagen en Minikube') {
            steps {
                sh '''
                    minikube image load crud_usuarios:latest
                '''
            }
        }

        stage('Deploy Kubernetes') {
            steps {
                echo "Aplicando deployment en Kubernetes..."
                sh '''
                    kubectl apply -f deployment.yaml
                    kubectl apply -f service.yaml
                '''
            }
        }
    }
}
