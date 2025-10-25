# 🍎 Инструкция для сборки на Mac

## 🎯 Быстрый путь к IPA на Mac

С Mac всё намного проще - можно собрать локально!

---

## 📋 Шаг 1: Установите необходимое (10-20 минут)

### 1.1 Установите Xcode (обязательно)

1. **Откройте App Store**
2. Найдите: **Xcode**
3. Нажмите: **Get** / **Install**
4. Ждите ~10-15 минут (Xcode большой, ~12 GB)

После установки:
```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch
```

### 1.2 Установите Flutter

**Вариант A: Через Homebrew (проще)**
```bash
# Установите Homebrew (если нет)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Установите Flutter
brew install --cask flutter
```

**Вариант B: Вручную**
```bash
# Скачайте Flutter
cd ~/development
curl -O https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_3.16.0-stable.zip

# Распакуйте
unzip flutter_macos_3.16.0-stable.zip

# Добавьте в PATH
echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.zshrc
source ~/.zshrc
```

### 1.3 Проверьте настройку

```bash
flutter doctor
```

Должно показать что-то вроде:
```
[✓] Flutter (Channel stable, 3.16.0)
[✓] Xcode - develop for iOS
[!] Может не хватать CocoaPods
```

### 1.4 Установите CocoaPods

```bash
sudo gem install cocoapods
```

---

## 📋 Шаг 2: Перенесите проект на Mac

### Вариант A: Через флешку
1. Скопируйте папку `AlgoAppIOS` на флешку с Windows
2. Перенесите на Mac
3. Положите в удобное место (например, `~/Documents/`)

### Вариант B: Через GitHub (если уже загрузили)
```bash
cd ~/Documents
git clone https://github.com/ВАШ-USERNAME/AlgoAppIOS.git
cd AlgoAppIOS
```

### Вариант C: Через облако (Google Drive, iCloud)
1. Загрузите папку с Windows
2. Скачайте на Mac

---

## 📋 Шаг 3: Установите зависимости (2 минуты)

```bash
# Перейдите в папку проекта
cd ~/Documents/AlgoAppIOS

# Установите Flutter зависимости
flutter pub get

# Установите iOS pods
cd ios
pod install
cd ..
```

---

## 📋 Шаг 4: Настройте подписание в Xcode (5 минут)

### 4.1 Откройте проект в Xcode

```bash
open ios/Runner.xcworkspace
```

### 4.2 Настройте Team

1. В Xcode выберите: **Runner** (в левой панели)
2. Выберите target: **Runner**
3. Перейдите на вкладку: **Signing & Capabilities**
4. Включите: **Automatically manage signing**
5. Выберите **Team:**
   - Если есть Apple Developer ($99/год) - выберите его
   - Если нет - выберите **Personal Team** (ваш Apple ID)

### 4.3 Настройте Bundle Identifier

В том же окне:
- **Bundle Identifier:** `com.algoritmika.astrocoins`
- Или измените на свой уникальный

---

## 📋 Шаг 5: Соберите IPA (2 способа)

### Способ 1: Через командную строку (быстрее) ⭐

```bash
# Для тестирования (без подписи)
flutter build ios --release --no-codesign

# Для установки на iPhone (с подписью)
flutter build ipa --release
```

IPA файл будет здесь:
```
build/ios/ipa/astrocoins_app.ipa
```

### Способ 2: Через Xcode (больше контроля)

1. В Xcode: **Product** → **Archive**
2. Дождитесь завершения архивации
3. Откроется **Organizer**
4. Выберите архив → **Distribute App**
5. Выберите метод:
   - **Ad Hoc** - для установки на конкретные устройства
   - **Development** - для разработки
   - **App Store Connect** - для публикации
6. Следуйте мастеру
7. Сохраните IPA файл

---

## 📋 Шаг 6: Установите на iPhone (3 способа)

### Способ 1: Через Xcode (проще всего) ⭐

