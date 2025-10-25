# 🚀 Быстрый старт для Android разработчика

## 📦 Что готово

✅ **Полный REST API** для мобильного приложения  
✅ **Token Authentication** (постоянные токены)  
✅ **25+ эндпоинтов** для всех функций  
✅ **Подробная документация** с примерами Kotlin  
✅ **Тестовый сервер** готов к работе  

---

## 🔗 Базовые данные

**API Base URL:**
```
https://algoritmika25.store/api/
```

**Документация:**
- Полная документация: `/root/README_API.md` (на сервере)
- Или можно скачать с репозитория GitHub

---

## 🧪 Тестовые данные для разработки

### Тестовый ученик:
```
Username: test_student
Password: Test123456!
```

### Тестовый учитель:
```
Username: test_teacher  
Password: Test123456!
```

*(Примечание: Если эти аккаунты не созданы, администратор создаст их для вас)*

---

## ⚡ Быстрый тест API

### 1. Вход в систему
```bash
curl -X POST https://algoritmika25.store/api/auth/login/ \
  -H "Content-Type: application/json" \
  -d '{"username":"test_student","password":"Test123456!"}'
```

**Ответ:**
```json
{
  "token": "abc123...",
  "user": {...},
  "profile": {"balance": 150, ...}
}
```

### 2. Получить профиль (с токеном)
```bash
curl -X GET https://algoritmika25.store/api/profile/ \
  -H "Authorization: Token YOUR_TOKEN_HERE"
```

### 3. Список товаров
```bash
curl -X GET https://algoritmika25.store/api/shop/products/ \
  -H "Authorization: Token YOUR_TOKEN_HERE"
```

---

## 📱 Основные эндпоинты

### Аутентификация
- `POST /api/auth/login/` - Вход (получить токен)
- `POST /api/auth/logout/` - Выход
- `POST /api/auth/register/` - Регистрация

### Профиль
- `GET /api/profile/` - Данные профиля
- `GET /api/profile/balance/` - Баланс
- `GET /api/transactions/` - История транзакций

### Магазин
- `GET /api/shop/categories/` - Категории
- `GET /api/shop/products/` - Товары
- `POST /api/shop/purchase/` - Купить товар

### Вклады
- `GET /api/deposits/` - Список вкладов
- `POST /api/deposits/` - Создать вклад
- `POST /api/deposits/{id}/close/` - Закрыть вклад

### AI Помощник
- `GET /api/ai/subscription/` - Статус подписки
- `POST /api/ai/purchase/` - Купить подписку (2 AC за 24 часа)
- `POST /api/ai/chat/` - Отправить сообщение
- `GET /api/ai/history/` - История чата

### Лидерборд
- `GET /api/leaderboard/` - Таблица лидеров

---

## 🔑 Как работает аутентификация

1. **Пользователь вводит логин/пароль** → Отправляете POST на `/api/auth/login/`
2. **Получаете токен** → Сохраняете его в DataStore/SharedPreferences
3. **Все последующие запросы** → Отправляете токен в заголовке:
   ```
   Authorization: Token abc123xyz456...
   ```
4. **Токен живет вечно** → Пока пользователь не нажмет "Выйти"

---

## 💡 Пример кода (Kotlin + Retrofit)

```kotlin
// 1. Интерфейс API
interface AstrocoinsApi {
    @POST("auth/login/")
    suspend fun login(@Body request: LoginRequest): LoginResponse
    
    @GET("profile/")
    suspend fun getProfile(): ProfileResponse
    
    @GET("shop/products/")
    suspend fun getProducts(): PaginatedResponse<Product>
}

// 2. Использование
viewModelScope.launch {
    try {
        // Вход
        val response = api.login(LoginRequest("student1", "password"))
        saveToken(response.token)
        
        // Получить профиль
        val profile = api.getProfile()
        _balance.value = profile.balance
    } catch (e: Exception) {
        // Обработка ошибки
    }
}
```

---

## 🎯 Что можно сделать в приложении

### Для учеников:
- ✅ Просмотр баланса AC
- ✅ Покупка товаров в магазине
- ✅ Создание вкладов (депозитов)
- ✅ Просмотр истории транзакций
- ✅ Общение с AI помощником
- ✅ Просмотр таблицы лидеров

### Для учителей:
- ✅ Просмотр профиля
- ✅ Просмотр товаров (без покупки)
- ⛔ Покупки запрещены
- ⛔ AI помощник недоступен

---

## 📚 Структура данных

