#!/bin/bash

# 🚀 Скрипт автоматической установки Астрокоины App

echo "🎉 Начинаем установку Астрокоины Flutter App..."
echo ""

# Проверка Flutter
echo "🔍 Проверка Flutter..."
if ! command -v flutter &> /dev/null
then
    echo "❌ Flutter не установлен!"
    echo "📥 Установите Flutter с https://flutter.dev/docs/get-started/install"
    exit 1
fi
echo "✅ Flutter найден"
echo ""

# Проверка версии Flutter
echo "📊 Версия Flutter:"
flutter --version
echo ""

# Установка зависимостей Flutter
echo "📦 Установка Flutter зависимостей..."
flutter pub get
if [ $? -eq 0 ]; then
    echo "✅ Flutter зависимости установлены"
else
    echo "❌ Ошибка установки Flutter зависимостей"
    exit 1
fi
echo ""

# Установка CocoaPods (для iOS)
echo "📱 Установка iOS зависимостей..."
cd ios

# Проверка CocoaPods
if ! command -v pod &> /dev/null
then
    echo "⚠️  CocoaPods не установлен"
    echo "📥 Установка CocoaPods..."
    sudo gem install cocoapods
fi

echo "📦 Установка pods..."
pod install
if [ $? -eq 0 ]; then
    echo "✅ Pods установлены"
else
    echo "❌ Ошибка установки pods"
    cd ..
    exit 1
fi

cd ..
echo ""

# Проверка настройки
echo "🔧 Проверка настройки Flutter..."
flutter doctor
echo ""

echo "✅ Установка завершена!"
echo ""
echo "🚀 Теперь можете запустить приложение:"
echo "   flutter run"
echo ""
echo "📱 Или откройте в Xcode:"
echo "   open ios/Runner.xcworkspace"
echo ""
echo "🎉 Приятного использования!"

