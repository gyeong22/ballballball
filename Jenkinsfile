pipeline {
    agent any

    environment {
        IMAGE_NAME    = "ball3-app"
        ENV_FILE      = ".env.prod"
        SHOULD_DEPLOY = "true"

        DB_HOST = credentials('DB_HOST')
        DB_PORT = "5432"
        DB_NAME = "ball3"

        DB_USERNAME = credentials('DB_USERNAME')
        DB_PASSWORD = credentials('DB_PASSWORD')

        NAVER_CLIENT_ID     = credentials('NAVER_CLIENT_ID')
        NAVER_CLIENT_SECRET = credentials('NAVER_CLIENT_SECRET')
        TOSS_SECRET_KEY     = credentials('TOSS_SECRET_KEY')

        MATTERMOST_WEBHOOK = credentials('MATTERMOST_WEBHOOK')

        JWT_SECRET = credentials('JWT_SECRET')

        GMS_KEY      = credentials('GMS_KEY')
        GMS_BASE_URL = credentials('GMS_BASE_URL')

        REGION                    = credentials('REGION')
        AWS_ACCESS_KEY_ID         = credentials('AWS_ACCESS_KEY_ID')
        AWS_SECRET_ACCESS_KEY     = credentials('AWS_SECRET_ACCESS_KEY')
        AWS_S3_BUCKET             = credentials('AWS_S3_BUCKET')

        FIREBASE_SA               = credentials('FIREBASE_SERVICE_ACCOUNT')
        ML_SCORING_URL            = credentials('ML_SCORING_URL')
    }

    stages {
        stage('Checkout') {
            steps { checkout scm }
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
            when { environment name: 'SHOULD_DEPLOY', value: 'true' }
            steps {
                dir('backend') { sh 'chmod +x mvnw' }
            }
        }

        stage('Inject Firebase Credentials') {
            when { environment name: 'SHOULD_DEPLOY', value: 'true' }
            steps {
                dir('backend') {
                    sh '''
mkdir -p src/main/resources/firebase
printenv FIREBASE_SA > src/main/resources/firebase/service-account.json
'''
                }
            }
        }

        stage('Build Backend (Maven)') {
            when { environment name: 'SHOULD_DEPLOY', value: 'true' }
            steps {
                dir('backend') { sh './mvnw clean package -DskipTests' }
            }
        }

        stage('Docker Build (Jar 포함)') {
            when { environment name: 'SHOULD_DEPLOY', value: 'true' }
            steps {
                dir('backend') { sh "docker build -t ${IMAGE_NAME}:latest ." }
            }
        }

        stage('Generate env file') {
            when { environment name: 'SHOULD_DEPLOY', value: 'true' }
            steps {
                sh """
cat > ${ENV_FILE} << EOF
SPRING_PROFILES_ACTIVE=prod

DB_HOST=${DB_HOST}
DB_PORT=${DB_PORT}
DB_NAME=${DB_NAME}
DB_USERNAME=${DB_USERNAME}
DB_PASSWORD=${DB_PASSWORD}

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

JWT_SECRET=${JWT_SECRET}

ML_SCORING_URL=${ML_SCORING_URL}
EOF

"""
            }
        }

        stage('Ensure Docker Network') {
            when { environment name: 'SHOULD_DEPLOY', value: 'true' }
            steps {
                sh 'docker network create ball3-net || true'
            }
        }

        stage('Start Infra') {
            when { environment name: 'SHOULD_DEPLOY', value: 'true' }
            steps {
                dir('backend') {
                    sh 'docker-compose -f docker-compose-infra.yml up -d'
                }
            }
        }

        stage('Start Redis') {
            when { environment name: 'SHOULD_DEPLOY', value: 'true' }
            steps {
                dir('backend') {
                    sh """
docker-compose -f docker-compose-prod.yml \
  --env-file ../${ENV_FILE} \
  up -d --no-deps redis
"""
                }
            }
        }

        stage('Deploy App') {
            when { environment name: 'SHOULD_DEPLOY', value: 'true' }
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

//         always {
//             sh "rm -f ${ENV_FILE} || true"
//         }
    }
}
