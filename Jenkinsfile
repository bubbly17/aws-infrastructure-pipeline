
pipeline {
    agent any

    options {
        timestamps()
    }

    environment {
        AWS_REGION = 'ap-south-1'
        TF_WORKING_DIR = 'application/terraform'
    }

    stages {

        stage('Check Tools') {
            steps {
                sh '''
                    echo "Checking required tools..."
                    git --version
                    terraform version
                    aws --version
                '''
            }
        }

        stage('Checkout Terraform Code') {
            steps {
                checkout scm
            }
        }

        stage('Terraform Init') {
            steps {
                dir("${TF_WORKING_DIR}") {
                    sh 'terraform init'
                }
            }
        }

        stage('Terraform Format Check') {
            steps {
                dir("${TF_WORKING_DIR}") {
                    sh 'terraform fmt -check -recursive'
                }
            }
        }

        stage('Terraform Validate') {
            steps {
                dir("${TF_WORKING_DIR}") {
                    sh 'terraform validate'
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir("${TF_WORKING_DIR}") {
                    sh '''
                        set -e

                        echo "Generating Terraform plan..."
                        terraform plan -input=false -no-color -out=tfplan

                        echo "======================================"
                        echo "FULL TERRAFORM PLAN"
                        echo "======================================"

                        terraform show -no-color tfplan

                        rm -f tfplan
                    '''
                }
            }
        }
    }
}
