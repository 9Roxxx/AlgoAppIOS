# 🚀 Скрипт автоматической установки Астрокоины App для Windows/PowerShell

Write-Host "🎉 Начинаем установку Астрокоины Flutter App..." -ForegroundColor Green
Write-Host ""

# Проверка Flutter
Write-Host "🔍 Проверка Flutter..." -ForegroundColor Yellow
try {
    $flutterVersion = flutter --version 2>&1
    Write-Host "✅ Flutter найден" -ForegroundColor Green
    Write-Host ""
    Write-Host "📊 Версия Flutter:" -ForegroundColor Cyan
    Write-Host $flutterVersion
    Write-Host ""
}
catch {
    Write-Host "❌ Flutter не установлен!" -ForegroundColor Red
    Write-Host "📥 Установите Flutter с https://flutter.dev/docs/get-started/install" -ForegroundColor Yellow
    exit 1
}

# Установка зависимостей Flutter
Write-Host "📦 Установка Flutter зависимостей..." -ForegroundColor Yellow
flutter pub get
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Flutter зависимости установлены" -ForegroundColor Green
}
else {
    Write-Host "❌ Ошибка установки Flutter зависимостей" -ForegroundColor Red
    exit 1
}
Write-Host ""

# Установка CocoaPods (для iOS на Mac)
if ($IsMacOS) {
    Write-Host "📱 Установка iOS зависимостей..." -ForegroundColor Yellow
    Set-Location ios

    # Проверка CocoaPods
    try {
        pod --version 2>&1 | Out-Null
    }
    catch {
        Write-Host "⚠️  CocoaPods не установлен" -ForegroundColor Yellow
        Write-Host "📥 Установка CocoaPods..." -ForegroundColor Yellow
        sudo gem install cocoapods
    }

    Write-Host "📦 Установка pods..." -ForegroundColor Yellow
    pod install
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Pods установлены" -ForegroundColor Green
    }
    else {
        Write-Host "❌ Ошибка установки pods" -ForegroundColor Red
        Set-Location ..
        exit 1
    }

    Set-Location ..
    Write-Host ""
}
else {
    Write-Host "ℹ️  iOS pods установка пропущена (не macOS)" -ForegroundColor Cyan
    Write-Host ""
}

# Проверка настройки
Write-Host "🔧 Проверка настройки Flutter..." -ForegroundColor Yellow
flutter doctor
Write-Host ""

Write-Host "✅ Установка завершена!" -ForegroundColor Green
Write-Host ""
Write-Host "🚀 Теперь можете запустить приложение:" -ForegroundColor Cyan
Write-Host "   flutter run" -ForegroundColor White
Write-Host ""
if ($IsMacOS) {
    Write-Host "📱 Или откройте в Xcode:" -ForegroundColor Cyan
    Write-Host "   open ios/Runner.xcworkspace" -ForegroundColor White
    Write-Host ""
}
Write-Host "🎉 Приятного использования!" -ForegroundColor Green

