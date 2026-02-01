

pipeline {
    agent any

    environment {
        IMAGE_NAME   = "ball3-app"
        COMPOSE_PROD = "docker-compose-prod.yml"
        ENV_FILE     = ".env.prod"

        DB_HOST = "ball3.ch4csu6s8zqj.ap-northeast-2.rds.amazonaws.com"
        DB_PORT = "5432"
        DB_NAME = "ball3"

        DB_USERNAME         = credentials('DB_USERNAME')
        DB_PASSWORD         = credentials('DB_PASSWORD')
        GMS_KEY             = credentials('GMS_KEY')
        NAVER_CLIENT_ID     = credentials('NAVER_CLIENT_ID')
        NAVER_CLIENT_SECRET = credentials('NAVER_CLIENT_SECRET')
        TOSS_SECRET_KEY     = credentials('TOSS_SECRET_KEY')

        MATTERMOST_WEBHOOK  = credentials('MATTERMOST_WEBHOOK')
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
                        echo "backend 변경 없음 → 빌드/배포 스킵"
                        return
                    }
                }
            }
        }

        stage('Fix mvnw permission') {
            steps {
                dir('backend') {
                    sh 'chmod +x mvnw'
                }
            }
        }


        stage('Build Backend (Maven)') {
           steps {
                  dir('backend') {
                    sh './mvnw clean package -DskipTests'
                  }
               }
        }


        stage('Docker Build (Jar 포함)') {
            steps {
                dir('backend') {
                    sh "docker build -t ${IMAGE_NAME}:latest ."
                }
            }
        }

        stage('Generate env file') {
            steps {
                sh """
                  cat > ${ENV_FILE} << 'EOF'
SPRING_PROFILES_ACTIVE=prod

DB_HOST=${DB_HOST}
DB_PORT=${DB_PORT}
DB_NAME=${DB_NAME}
DB_USERNAME=${DB_USERNAME}
DB_PASSWORD=${DB_PASSWORD}

GMS_KEY=${GMS_KEY}
NAVER_CLIENT_ID=${NAVER_CLIENT_ID}
NAVER_CLIENT_SECRET=${NAVER_CLIENT_SECRET}
TOSS_SECRET_KEY=${TOSS_SECRET_KEY}
EOF
                """
            }
        }

        stage('Deploy (App only)') {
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

        always {
            sh "rm -f ${ENV_FILE} || true"
        }
    }
}

