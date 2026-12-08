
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
                    python3 --version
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
                    sh 'terraform init -input=false'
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

                        trap 'rm -f tfplan tfplan.json' EXIT

                        echo "Generating Terraform plan..."
                        terraform plan -input=false -no-color -out=tfplan

                        echo "Generating plan details..."
                        terraform show -json tfplan > tfplan.json

                        echo "======================================"
                        echo "TERRAFORM CHANGE SUMMARY"
                        echo "======================================"

python3 - <<'PY'
import json
import sys
from collections import Counter

with open("tfplan.json") as file:
    plan = json.load(file)

counts = Counter()

for resource in plan.get("resource_changes", []):
    actions = resource.get("change", {}).get("actions", [])

    if "create" in actions:
        counts["add"] += 1
    if "update" in actions:
        counts["change"] += 1
    if "delete" in actions:
        counts["destroy"] += 1

print(f"Resources to add:     {counts['add']}")
print(f"Resources to change:  {counts['change']}")
print(f"Resources to destroy: {counts['destroy']}")

if counts["destroy"] > 0:
    print("ERROR: Destructive changes detected!")
    print("Stopping pipeline. Manual review is required.")
    sys.exit(1)

print("Safety check passed. No resource destructions proposed.")
PY

                        echo "======================================"
                        echo "FULL TERRAFORM PLAN"
                        echo "======================================"

                        terraform show -no-color tfplan
                    '''
                }
            }
        }
    }
}
