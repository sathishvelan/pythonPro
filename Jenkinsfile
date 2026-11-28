pipeline{
  agent any
  environment {
    APP_URL='http://127.0.0.1:2002'
  }
  stages{
    stage('Checkout'){
      steps{
        echo 'Fetching Project fdrom Github'
        checkout scm
      }
    }
    stage('Install Dependencies'){
      setps{
        bat 'python -m pip install -r Requirements.txt'
      }
    }
    stage('start Flask Application'){
      steps{
        bat '''start "FlaskApp" /B python app.py'''
      }
    }

    stage('Execute API Test'){
      steps{
        bat '''python -m robot test_2.robot'''
      }
    }
  }
}
  
          
