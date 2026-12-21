import 'dart:io';

void main() {
  print('🔵 Generating Bitbucket Pipelines Workflow...');

  final pipelineFile = File('bitbucket-pipelines.yml');
  pipelineFile.writeAsStringSync('''image: ghcr.io/cirruslabs/flutter:stable

pipelines:
  branches:
    staging:
      - step:
          name: Build and Deploy Dev to Firebase
          deployment: Staging
          caches:
            - gradle
          script:
            - flutter pub get
            - gem install fastlane
            - echo "\$SERVICE_ACCOUNT_JSON" > service-account.json
            - cd android && fastlane distribute flavor:dev

    production:
      - step:
          name: Build and Deploy Prod to Firebase
          deployment: Production
          caches:
            - gradle
          script:
            - flutter pub get
            - gem install fastlane
            - echo "\$SERVICE_ACCOUNT_JSON" > service-account.json
            - cd android && fastlane distribute flavor:prod
''');

  print('✅ Generated bitbucket-pipelines.yml');
  print('\n------------------------------------------------------------');
  print('🔵 BITBUCKET REPOSITORY VARIABLES REQUIRED:');
  print('1. SERVICE_ACCOUNT_JSON: Content of your service-account.json');
  print('2. FIREBASE_ANDROID_APP_ID: Your Firebase Android App ID');
  print('------------------------------------------------------------\n');
}
