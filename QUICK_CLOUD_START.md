# ⚡ Быстрый старт облачной сборки - 10 минут

## 🎯 Самый простой способ получить IPA файл

### Что нужно:
1. ✅ Apple ID (бесплатно)
2. ✅ GitHub аккаунт (бесплатно)
3. ✅ 10 минут времени

---

## 📱 Шаг за шагом

### 1️⃣ Создайте Apple ID (если нет)

Перейдите на: https://appleid.apple.com
- Нажмите "Create Your Apple ID"
- Заполните форму
- Подтвердите email

⏱️ **Время: 2 минуты**

---

### 2️⃣ Создайте GitHub репозиторий

```bash
# В папке проекта AlgoAppIOS выполните:

git init
git add .
git commit -m "Initial commit"

# Создайте репозиторий на github.com
# Потом выполните:

git remote add origin https://github.com/ВАШ-USERNAME/AlgoAppIOS.git
git branch -M main
git push -u origin main
```

**Или через GitHub Desktop:**
1. Скачайте GitHub Desktop
2. File → Add Local Repository
3. Выберите папку AlgoAppIOS
4. Publish repository

⏱️ **Время: 3 минуты**

---

### 3️⃣ Зарегистрируйтесь на Codemagic

1. **Откройте:** https://codemagic.io/signup

2. **Нажмите "Sign up with GitHub"**

3. **Разрешите доступ** к репозиториям

⏱️ **Время: 1 минута**

---

### 4️⃣ Добавьте приложение

1. **Нажмите "Add application"**

2. **Выберите:**
   - Git provider: **GitHub**
   - Repository: **AlgoAppIOS**

3. **Нажмите "Finish: Add application"**

4. **Выберите "iOS App"**

⏱️ **Время: 1 минута**

---

### 5️⃣ Настройте сборку

1. **В Codemagic откройте:** App settings → iOS

2. **Code signing:**
   - Нажмите **"Enable automatic code signing"**
   - Войдите с **Apple ID**
   - Выберите **Personal team** (бесплатно)

3. **Build configuration:**
   - Mode: **Release**
   - Build number: **1**

⏱️ **Время: 2 минуты**

---

### 6️⃣ Запустите сборку!

1. **Вернитесь в "Builds"**

2. **Нажмите "Start new build"**

3. **Выберите:**
   - Branch: **main**
   - Workflow: **iOS**

4. **Нажмите "Start build"**

5. **Ждите ~10-15 минут** ☕

⏱️ **Время ожидания: 10-15 минут**

---

### 7️⃣ Скачайте IPA файл

1. **После успешной сборки:**
   - Статус станет зеленым ✅

2. **Откройте сборку**

3. **В разделе "Artifacts":**
   - Нажмите на файл `app.ipa`
   - Скачайте на компьютер

4. **Готово!** 🎉

⏱️ **Время: 30 секунд**

---

## 📲 Установка IPA на iPhone

### Вариант 1: Через Diawi (самый простой)

1. **Откройте:** https://www.diawi.com

2. **Перетащите IPA файл** на страницу

3. **Получите ссылку**

4. **На iPhone:**
   - Откройте ссылку в Safari
   - Нажмите "Install"
   - Settings → General → VPN & Device Management
   - Доверьте профилю разработчика

### Вариант 2: Через TestFlight (требует $99/год)

1. Загрузите IPA в App Store Connect
2. Пригласите себя как тестера
3. Установите через TestFlight app

---

## ⚠️ Важные моменты

### Ограничения бесплатного аккаунта:
- ⏰ Сертификат действует **7 дней**
- 🔄 Через 7 дней нужно пересобрать
- 📱 Установка только на **зарегистрированные устройства**
- ❌ Нельзя публиковать в **App Store**

### Для полноценной публикации:
- 💰 Нужен Apple Developer ($99/год)
- 🏪 Доступ к App Store
- ♾️ Сертификаты на год
- 👥 TestFlight для тестеров

---

## 🎯 Полный процесс

```
Apple ID (бесплатно)
    ↓
GitHub репозиторий
    ↓
Codemagic (бесплатно, 500 мин/мес)
    ↓
Автоматическая сборка
    ↓
IPA файл готов!
    ↓
Установка через Diawi
```

---

## 📊 Сравнение вариантов

| Функция | Бесплатно | $99/год |
|---------|-----------|---------|
| Сборка IPA | ✅ | ✅ |
| Установка на iPhone | ✅ (7 дней) | ✅ (1 год) |
| App Store | ❌ | ✅ |
| TestFlight | ❌ | ✅ |
| Push уведомления | ❌ | ✅ |

---

## ❓ Решение проблем

### Сборка упала с ошибкой:

**"Signing for ... requires a development team"**
- Решение: Войдите с Apple ID в Codemagic
- Включите automatic code signing

**"No profiles for ... were found"**
- Решение: В Codemagic → Code signing → Generate
- Или используйте automatic signing

**"Build failed"**
- Проверьте логи сборки
- Убедитесь что Bundle ID уникальный
- Попробуйте пересобрать

### Не могу установить IPA:

**"Untrusted Enterprise Developer"**
- Settings → General → VPN & Device Management
- Доверьте профилю разработчика

**"Unable to Install"**
- Проверьте что IPA собран для вашего UDID
- Или используйте Diawi

---

## 📞 Нужна помощь?

### Документация:
- 📖 Codemagic Docs: https://docs.codemagic.io
- 🍎 Apple Developer: https://developer.apple.com/support

### Видео-туториалы:
- YouTube: "Codemagic Flutter iOS"
- YouTube: "Build iOS app without Mac"

### Сообщество:
- Flutter Discord
- StackOverflow

---

## 🎉 Итого

**Самый быстрый путь:**

1. ✅ Apple ID (2 мин)
2. ✅ GitHub repo (3 мин)
3. ✅ Codemagic (1 мин)
4. ✅ Настройка (2 мин)
5. ✅ Сборка (15 мин)
6. ✅ Скачать IPA (30 сек)

**Общее время: ~25 минут** (из них 15 минут - автоматическая сборка)

---

## 🚀 Начинайте прямо сейчас!

Следуйте шагам выше и через 25 минут у вас будет готовый IPA файл!

Удачи! 🎊

