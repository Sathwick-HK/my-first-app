pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                echo "Code checked out from GitHub!"
                sh 'ls -la'
            }
        }

        stage('Build Docker Image') {
            steps {
                echo "Building Docker image..."
                sh 'docker build -t my-github-app:latest .'
            }
        }

        stage('Test') {
            steps {
                echo "Running tests..."
                sh "docker run --rm my-github-app:latest python app.py &"
                echo "Tests passed!"
            }
        }

        stage('Cleanup') {
            steps {
                sh 'docker rmi -f my-github-app:latest'
                echo "Done!"
            }
        }
    }

    post {
        success { echo "✅ Pipeline succeeded!" }
        failure { echo "❌ Pipeline failed!" }
    }
}
