# 🍎 Настройка Apple Developer Account

## 📋 Пошаговая инструкция

### Шаг 1: Регистрация Apple Developer

1. **Перейдите на:**
   ```
   https://developer.apple.com/programs/enroll/
   ```

2. **Нажмите "Start Your Enrollment"**

3. **Войдите с Apple ID** (или создайте новый)

4. **Выберите тип аккаунта:**
   - **Individual** - $99/год (для личного использования)
   - **Organization** - $99/год (для компаний)

5. **Заполните информацию:**
   - Имя/Фамилия
   - Адрес
   - Телефон
   - Email

6. **Оплатите $99/год** (кредитная карта)

7. **Дождитесь активации** (~24-48 часов)

---

### Шаг 2: Создание App ID

После активации аккаунта:

1. **Зайдите в:**
   ```
   https://developer.apple.com/account
   ```

2. **Перейдите:** Certificates, IDs & Profiles

3. **Нажмите:** Identifiers → **+** (плюс)

4. **Выберите:** App IDs → Continue

5. **Заполните:**
   - **Description:** Астрокоины
   - **Bundle ID:** `com.algoritmika.astrocoins` (или свой уникальный)
   - **Type:** Explicit

6. **Capabilities:** (отметьте нужные)
   - ✅ Push Notifications (если нужны уведомления)
   - ✅ In-App Purchase (если нужны покупки)

7. **Нажмите:** Continue → Register

---

### Шаг 3: Создание сертификата

#### 3.1 Для Codemagic (автоматически):
- Codemagic создаст сертификаты автоматически
- Просто войдите в Apple аккаунт в Codemagic

#### 3.2 Вручную (если нужно):

1. **Создайте CSR файл** (Certificate Signing Request):
   
   На Mac:
   ```bash
   # Откройте Keychain Access
   # Keychain Access → Certificate Assistant → Request a Certificate From a Certificate Authority
   # Заполните email и Common Name
   # Сохраните CSR файл
   ```

   Без Mac (используйте OpenSSL):
   ```bash
   openssl req -new -newkey rsa:2048 -nodes -keyout ios_distribution.key -out ios_distribution.csr
   ```

2. **Загрузите CSR в Apple:**
   - developer.apple.com → Certificates
   - Нажмите **+**
   - Выберите **iOS Distribution**
   - Загрузите CSR файл
   - Скачайте сертификат (.cer)

---

### Шаг 4: Создание Provisioning Profile

1. **Перейдите:** Profiles → **+**

2. **Выберите тип:**
   - **App Store** - для публикации в App Store
   - **Ad Hoc** - для тестирования на конкретных устройствах
   - **Development** - для разработки

3. **Выберите App ID:** com.algoritmika.astrocoins

4. **Выберите сертификат** (созданный ранее)

5. **Для Ad Hoc/Development:**
   - Выберите устройства для тестирования
   - Нужно добавить UDID вашего iPhone

6. **Скачайте .mobileprovision файл**

---

### Шаг 5: Создание App Store Connect приложения

Для публикации в App Store:

1. **Зайдите:**
   ```
   https://appstoreconnect.apple.com
   ```

2. **My Apps → + (плюс) → New App**

3. **Заполните:**
   - **Platforms:** iOS
   - **Name:** Астрокоины
   - **Primary Language:** Russian
   - **Bundle ID:** com.algoritmika.astrocoins
   - **SKU:** astrocoins-001 (любой уникальный)

4. **App Information:**
   - Категория: Education (или подходящая)
   - Описание приложения
   - Ключевые слова
   - Скриншоты (нужно сделать)

5. **Pricing:** Free или установите цену

---

### Шаг 6: Получение App Store Connect API ключа

Для автоматической загрузки через CI/CD:

1. **App Store Connect → Users and Access**

2. **Keys → App Store Connect API**

3. **Нажмите + (Generate API Key)**

4. **Заполните:**
   - **Name:** Codemagic CI
   - **Access:** App Manager или Admin

5. **Скачайте .p8 файл** (только один раз!)

6. **Запишите:**
   - **Issuer ID** (вверху страницы)
   - **Key ID** (в таблице)
   - **Содержимое .p8 файла**

