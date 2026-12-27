// Teedy 持续集成流水线（实验七）
// 覆盖：Maven 构建 → PMD 代码检查 → 单元测试 → 测试报告 → JavaDoc 文档
pipeline {
    agent any

    tools {
        maven 'maven-3.9'
        jdk 'jdk-11'
    }

    environment {
        MAVEN_OPTS = '-Xmx1024m'
    }

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main',
                    credentialsId: 'github-teedy',
                    url: 'https://github.com/A-topos/Teedy.git'
            }
        }

        stage('Maven Build') {
            steps {
                sh 'mvn -B -pl docs-core -am -DskipTests install'
            }
        }

        stage('PMD Check') {
            steps {
                sh 'mvn -B -pl docs-core pmd:pmd -Dpmd.failOnViolation=false'
            }
            post {
                always {
                    publishHTML target: [
                        allowMissing: true,
                        reportDir: 'docs-core/target/site',
                        reportFiles: 'pmd.html',
                        reportName: 'PMD 代码检查报告'
                    ]
                }
            }
        }

        stage('Unit Test') {
            steps {
                sh 'mvn -B -pl docs-core test -Dmaven.test.failure.ignore=true'
            }
            post {
                always {
                    junit 'docs-core/target/surefire-reports/*.xml'
                }
            }
        }

        stage('Test Report') {
            steps {
                sh 'mvn -B -pl docs-core surefire-report:report-only jacoco:report'
            }
            post {
                always {
                    publishHTML target: [
                        allowMissing: true,
                        reportDir: 'docs-core/target/site',
                        reportFiles: 'surefire-report.html',
                        reportName: 'Surefire 单元测试报告'
                    ]
                    publishHTML target: [
                        allowMissing: true,
                        reportDir: 'docs-core/target/site/jacoco',
                        reportFiles: 'index.html',
                        reportName: 'JaCoCo 覆盖率报告'
                    ]
                }
            }
        }

        stage('JavaDoc') {
            steps {
                sh 'mvn -B -pl docs-core javadoc:javadoc -Dmaven.javadoc.failOnError=false'
            }
        }
    }

    post {
        success {
            archiveArtifacts artifacts: 'docs-core/target/docs-core-*.jar', fingerprint: true
            archiveArtifacts artifacts: 'docs-core/target/site/apidocs/**', allowEmptyArchive: true
        }
        always {
            echo "流水线结束：${currentBuild.currentResult}"
        }
    }
}
