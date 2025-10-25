# 📤 Инструкция по загрузке на GitHub

## 🎯 Два способа загрузки

### Способ 1: Автоматический скрипт (РЕКОМЕНДУЮ) ⭐

#### Запустите скрипт:

```powershell
.\git-setup.ps1
```

Скрипт автоматически:
1. ✅ Проверит Git
2. ✅ Настроит конфигурацию
3. ✅ Инициализирует репозиторий
4. ✅ Добавит файлы
5. ✅ Создаст коммит
6. ✅ Загрузит на GitHub

**Следуйте инструкциям на экране!**

---

### Способ 2: Вручную (если скрипт не работает)

#### Шаг 1: Настройка Git (один раз)

```powershell
# Установите ваше имя и email
git config --global user.name "Ваше Имя"
git config --global user.email "ваш@email.com"
```

#### Шаг 2: Создайте репозиторий на GitHub

1. **Откройте:** https://github.com/new

2. **Заполните:**
   - Repository name: `AlgoAppIOS`
   - Description: `Flutter iOS приложение для Астрокоины`
   - Выберите: **Public** или **Private**
   - **НЕ отмечайте:** "Add a README file" (уже есть)
   - **НЕ отмечайте:** "Add .gitignore" (уже есть)

3. **Нажмите:** Create repository

4. **Скопируйте URL** (будет показан на экране):
   ```
   https://github.com/ваш-username/AlgoAppIOS.git
   ```

#### Шаг 3: Загрузите проект

```powershell
# 1. Инициализируйте Git (если еще не сделано)
git init

# 2. Переключитесь на ветку main
git branch -M main

# 3. Добавьте все файлы
git add .

# 4. Создайте коммит
git commit -m "Initial commit: Flutter iOS app"

# 5. Добавьте удаленный репозиторий (ЗАМЕНИТЕ URL на ваш!)
git remote add origin https://github.com/ВАШ-USERNAME/AlgoAppIOS.git

# 6. Загрузите на GitHub
git push -u origin main
```

#### Шаг 4: Авторизация в GitHub

При первой загрузке Git может запросить авторизацию:

**Вариант A: Через браузер**
- Откроется окно браузера
- Войдите в GitHub
- Разрешите доступ

**Вариант B: Personal Access Token**
1. GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Generate new token (classic)
3. Выберите scopes: `repo`
4. Скопируйте токен
5. Используйте как пароль при git push

---

## ✅ Проверка загрузки

Откройте в браузере:
```
https://github.com/ВАШ-USERNAME/AlgoAppIOS
```

Должны увидеть все файлы проекта! 🎉

---

## 🌐 Следующий шаг: Codemagic

После успешной загрузки на GitHub:

### 1. Зарегистрируйтесь на Codemagic

**Откройте:** https://codemagic.io/signup

**Нажмите:** "Sign up with GitHub"

### 2. Подключите репозиторий

1. **Add application**
2. Выберите: **GitHub**
3. Выберите репозиторий: **AlgoAppIOS**
4. **Finish: Add application**

### 3. Настройте сборку

1. Выберите: **iOS App**
2. **Code signing:**
   - Enable automatic code signing
   - Войдите с Apple ID
   - Выберите Personal team (бесплатно)

3. **Build configuration:**
   - Mode: Release
   - Build number: 1

### 4. Запустите сборку

1. **Start new build**
2. Branch: **main**
3. **Start build**

### 5. Ждите ~15 минут ☕

### 6. Скачайте IPA файл! 🎉

---

## 📱 Альтернатива: GitHub Desktop

Если не любите командную строку:

### 1. Скачайте GitHub Desktop

https://desktop.github.com/

### 2. Установите и войдите в GitHub

### 3. Добавьте проект

- File → Add Local Repository
- Выберите папку: `AlgoAppIOS`

### 4. Publish repository

- Repository → Publish repository
- Name: AlgoAppIOS
- Нажмите: Publish

**Готово!** Проект на GitHub! ✅

---

## ❓ Решение проблем

### "Git не найден"

**Установите Git:**
- Windows: https://git-scm.com/download/win
- Или через: `winget install Git.Git`

### "Permission denied"

**Настройте SSH или используйте HTTPS:**
- Используйте URL: `https://github.com/...` (не `git@github.com:...`)
- Или настройте SSH ключ

### "Authentication failed"

**Создайте Personal Access Token:**
1. GitHub → Settings → Developer settings
2. Personal access tokens → Generate new token
3. Выберите `repo` scope
4. Используйте токен как пароль

### "Remote already exists"

```powershell
git remote remove origin
git remote add origin https://github.com/ВАШ-USERNAME/AlgoAppIOS.git
```

### "Nothing to commit"

Все файлы уже добавлены, просто:
```powershell
git push -u origin main
```

---

## 📊 Что загружается на GitHub

Весь проект:
- ✅ Код приложения (lib/)
- ✅ Конфигурации (pubspec.yaml, ios/)
- ✅ Документация (*.md)
- ✅ Скрипты (setup.sh, setup.ps1)
- ✅ CI/CD конфиги (codemagic.yaml, .github/)
- ❌ Зависимости (в .gitignore)

**Размер:** ~500 KB (без зависимостей)

---

## 🎯 Итоговый чеклист

- [ ] Git установлен
- [ ] Репозиторий создан на GitHub
- [ ] Проект загружен на GitHub
- [ ] Проект виден на github.com
- [ ] Зарегистрирован на Codemagic
- [ ] Репозиторий подключен в Codemagic
- [ ] Готов к запуску сборки!

---

## 🚀 Готово!

После загрузки на GitHub откройте:

📄 **`QUICK_CLOUD_START.md`** - Продолжение инструкции!

Удачи! 🎊

