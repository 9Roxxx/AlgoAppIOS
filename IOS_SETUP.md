# 📱 iOS Настройка - Астрокоины App

## 🔧 Обязательные настройки для iOS

### 1. Info.plist конфигурация

Для работы сетевых запросов на iOS нужно настроить `ios/Runner/Info.plist`.

#### Откройте файл и добавьте следующие разрешения:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <!-- Другие настройки -->
    
    <!-- Добавьте эти строки для работы с сетью -->
    <key>NSAppTransportSecurity</key>
    <dict>
        <key>NSAllowsArbitraryLoads</key>
        <false/>
        <key>NSExceptionDomains</key>
        <dict>
            <key>algoritmika25.store</key>
            <dict>
                <key>NSIncludesSubdomains</key>
                <true/>
                <key>NSTemporaryExceptionAllowsInsecureHTTPLoads</key>
                <false/>
                <key>NSTemporaryExceptionMinimumTLSVersion</key>
                <string>TLSv1.2</string>
            </dict>
        </dict>
    </dict>

    <!-- Display Name приложения -->
    <key>CFBundleDisplayName</key>
    <string>Астрокоины</string>

    <!-- Описание для разрешений (если нужны) -->
    <key>NSPhotoLibraryUsageDescription</key>
    <string>Приложению нужен доступ к фото для загрузки аватара</string>

    <key>NSCameraUsageDescription</key>
    <string>Приложению нужен доступ к камере для фото профиля</string>

</dict>
</plist>
```

### 2. Bundle Identifier

Откройте `ios/Runner.xcworkspace` в Xcode и настройте:

1. Выберите проект Runner
2. В разделе General найдите **Bundle Identifier**
3. Установите уникальный идентификатор, например:
   ```
   com.algoritmika.astrocoins
   ```

### 3. Deployment Target

Установите минимальную версию iOS:

1. В Xcode откройте Runner target
2. В General → Deployment Info
3. Установите **iOS Deployment Target: 12.0** или выше

### 4. Signing & Capabilities

Для запуска на физическом устройстве:

1. Выберите Runner target
2. Перейдите в **Signing & Capabilities**
3. Включите **Automatically manage signing**
4. Выберите свою Team

### 5. Podfile настройка

Файл `ios/Podfile` должен содержать:

```ruby
# Uncomment this line to define a global platform for your project
platform :ios, '12.0'

# CocoaPods analytics sends network stats synchronously affecting flutter build latency.
ENV['COCOAPODS_DISABLE_STATS'] = 'true'

project 'Runner', {
  'Debug' => :debug,
  'Profile' => :release,
  'Release' => :release,
}

def flutter_root
  generated_xcode_build_settings_path = File.expand_path(File.join('..', 'Flutter', 'Generated.xcconfig'), __FILE__)
  unless File.exist?(generated_xcode_build_settings_path)
    raise "#{generated_xcode_build_settings_path} must exist. If you're running pod install manually, make sure flutter pub get is executed first"
  end

  File.foreach(generated_xcode_build_settings_path) do |line|
    matches = line.match(/FLUTTER_ROOT\=(.*)/)
    return matches[1].strip if matches
  end
  raise "FLUTTER_ROOT not found in #{generated_xcode_build_settings_path}. Try deleting Generated.xcconfig, then run flutter pub get"
end

require File.expand_path(File.join('packages', 'flutter_tools', 'bin', 'podhelper'), flutter_root)

flutter_ios_podfile_setup

target 'Runner' do
  use_frameworks!
  use_modular_headers!

  flutter_install_all_ios_pods File.dirname(File.realpath(__FILE__))
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    flutter_additional_ios_build_settings(target)
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '12.0'
    end
  end
end
```

### 6. Установка Pods

После настройки запустите:

```bash
cd ios
pod install
cd ..
```

### 7. Иконка приложения (опционально)

Добавьте иконку приложения в `ios/Runner/Assets.xcassets/AppIcon.appiconset/`

Можно использовать онлайн генератор иконок:
- https://appicon.co/
- https://makeappicon.com/

### 8. Launch Screen (опционально)

Настройте стартовый экран в `ios/Runner/Assets.xcassets/LaunchImage.imageset/`

## 🚀 Запуск на iOS

### Эмулятор:

```bash
# Открыть эмулятор
open -a Simulator

# Запустить приложение
flutter run
```

### Физическое устройство:

```bash
# Подключите iPhone через USB
# Убедитесь что доверяете компьютеру на iPhone

# Посмотреть список устройств
flutter devices

# Запустить на конкретном устройстве
flutter run -d <device-id>
```

## 🔍 Отладка

### Если приложение не запускается:

1. **Очистка:**
```bash
flutter clean
cd ios
pod deintegrate
pod install
cd ..
flutter pub get
```

2. **Пересборка:**
```bash
flutter run
```

3. **Проверка настроек:**
```bash
flutter doctor -v
```

### Если ошибка с pods:

```bash
cd ios
sudo gem install cocoapods
pod repo update
pod install
cd ..
```

### Если ошибка "No Provisioning Profile":

1. Откройте Xcode
2. Выберите Runner target
3. Signing & Capabilities
4. Выберите вашу команду разработки
5. Включите "Automatically manage signing"

## 📦 Сборка для релиза

### Release build:

```bash
flutter build ios --release
```

### Archive для App Store:

1. Откройте `ios/Runner.xcworkspace` в Xcode
2. Выберите "Any iOS Device (arm64)" как target
3. Product → Archive
4. После успешного архивирования → Distribute App
5. Следуйте инструкциям для загрузки в App Store Connect

## ✅ Чеклист перед релизом

- [ ] Настроен Bundle Identifier
- [ ] Настроено App Signing
- [ ] Добавлена иконка приложения
- [ ] Настроен Launch Screen
- [ ] Info.plist корректно настроен
- [ ] Версия приложения обновлена
- [ ] Протестировано на физическом устройстве
- [ ] Screenshots сделаны для App Store
- [ ] Описание приложения готово

## 🎉 Готово!

После выполнения всех настроек приложение готово к запуску на iOS! 📱

Если возникли проблемы, проверьте логи:
```bash
flutter logs
```

