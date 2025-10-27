pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo 'Building...'
                // Add your build commands here
                sh '''
                    echo "Performing build steps..."
                    # Example: mvn compile || npm run build
                '''
            }
        }
        
        stage('Test') {
            steps {
                echo 'Testing...'
                // Add your test commands here
                sh '''
                    echo "Running tests..."
                    # Example: mvn test || npm test
                '''
            }
        }
    }
    
    post {
        always {
            echo 'Pipeline completed.'
        }
    }
}