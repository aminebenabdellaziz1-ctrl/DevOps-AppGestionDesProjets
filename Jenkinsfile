pipeline {
    agent any

    triggers {
        pollSCM("H/2 * * * *")
    }

    stages {

        stage("Checkout") {
            steps {
                echo "Recuperation du projet depuis GitHub"
                checkout scm
            }
        }

        stage("Build Backend") {
            steps {
                dir("backend") {
                    echo "Compilation du Backend Spring Boot"
                    sh "mvn clean package -DskipTests"
                }
            }
        }

        stage("Livrable") {
            steps {
                echo "Archivage du fichier JAR"

                archiveArtifacts(
                    artifacts: "backend/target/*.jar",
                    fingerprint: true
                )
            }
        }

        stage("Build Docker Image") {
            steps {
                echo "Construction de l image Docker Backend..."
                dir("backend") {
                    sh "docker build -t benabdellaziz/appgestion-backend:1.0 -t benabdellaziz/appgestion-backend:latest ."
                }
            }
        }

        stage("Push Docker Hub") {
            steps {
                echo "Publication de l image sur Docker Hub..."
                sh """
                    docker push benabdellaziz/appgestion-backend:1.0
                    docker push benabdellaziz/appgestion-backend:latest
                """
            }
        }
    }

    post {
        success {
            echo "Pipeline executee avec succes! Image Docker construite et publiee sur Docker Hub."
        }

        failure {
            echo "Echec de la Pipeline!"
        }
    }
}
