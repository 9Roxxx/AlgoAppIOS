# 🌐 Инструкция по облачной сборке iOS приложения

## 📋 Содержание

1. [Codemagic (Рекомендуется)](#codemagic)
2. [GitHub Actions](#github-actions)
3. [Bitrise](#bitrise)
4. [Подготовка проекта](#подготовка)

---

## 🎯 Что нужно перед началом

### 1. Apple Developer аккаунт
- **Обязательно:** Зарегистрируйтесь на https://developer.apple.com
- **Стоимость:** $99/год (для публикации в App Store)
- **Для тестов:** Можно использовать бесплатный аккаунт (ограничения)

### 2. Git репозиторий
- Создайте репозиторий на GitHub/GitLab/Bitbucket
- Загрузите код проекта

### 3. Bundle Identifier
- Уникальный ID приложения, например: `com.algoritmika.astrocoins`
- Создается в Apple Developer Portal

---

## 🚀 Вариант 1: Codemagic (ЛУЧШИЙ) ⭐

### Почему Codemagic?
- ✅ **Бесплатно:** 500 минут сборки/месяц
- ✅ **Просто:** Автоматическая настройка Flutter
- ✅ **Быстро:** Mac M1 машины
- ✅ **Удобно:** GUI для настройки

### Шаг 1: Регистрация

1. Перейдите на https://codemagic.io
2. Нажмите **Sign up for free**
3. Войдите через GitHub/GitLab/Bitbucket

### Шаг 2: Добавление проекта

1. Нажмите **Add application**
2. Выберите Git провайдера (GitHub)
3. Выберите репозиторий `AlgoAppIOS`
4. Нажмите **Finish: Add application**

### Шаг 3: Настройка iOS сборки

#### Автоматическая настройка (проще):

1. Выберите **iOS App**
2. Кликните **Set up build configuration**
3. Выберите:
   - Flutter version: **Stable**
   - Build mode: **Release**
4. Нажмите **Start new build**

#### Ручная настройка (больше контроля):

1. Перейдите в **Settings** → **Workflow Editor**
2. Переключитесь на **codemagic.yaml**
3. Вставьте содержимое файла `codemagic.yaml` из проекта
4. Сохраните

### Шаг 4: Настройка Code Signing

#### Вариант А: Автоматическое подписание (проще)

1. В Codemagic перейдите в **App settings** → **Code signing identities**
2. Нажмите **iOS code signing**
3. Войдите в Apple Developer аккаунт
4. Codemagic автоматически создаст сертификаты

#### Вариант Б: Ручное подписание

1. **Создайте App Store Connect API ключ:**
   - Зайдите в https://appstoreconnect.apple.com
   - Users and Access → Keys → App Store Connect API
   - Нажмите **+** (создать ключ)
   - Скачайте файл `.p8`
   - Запишите **Key ID** и **Issuer ID**

2. **Добавьте в Codemagic:**
   - App settings → Environment variables
   - Добавьте:
     ```
     APP_STORE_CONNECT_ISSUER_ID = [Ваш Issuer ID]
     APP_STORE_CONNECT_KEY_IDENTIFIER = [Ваш Key ID]
     APP_STORE_CONNECT_PRIVATE_KEY = [Содержимое .p8 файла]
     ```
   - Отметьте **Secure** для каждой переменной

### Шаг 5: Настройка Bundle ID

1. Откройте в Codemagic: **App settings** → **iOS**
2. Установите **Bundle identifier**: `com.algoritmika.astrocoins`
3. Или измените в проекте: `ios/Runner.xcodeproj/project.pbxproj`

### Шаг 6: Запуск сборки

1. Вернитесь в **Builds**
2. Нажмите **Start new build**
3. Выберите **Branch**: main/master
4. Нажмите **Start build**

### Шаг 7: Скачать IPA

1. Дождитесь завершения сборки (~10-15 минут)
2. Откройте завершенную сборку
3. В разделе **Artifacts** скачайте `app.ipa`

### 🎉 Готово! У вас есть IPA файл!

---

## 🔧 Вариант 2: GitHub Actions

### Преимущества:
- ✅ Бесплатно для публичных репозиториев
- ✅ Интеграция с GitHub
- ✅ Автоматические сборки при push

### Шаг 1: Подготовка

Файл `.github/workflows/ios-build.yml` уже создан в проекте!

### Шаг 2: Настройка Secrets

1. Откройте репозиторий на GitHub
2. Settings → Secrets and variables → Actions
3. Нажмите **New repository secret**

Добавьте секреты (для полной сборки с подписью):
- `MATCH_PASSWORD` - пароль для сертификатов
- `FASTLANE_PASSWORD` - пароль Apple ID

### Шаг 3: Запуск сборки

1. **Автоматически:** Сборка запустится при каждом push в main
2. **Вручную:** 
   - Actions → iOS Build
   - Run workflow → Run

### Шаг 4: Скачать IPA

1. Откройте завершенную сборку в **Actions**
2. Скачайте **ios-build** artifact
3. Распакуйте ZIP файл

### ⚠️ Важно:
- Без настройки сертификатов соберется только без подписи
- Для установки на iPhone нужна подпись
- Проще использовать Codemagic для начала

---

## 🎨 Вариант 3: Bitrise

### Шаг 1: Регистрация

1. Перейдите на https://bitrise.io
2. Sign up бесплатно
3. Подключите GitHub

### Шаг 2: Добавление приложения

1. Add new app
2. Выберите репозиторий
3. Bitrise автоматически определит Flutter проект

### Шаг 3: Настройка Workflow

1. Выберите **iOS** платформу
2. Bitrise создаст workflow автоматически
3. Добавьте шаги:
   - **Flutter Install**
   - **Flutter Build iOS**
   - **Xcode Archive**

### Шаг 4: Code Signing

1. Workflow → Code Signing
2. Загрузите сертификаты или используйте автоматическое управление

### Шаг 5: Сборка

1. Start/Schedule Build
2. Выберите branch
3. Дождитесь завершения
4. Скачайте IPA из Artifacts

---

## 📱 Подготовка проекта

### 1. Настройка Bundle ID

Откройте `ios/Runner.xcodeproj/project.pbxproj` и найдите:
```xml
PRODUCT_BUNDLE_IDENTIFIER = com.algoritmika.astrocoins;
```

Или используйте команду:
```bash
# Установите новый Bundle ID
sed -i '' 's/com.example.astrocoinsApp/com.algoritmika.astrocoins/g' ios/Runner.xcodeproj/project.pbxproj
```

### 2. Настройка версии

В файле `pubspec.yaml`:
```yaml
version: 1.0.0+1
```

### 3. Настройка Display Name

В `ios/Runner/Info.plist`:
```xml
<key>CFBundleDisplayName</key>
<string>Астрокоины</string>
```

### 4. Git репозиторий

Если еще не создан:
```bash
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/ваш-username/AlgoAppIOS.git
git push -u origin main
```

---

## 🎯 Рекомендуемый путь для новичков

### Шаг 1: Зарегистрируйте Apple Developer
- https://developer.apple.com
- $99/год (можно начать с бесплатного для тестов)

### Шаг 2: Создайте GitHub репозиторий
```bash
git init
git add .
git commit -m "Flutter iOS app"
git branch -M main
git remote add origin <ваш-репозиторий>
git push -u origin main
```

### Шаг 3: Используйте Codemagic
1. Регистрация на codemagic.io (через GitHub)
2. Добавить приложение (1 клик)
3. Автоматическая настройка (1 клик)
4. Запустить сборку (1 клик)

### Шаг 4: Скачать IPA
- Дождитесь ~10-15 минут
- Скачайте готовый IPA файл
- Установите на iPhone через Xcode или TestFlight

---

## 📥 Установка IPA на iPhone

### Вариант 1: Через TestFlight (рекомендуется)
1. Загрузите IPA в App Store Connect
2. Пригласите себя как тестера
3. Установите через приложение TestFlight

### Вариант 2: Через Xcode (требует Mac)
1. Подключите iPhone к Mac
2. Откройте Xcode → Window → Devices and Simulators
3. Перетащите IPA файл на устройство

### Вариант 3: Через Diawi (быстро, для тестов)
1. Загрузите IPA на https://www.diawi.com
2. Получите ссылку
3. Откройте ссылку на iPhone в Safari
4. Установите (требуется добавить в доверенные в Settings)

---

## ❓ FAQ - Частые вопросы

### Q: Нужно ли платить за Apple Developer?
**A:** Для публикации в App Store - да ($99/год). Для тестов на своем устройстве можно использовать бесплатный аккаунт.

### Q: Сколько времени занимает сборка?
**A:** ~10-15 минут на Codemagic, ~15-20 минут на GitHub Actions.

### Q: Можно ли собрать бесплатно?
**A:** Да! Все три сервиса имеют бесплатные планы.

### Q: Что делать если сборка упала?
**A:** Проверьте логи сборки. Часто проблемы с:
- Bundle ID (неправильный формат)
- Сертификаты (не настроены)
- Flutter версия (обновите)

### Q: Как установить IPA на iPhone без Mac?
**A:** Используйте TestFlight или Diawi (см. раздел выше).

---

## 🎉 Итого

### Лучший вариант для вас:

**Codemagic:** ⭐
- ✅ Проще всего
- ✅ GUI интерфейс
- ✅ Автоматическая настройка
- ✅ 500 минут бесплатно

**Следующие шаги:**
1. ✅ Зарегистрируйтесь на codemagic.io
2. ✅ Загрузите проект на GitHub
3. ✅ Подключите репозиторий в Codemagic
4. ✅ Запустите сборку
5. ✅ Скачайте IPA

**Время:** ~30 минут на настройку, ~15 минут на сборку

**Готово!** 🚀

---

## 📞 Поддержка

Если возникли проблемы:
- 📖 Документация Codemagic: https://docs.codemagic.io
- 💬 Flutter Discord: https://discord.gg/flutter
- 📧 Спросите меня!

Удачи с облачной сборкой! 🎉

