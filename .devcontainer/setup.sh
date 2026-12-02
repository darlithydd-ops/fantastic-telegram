#!/usr/bin/env bash
set -e

# 1. Установка системных зависимостей (нужны для работы Flutter и Android SDK)
sudo apt-get update
sudo apt-get install -y curl git unzip xz-utils zip libglu1-mesa

# 2. Установка Flutter (если еще не установлен)
if [ ! -d "/home/vscode/flutter" ]; then
  git clone https://github.com/flutter/flutter.git -b stable /home/vscode/flutter
fi

# 3. Установка Android Command-Line Tools
ANDROID_SDK_ROOT="/home/vscode/android-sdk"
mkdir -p "$ANDROID_SDK_ROOT/cmdline-tools"
cd "$ANDROID_SDK_ROOT/cmdline-tools"

# Скачиваем актуальные commandlinetools для Linux
curl -o commandlinetools.zip https://google.com
unzip -q commandlinetools.zip
mv cmdline-tools latest
rm commandlinetools.zip

# 4. Принятие лицензий и установка компонентов SDK
export PATH="$PATH:$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:/home/vscode/flutter/bin"
yes | sdkmanager --licenses
sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"

# 5. Предварительная загрузка артефактов Flutter
flutter precache --android
flutter doctor