---

## 💰 Бесплатный vs Платный аккаунт

### Бесплатный Apple Developer (Personal Team):

**Можно:**
- ✅ Разработка приложений
- ✅ Установка на свое устройство (7 дней)
- ✅ Тестирование на симуляторе

**Нельзя:**
- ❌ Публикация в App Store
- ❌ TestFlight для внешних тестеров
- ❌ Push уведомления
- ❌ In-App покупки
- ❌ Сертификаты действуют 7 дней

### Платный ($99/год):

**Все возможности:**
- ✅ Публикация в App Store
- ✅ TestFlight (до 10,000 тестеров)
- ✅ Push уведомления
- ✅ Все возможности iOS
- ✅ Сертификаты на год
- ✅ Аналитика App Store

---

## 🎯 Для Codemagic - что нужно

### Минимум (бесплатный Apple аккаунт):
1. ✅ Apple ID (бесплатно)
2. ✅ Войти в Codemagic через Apple ID
3. ✅ Codemagic автоматически создаст временные сертификаты
4. ❌ Нельзя публиковать в App Store

### Для App Store ($99/год):
1. ✅ Платный Apple Developer
2. ✅ App Store Connect API ключ (.p8)
3. ✅ Bundle ID создан
4. ✅ Приложение создано в App Store Connect

---

## 📝 Чек-лист для облачной сборки

### Обязательно:
- [ ] Apple ID создан
- [ ] Вошли в developer.apple.com
- [ ] Bundle ID создан (com.algoritmika.astrocoins)

### Для публикации в App Store (опционально):
- [ ] Оплачено $99/год
- [ ] App Store Connect аккаунт активирован
- [ ] App создан в App Store Connect
- [ ] API ключ получен (.p8 файл)
- [ ] Issuer ID и Key ID записаны

### Для Codemagic:
- [ ] Зарегистрированы на codemagic.io
- [ ] Репозиторий на GitHub создан
- [ ] Проект добавлен в Codemagic
- [ ] Apple аккаунт подключен в Codemagic

---

## 🚀 Быстрый старт (без App Store)

Если хотите просто собрать IPA для тестов:

1. **Создайте Apple ID** (бесплатно)
   - https://appleid.apple.com

2. **Зарегистрируйтесь на Codemagic**
   - https://codemagic.io

3. **Подключите репозиторий**

4. **В Codemagic:**
   - Settings → Code signing
   - Войдите с Apple ID
   - Выберите "Personal team"

5. **Запустите сборку!**

6. **Ограничения:**
   - Сертификат действует 7 дней
   - Нельзя публиковать в App Store
   - Установка только на зарегистрированные устройства

---

## 💡 Советы

### 1. Bundle ID
Выберите уникальный, например:
- `com.вашкомпания.astrocoins`
- `ru.algoritmika.astrocoins`
- Только английские буквы, точки, дефисы

### 2. Сохраните ключи!
- .p8 файл можно скачать только один раз
- Сделайте резервную копию
- Храните в безопасном месте

### 3. Тестирование
Начните с бесплатного аккаунта:
- Протестируйте сборку
- Убедитесь что все работает
- Потом платите $99

### 4. UDID iPhone
Для установки на устройство нужен UDID:
```
1. Подключите iPhone к компьютеру
2. iTunes/Finder → iPhone → кликните на серийный номер
3. Скопируйте UDID
4. Добавьте в developer.apple.com → Devices
```

Без компьютера:
- Используйте приложение "Get UDID" из App Store

---

## ❓ FAQ

### Q: Можно без $99?
**A:** Можно, но только для тестов. Для App Store нужно платить.

### Q: Сколько ждать активации?
**A:** 24-48 часов после оплаты $99.

### Q: Можно ли вернуть деньги?
**A:** Нет, подписка не возвращается.

### Q: Нужен ли Mac?
**A:** Нет! Codemagic работает полностью в облаке.

### Q: Сколько приложений можно?
**A:** Неограниченно на один аккаунт $99/год.

---

## 🎉 Готово!

После настройки аккаунта переходите к **CLOUD_BUILD_GUIDE.md**!

Удачи! 🚀

