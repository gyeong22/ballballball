pipeline {
    agent any

    environment {
        IMAGE_NAME   = "ball3-app"
        ENV_FILE     = ".env.prod"
        SHOULD_DEPLOY = "true"

        DB_HOST = credentials('DB_HOST')
        DB_PORT = "5432"
        DB_NAME = "ball3"

        DB_USERNAME         = credentials('DB_USERNAME')
        DB_PASSWORD         = credentials('DB_PASSWORD')

        NAVER_CLIENT_ID     = credentials('NAVER_CLIENT_ID')
        NAVER_CLIENT_SECRET = credentials('NAVER_CLIENT_SECRET')
        TOSS_SECRET_KEY     = credentials('TOSS_SECRET_KEY')

        MATTERMOST_WEBHOOK  = credentials('MATTERMOST_WEBHOOK')

        JWT_SECRET = credentials('JWT_SECRET')

        GMS_KEY             = credentials('GMS_KEY')
        GMS_BASE_URL = credentials('GMS_BASE_URL')


        REGION = credentials('REGION')
        AWS_ACCESS_KEY_ID = credentials('AWS_ACCESS_KEY_ID')
        AWS_SECRET_ACCESS_KEY = credentials('AWS_SECRET_ACCESS_KEY')
        AWS_S3_BUCKET = credentials('AWS_S3_BUCKET')

    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Check Backend Changes') {
            steps {
                script {
                    def changes = sh(
                        script: "git diff --name-only HEAD~1 HEAD",
                        returnStdout: true
                    ).trim()

                    if (!changes.split('\n').any { it.startsWith('backend/') }) {
                        echo "backend 변경 없음 → 전체 배포 스킵"
                        env.SHOULD_DEPLOY = "false"
                    }
                }
            }
        }

        stage('Fix mvnw permission') {
            when {
                environment name: 'SHOULD_DEPLOY', value: 'true'
            }
            steps {
                dir('backend') {
                    sh 'chmod +x mvnw'
                }
            }
        }

        stage('Build Backend (Maven)') {
            when {
                environment name: 'SHOULD_DEPLOY', value: 'true'
            }
            steps {
                dir('backend') {
                    sh './mvnw clean package -DskipTests'
                }
            }
        }

        stage('Docker Build (Jar 포함)') {
            when {
                environment name: 'SHOULD_DEPLOY', value: 'true'
            }
            steps {
                dir('backend') {
                    sh "docker build -t ${IMAGE_NAME}:latest ."
                }
            }
        }

        stage('Generate env file') {
            when {
                environment name: 'SHOULD_DEPLOY', value: 'true'
            }
            steps {
                sh """
cat > ${ENV_FILE} << 'EOF'
SPRING_PROFILES_ACTIVE=prod

DB_HOST=${DB_HOST}
DB_PORT=${DB_PORT}
DB_NAME=${DB_NAME}
DB_USERNAME=${DB_USERNAME}
DB_PASSWORD=${DB_PASSWORD}

JWT_SECRET=${JWT_SECRET}

NAVER_CLIENT_ID=${NAVER_CLIENT_ID}
NAVER_CLIENT_SECRET=${NAVER_CLIENT_SECRET}
TOSS_SECRET_KEY=${TOSS_SECRET_KEY}

GMS_KEY=${GMS_KEY}
GMS_BASE_URL=${GMS_BASE_URL}

REGION=${REGION}
AWS_ACCESS_KEY_ID=${AWS_ACCESS_KEY_ID}
AWS_SECRET_ACCESS_KEY=${AWS_SECRET_ACCESS_KEY}
AWS_S3_BUCKET=${AWS_S3_BUCKET}

MATTERMOST_WEBHOOK=${MATTERMOST_WEBHOOK}
EOF
                """
            }
        }


        stage('Deploy (App only)') {
            when {
                environment name: 'SHOULD_DEPLOY', value: 'true'
            }
            steps {
                dir('backend') {
                    sh """
docker-compose -f docker-compose-prod.yml \
  --env-file ../${ENV_FILE} \
  up -d --no-deps app
"""
                }
            }
        }


        stage('Health Check') {
            when {
                environment name: 'SHOULD_DEPLOY', value: 'true'
            }
            steps {
                sh """
echo "⏳ Waiting for application to start..."

for i in {1..10}; do
  if curl -f http://localhost:8080/actuator/health; then
    echo "✅ Health check passed"
    exit 0
  fi
  echo "⏳ Retry health check (\$i/10)..."
  sleep 5
done

echo "❌ Health check failed after retries"
docker logs ball3-app --tail=200
exit 1
        """
            }
        }





    }

    post {
        success {
            sh """
curl -X POST -H 'Content-Type: application/json' \
-d '{
  "text": "🚀 **ball3 배포 성공**\\n• 브랜치: master\\n• 빌드 번호: #${BUILD_NUMBER}"
}' \
${MATTERMOST_WEBHOOK}
"""
        }

        failure {
            sh """
curl -X POST -H 'Content-Type: application/json' \
-d '{
  "text": "❌ **ball3 배포 실패**\\n• 브랜치: master\\n• 빌드 번호: #${BUILD_NUMBER}\\n• Jenkins 콘솔 로그 확인 필요"
}' \
${MATTERMOST_WEBHOOK}
"""
        }

        always {
            sh "rm -f ${ENV_FILE} || true"
        }
    }
}