### Основные модели:
```kotlin
data class User(
    val id: Int,
    val username: String,
    val first_name: String,
    val last_name: String,
    val role: String // "student", "teacher", "admin"
)

data class Profile(
    val balance: Int, // Баланс AC
    val avatar_url: String?,
    val group_name: String?
)

data class Product(
    val id: Int,
    val name: String,
    val price: Int, // В астрокоинах
    val image_url: String?,
    val in_stock: Boolean
)

data class Transaction(
    val id: Int,
    val transaction_type: String, // "award", "purchase", "deposit_open"
    val amount: Int, // Положительное = пришло, отрицательное = ушло
    val description: String,
    val created_at: String
)
```

---

## 🔧 Обработка ошибок

### Коды состояния HTTP:
- `200` - OK (успех)
- `201` - Created (создано)
- `400` - Bad Request (неверные данные)
- `401` - Unauthorized (не авторизован / неверный токен)
- `403` - Forbidden (нет доступа)
- `404` - Not Found (не найдено)
- `500` - Server Error (ошибка сервера)

### Формат ошибок:
```json
{
  "error": "Недостаточно астрокоинов",
  "detail": "..."
}
```

или

```json
{
  "detail": "Учетные данные не были предоставлены."
}
```

---

## 🎨 Рекомендации по UI/UX

### Экраны:
1. **Splash/Login** - Проверка токена → Вход если нужно
2. **Home/Dashboard** - Баланс + быстрые кнопки
3. **Shop** - Табы по категориям, сетка товаров
4. **Product Details** - Детали + кнопка "Купить"
5. **Deposits** - Список вкладов + калькулятор
6. **AI Chat** - Чат интерфейс с markdown поддержкой
7. **Profile** - Аватар, инфо, история транзакций
8. **Leaderboard** - Список с рейтингом

### Фишки:
- **Pull-to-refresh** везде
- **Skeleton loaders** при загрузке
- **Snackbar** для уведомлений
- **Bottom Navigation** (Home, Shop, Deposits, AI, Profile)
- **Material Design 3**

---

## 📊 Пагинация

Списки используют пагинацию:
```json
{
  "count": 100,
  "next": "https://algoritmika25.store/api/transactions/?page=2",
  "previous": null,
  "results": [...]
}
```

Используйте `?page=N` для навигации.

---

## 🔒 Безопасность

### ✅ Что уже реализовано:
- Token Authentication
- HTTPS обязателен
- CORS настроен
- SQL Injection защита (Django ORM)
- XSS защита

### ⚠️ Что нужно сделать в приложении:
- Хранить токен безопасно (DataStore, зашифрованный)
- Не логировать токены в production
- Валидировать input на клиенте
- Обрабатывать 401 → перенаправление на Login

---

## 🧪 Тестирование API

### Использование Postman / Insomnia:
1. Создайте коллекцию "Astrocoins API"
2. Добавьте переменные:
   - `base_url`: `https://algoritmika25.store/api`
   - `token`: `your_token_here`
3. В каждом запросе добавьте Header:
   - `Authorization`: `Token {{token}}`

### Использование curl:
```bash
# Сохранить токен в переменную
TOKEN="your_token_here"

# Запросы с токеном
curl -H "Authorization: Token $TOKEN" \
  https://algoritmika25.store/api/profile/
```

---

## 📞 Контакты для поддержки

**Вопросы по API:**
- Email: admin@algoritmika25.store
- Telegram: @algoritmika25

**Баги / Фичи:**
- Создавайте Issues в репозитории
- Или пишите напрямую

---

## 📝 Чеклист для разработчика

### Перед началом:
- [ ] Прочитать полную документацию (`README_API.md`)
- [ ] Получить тестовые данные для входа
- [ ] Протестировать API в Postman/curl
- [ ] Настроить Retrofit + OkHttp
- [ ] Реализовать TokenManager для хранения токена

### MVP приложения:
- [ ] Экран входа (login)
- [ ] Главный экран (баланс)
- [ ] Магазин (список товаров)
- [ ] Покупка товара
- [ ] Профиль (базовая информация)

### Дополнительные фичи:
- [ ] Вклады (создание/просмотр)
- [ ] AI помощник (чат)
- [ ] Лидерборд
- [ ] История транзакций
- [ ] Уведомления (push)

---

## 🎉 Готово к работе!

API полностью готов и работает на production сервере:
```
https://algoritmika25.store/api/
```

Начинайте разработку! 🚀

**Полная документация:** `README_API.md` (80+ страниц с примерами)