1. **Подключите iPhone к Mac** через кабель
2. Разблокируйте iPhone
3. На iPhone нажмите: **Trust This Computer**
4. В Xcode: выберите ваш iPhone в списке устройств
5. Нажмите: **▶️ Run** (или Cmd+R)
6. Приложение установится автоматически!

### Способ 2: Через Finder (для IPA файла)

1. Подключите iPhone к Mac
2. Откройте **Finder**
3. Выберите iPhone в боковой панели
4. Перетащите **IPA файл** на iPhone
5. Приложение установится

### Способ 3: Через Xcode Devices

1. **Window** → **Devices and Simulators**
2. Выберите ваш iPhone
3. Нажмите **+** под **Installed Apps**
4. Выберите IPA файл
5. Готово!

---

## 📋 Шаг 7: Доверьте приложению (первый запуск)

На iPhone:
1. **Settings** → **General** → **VPN & Device Management**
2. Найдите ваш профиль разработчика
3. Нажмите: **Trust "Ваше имя"**
4. Подтвердите

Теперь приложение запустится! 🎉

---

## 🚀 Быстрый старт (для опытных)

```bash
# 1. Установите зависимости
flutter pub get
cd ios && pod install && cd ..

# 2. Откройте в Xcode
open ios/Runner.xcworkspace

# 3. Настройте подписание (Signing & Capabilities)

# 4. Подключите iPhone

# 5. Запустите!
flutter run
```

Готово! ✅

---

## ⚙️ Настройки для продакшена

### Измените Bundle ID

В `ios/Runner.xcodeproj/project.pbxproj` найдите:
```
PRODUCT_BUNDLE_IDENTIFIER = com.algoritmika.astrocoins;
```

Или в Xcode:
- Runner → Signing & Capabilities → Bundle Identifier

### Измените Display Name

В `ios/Runner/Info.plist`:
```xml
<key>CFBundleDisplayName</key>
<string>Астрокоины</string>
```

### Добавьте иконку

1. Создайте иконку 1024x1024 px
2. Используйте: https://appicon.co
3. Замените в: `ios/Runner/Assets.xcassets/AppIcon.appiconset/`

---

## 🎯 Для публикации в App Store

### 1. Зарегистрируйтесь Apple Developer ($99/год)
- https://developer.apple.com/programs/

### 2. Создайте App ID
- developer.apple.com → Certificates, IDs & Profiles
- Identifiers → + → App IDs

### 3. Создайте приложение в App Store Connect
- appstoreconnect.apple.com → My Apps → +

### 4. Соберите для App Store
```bash
flutter build ipa --release
```

### 5. Загрузите через Xcode
- Xcode → Product → Archive
- Organizer → Distribute App → App Store Connect

---

## ❓ Решение проблем

### "No valid code signing"
**Решение:**
- Xcode → Signing & Capabilities
- Включите "Automatically manage signing"
- Выберите Team

### "Unable to install"
**Решение:**
- Settings → General → VPN & Device Management
- Доверьте профилю

### "Pod install failed"
**Решение:**
```bash
cd ios
pod repo update
pod install
cd ..
```

### Flutter не найден
**Решение:**
```bash
echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.zshrc
source ~/.zshrc
```

---

## 📊 Сравнение: Mac vs Облако

| Функция | Mac (локально) | Облако (Codemagic) |
|---------|----------------|---------------------|
| Скорость | ⚡ Быстрее | 🐌 ~15 мин ожидания |
| Настройка | 🛠️ Больше контроля | 🤖 Автоматическая |
| Стоимость | ✅ Бесплатно | ✅ 500 мин/мес бесплатно |
| Удобство | 💻 Нужен Mac | 🌐 Из любого места |
| Отладка | ⭐ Проще | 📝 Только логи |

---

## 🎉 Готово!

С Mac у вас полный контроль над сборкой! 🚀

**Войдите в приложение:**
- Логин: `test_student`
- Пароль: `Test123456!`

Удачи! 🌟

