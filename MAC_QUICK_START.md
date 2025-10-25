# ⚡ Быстрый старт на Mac

## 🎯 От нуля до установленного приложения за 30 минут

---

## 📋 Шаг 1: Установка (15 минут)

```bash
# Проверьте есть ли Xcode
xcode-select -p

# Если нет - установите из App Store
# App Store → Xcode → Install

# Установите Flutter через Homebrew
brew install --cask flutter

# Проверьте
flutter doctor
```

---

## 📋 Шаг 2: Подготовка проекта (2 минуты)

```bash
# Перенесите папку AlgoAppIOS на Mac
# Затем:

cd ~/Documents/AlgoAppIOS

# Установите зависимости
flutter pub get

# Установите pods
cd ios
pod install
cd ..
```

---

## 📋 Шаг 3: Настройка подписания (3 минуты)

```bash
# Откройте проект в Xcode
open ios/Runner.xcworkspace
```

**В Xcode:**
1. Выберите **Runner** слева
2. **Signing & Capabilities**
3. Включите: **Automatically manage signing**
4. Выберите **Team** (ваш Apple ID)

---

## 📋 Шаг 4: Запуск (1 минута)

### Вариант A: На симуляторе (для теста)

```bash
flutter run
```

### Вариант B: На реальном iPhone ⭐

1. **Подключите iPhone** к Mac
2. **Доверьтесь** компьютеру на iPhone
3. В Xcode выберите iPhone в списке устройств
4. Нажмите: **▶️ Run**

**Готово!** Приложение установлено! 🎉

---

## 📋 Шаг 5: Доверьте приложению

На iPhone первый раз:
1. **Settings** → **General** → **VPN & Device Management**
2. Найдите свой профиль
3. **Trust**

---

## 🎊 Всё!

**Войдите:**
- Логин: `test_student`
- Пароль: `Test123456!`

---

## 🚀 Для сборки IPA файла

```bash
# Соберите IPA
flutter build ipa --release

# Файл будет здесь:
# build/ios/ipa/*.ipa
```

---

## ❓ Проблемы?

### CocoaPods ошибка:
```bash
sudo gem install cocoapods
cd ios
pod repo update
pod install
cd ..
```

### Подписание не работает:
- Xcode → Signing & Capabilities
- Automatically manage signing ✅
- Выберите Team

### Flutter команды не работают:
```bash
export PATH="$PATH:$HOME/flutter/bin"
```

---

## 📖 Подробная инструкция

См. файл: **MAC_BUILD_GUIDE.md**

---

**Время: ~20 минут до запуска приложения!** ⚡

