# 📱 Астрокоины - API Документация для Android разработчика

## 🚀 Быстрый старт

### Базовый URL
```
https://algoritmika25.store/api/
```

### Аутентификация
API использует **Token Authentication**. После входа вы получаете токен, который нужно отправлять с каждым запросом в заголовке:

```
Authorization: Token YOUR_TOKEN_HERE
```

---

## 🔐 Аутентификация

### 1. Вход в систему
**POST** `/api/auth/login/`

**Request Body:**
```json
{
  "username": "student1",
  "password": "password123"
}
```

**Response (200 OK):**
```json
{
  "token": "a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6",
  "user": {
    "id": 1,
    "username": "student1",
    "email": "student1@example.com",
    "first_name": "Иван",
    "last_name": "Иванов",
    "role": "student"
  },
  "profile": {
    "balance": 150,
    "date_of_birth": "2010-05-15",
    "phone": "+79991234567",
    "avatar_url": "https://algoritmika25.store/media/avatars/1.jpg",
    "group_name": "Scratch 1",
    "role": "student",
    "created_at": "2024-01-15T10:30:00Z"
  }
}
```

**Errors:**
- `400` - Не указаны username или password
- `401` - Неверный логин или пароль

---

### 2. Регистрация (опционально)
**POST** `/api/auth/register/`

**Request Body:**
```json
{
  "username": "newstudent",
  "password": "password123",
  "email": "newstudent@example.com",
  "first_name": "Петр",
  "last_name": "Петров"
}
```

**Response:** Аналогично `/auth/login/`

---

### 3. Выход
**POST** `/api/auth/logout/`

**Headers:** `Authorization: Token YOUR_TOKEN`

**Response (200 OK):**
```json
{
  "message": "Успешный выход"
}
```

---

## 👤 Профиль и баланс

### 1. Получить профиль
**GET** `/api/profile/`

**Headers:** `Authorization: Token YOUR_TOKEN`

**Response (200 OK):**
```json
{
  "user": {
    "id": 1,
    "username": "student1",
    "email": "student1@example.com",
    "first_name": "Иван",
    "last_name": "Иванов",
    "role": "student"
  },
  "balance": 150,
  "date_of_birth": "2010-05-15",
  "phone": "+79991234567",
  "avatar_url": "https://algoritmika25.store/media/avatars/1.jpg",
  "group_name": "Scratch 1",
  "role": "student",
  "created_at": "2024-01-15T10:30:00Z"
}
```

---

### 2. Получить только баланс
**GET** `/api/profile/balance/`

**Response (200 OK):**
```json
{
  "balance": 150,
  "username": "student1"
}
```

---

### 3. История транзакций
**GET** `/api/transactions/`

**Query Parameters:**
- `page` (optional) - Номер страницы (default: 1)

**Response (200 OK):**
```json
{
  "count": 25,
  "next": "https://algoritmika25.store/api/transactions/?page=2",
  "previous": null,
  "results": [
    {
      "id": 1,
      "transaction_type": "award",
      "transaction_type_display": "Награда",
      "amount": 10,
      "description": "За работу на уроке",
      "created_at": "2024-10-20T14:30:00Z"
    },
    {
      "id": 2,
      "transaction_type": "purchase",
      "transaction_type_display": "Покупка",
      "amount": -30,
      "description": "Покупка: Шоколадка x1",
      "created_at": "2024-10-19T16:20:00Z"
    }
  ]
}
```

**Transaction Types:**
- `award` - Награда
- `purchase` - Покупка
- `deposit_open` - Открытие вклада
- `deposit_close` - Закрытие вклада
- `other` - Другое

---

## 🏪 Магазин

### 1. Список категорий
**GET** `/api/shop/categories/`

**Response (200 OK):**
```json
[
  {
    "id": 1,
    "name": "Сладости",
    "slug": "sweets",
    "description": "Вкусные конфеты и шоколад",
    "order": 1
  },
  {
    "id": 2,
    "name": "Канцтовары",
    "slug": "stationery",
    "description": "Ручки, тетради, карандаши",
    "order": 2
  }
]
```

---

### 2. Список товаров
**GET** `/api/shop/products/`

**Query Parameters:**
- `category` (optional) - ID категории для фильтрации
- `page` (optional) - Номер страницы

**Examples:**
- `/api/shop/products/` - Все товары
- `/api/shop/products/?category=1` - Товары категории 1
- `/api/shop/products/?page=2` - Вторая страница

**Response (200 OK):**
```json
{
  "count": 15,
  "next": null,
  "previous": null,
  "results": [
    {
      "id": 1,
      "name": "Шоколадка Milka",
      "description": "Молочный шоколад, 85г",
      "price": 30,
      "category": 1,
      "category_name": "Сладости",
      "image_url": "https://algoritmika25.store/media/products/chocolate.jpg",
      "in_stock": true,
      "order": 1
    },
    {
      "id": 2,
      "name": "Ручка гелевая",
      "description": "Синяя ручка, 0.5мм",
      "price": 15,
      "category": 2,
      "category_name": "Канцтовары",
      "image_url": "https://algoritmika25.store/media/products/pen.jpg",
      "in_stock": true,
      "order": 2
    }
  ]
}
```

---

### 3. Детали товара
**GET** `/api/shop/products/{id}/`

**Response:** Один объект товара (как в списке)

---

### 4. Купить товар
**POST** `/api/shop/purchase/`

**Request Body:**
```json
{
  "product_id": 1,
  "quantity": 2
}
```

**Response (200 OK):**
```json
{
  "success": true,
  "message": "Успешно куплено: Шоколадка Milka x2",
  "new_balance": 90,
  "transaction_id": 45
}
```

**Errors:**
- `400` - Недостаточно средств или неверные данные
- `403` - Только ученики могут покупать (учителя не могут)
- `404` - Товар не найден

---

## 🏆 Награды и лидерборд

### 1. История наград
**GET** `/api/awards/`

**Response (200 OK):**
```json
{
  "count": 10,
  "next": null,
  "previous": null,
  "results": [
    {
      "id": 1,
      "student_name": "Иван Иванов",
      "teacher_name": "Анна Петрова",
      "reason_name": "За работу на уроке",
      "amount": 10,
      "comment": "Отлично выполнил задание!",
      "awarded_at": "2024-10-20T14:30:00Z"
    }
  ]
}
```

---

### 2. Таблица лидеров
**GET** `/api/leaderboard/`

**Query Parameters:**
- `limit` (optional) - Количество пользователей (default: 100, max: 100)

**Response (200 OK):**
```json
[
  {
    "rank": 1,
    "user_id": 5,
    "username": "top_student",
    "full_name": "Анна Смирнова",
    "balance": 500,
    "avatar_url": "https://algoritmika25.store/media/avatars/5.jpg",
    "is_current_user": false
  },
  {
    "rank": 2,
    "user_id": 1,
    "username": "student1",
    "full_name": "Иван Иванов",
    "balance": 450,
    "avatar_url": "https://algoritmika25.store/media/avatars/1.jpg",
    "is_current_user": true
  }
]
```

---

## 💰 Вклады (Депозиты)

### 1. Список вкладов
**GET** `/api/deposits/`

**Response (200 OK):**
```json
{
  "count": 2,
  "next": null,
  "previous": null,
  "results": [
    {
      "id": 1,
      "amount": 100,
      "term_months": 3,
      "interest_rate": "30.00",
      "status": "active",
      "status_display": "Активный",
      "profit": 8,
      "days_left": 45,
      "created_at": "2024-09-20T10:00:00Z",
      "closed_at": null
    },
    {
      "id": 2,
      "amount": 50,
      "term_months": 1,
      "interest_rate": "30.00",
      "status": "closed",
      "status_display": "Закрыт",
      "profit": 1,
      "days_left": 0,
      "created_at": "2024-08-15T12:00:00Z",
      "closed_at": "2024-09-15T15:30:00Z"
    }
  ]
}
```

**Deposit Status:**
- `active` - Активный
- `closed` - Закрыт

---

### 2. Создать вклад
**POST** `/api/deposits/`

**Request Body:**
```json
{
  "amount": 100,
  "term_months": 3
}
```

**Requirements:**
- `amount` >= 10 AC
- `term_months` от 1 до 12 месяцев
- Достаточно средств на балансе

**Response (201 Created):**
```json
{
  "id": 3,
  "amount": 100,
  "term_months": 3,
  "interest_rate": "30.00",
  "status": "active",
  "status_display": "Активный",
  "profit": 8,
  "days_left": 90,
  "created_at": "2024-10-20T14:00:00Z",
  "closed_at": null
}
```

**Errors:**
- `400` - Недостаточно средств или неверные параметры

---

### 3. Закрыть вклад досрочно
**POST** `/api/deposits/{id}/close/`

**Response (200 OK):**
```json
{
  "message": "Вклад успешно закрыт",
  "deposit": {
    "id": 3,
    "status": "closed",
    "closed_at": "2024-10-20T15:00:00Z",
    ...
  },
  "new_balance": 250
}
```

**Errors:**
- `400` - Вклад уже закрыт

---

## 🤖 AI Помощник

### 1. Статус подписки
**GET** `/api/ai/subscription/`

**Response (200 OK) - Есть подписка:**
```json
{
  "has_subscription": true,
  "expires_at": "2024-10-21T14:00:00Z",
  "subscription": {
    "id": 5,
    "is_active": true,
    "expires_at": "2024-10-21T14:00:00Z",
    "created_at": "2024-10-20T14:00:00Z"
  }
}
```

**Response (200 OK) - Нет подписки:**
```json
{
  "has_subscription": false,
  "cost": 2,
  "message": "Подписка не активна"
}
```

**Errors:**
- `403` - AI доступен только ученикам

---

### 2. Купить подписку на AI
**POST** `/api/ai/purchase/`

**Response (200 OK):**
```json
{
  "success": true,
  "message": "Подписка активирована на 24 часа",
  "new_balance": 148,
  "subscription": {
    "id": 6,
    "is_active": true,
    "expires_at": "2024-10-21T14:00:00Z",
    "created_at": "2024-10-20T14:00:00Z"
  }
}
```

**Cost:** 2 AC за 24 часа

**Errors:**
- `400` - Недостаточно средств или уже есть активная подписка
- `403` - Только для учеников

---

### 3. Отправить сообщение AI
**POST** `/api/ai/chat/`

**Request Body:**
```json
{
  "message": "Что такое переменная в Python?"
}
```

**Response (200 OK):**
```json
{
  "success": true,
  "response": "**Переменная** - это как коробочка для хранения данных 📦\n\nНапример в Python:\n```python\nимя = \"Вася\"\nвозраст = 10\n```\n\nТеперь в `имя` хранится \"Вася\", а в `возраст` - число 10. Просто! 😊",
  "message_id": 123
}
```

**Errors:**
- `400` - Сообщение слишком длинное (max 2000 символов)
- `403` - Нет активной подписки или только для учеников
- `500` - Ошибка AI сервиса
- `503` - AI не настроен

---

### 4. История чата с AI
**GET** `/api/ai/history/`

**Query Parameters:**
- `limit` (optional) - Количество сообщений (default: 50)

**Response (200 OK):**
```json
{
  "messages": [
    {
      "id": 122,
      "role": "user",
      "content": "Что такое переменная в Python?",
      "timestamp": "2024-10-20T14:10:00Z"
    },
    {
      "id": "122-response",
      "role": "assistant",
      "content": "**Переменная** - это как коробочка...",
      "timestamp": "2024-10-20T14:10:00Z"
    }
  ],
  "has_subscription": true
}
```

**Note:** Сообщения отсортированы по времени (от старых к новым)

---

## 🔧 Коды ошибок

| Код | Описание |
|-----|----------|
| 200 | OK - Успешный запрос |
| 201 | Created - Ресурс создан |
| 400 | Bad Request - Неверные параметры |
| 401 | Unauthorized - Неверный токен или не авторизован |
| 403 | Forbidden - Нет доступа |
| 404 | Not Found - Ресурс не найден |
| 500 | Internal Server Error - Ошибка сервера |
| 503 | Service Unavailable - Сервис недоступен |

---

## 💡 Примеры использования (Kotlin + Retrofit)

### 1. Настройка Retrofit

```kotlin
// build.gradle.kts
dependencies {
    implementation("com.squareup.retrofit2:retrofit:2.9.0")
    implementation("com.squareup.retrofit2:converter-gson:2.9.0")
    implementation("com.squareup.okhttp3:logging-interceptor:4.11.0")
}
```

```kotlin
// ApiClient.kt
object ApiClient {
    private const val BASE_URL = "https://algoritmika25.store/api/"
    
    private val loggingInterceptor = HttpLoggingInterceptor().apply {
        level = HttpLoggingInterceptor.Level.BODY
    }
    
    private val authInterceptor = Interceptor { chain ->
        val token = TokenManager.getToken() // Ваш менеджер токенов
        val request = if (token != null) {
            chain.request().newBuilder()
                .addHeader("Authorization", "Token $token")
                .build()
        } else {
            chain.request()
        }
        chain.proceed(request)
    }
    
    private val okHttpClient = OkHttpClient.Builder()
        .addInterceptor(loggingInterceptor)
        .addInterceptor(authInterceptor)
        .connectTimeout(30, TimeUnit.SECONDS)
        .readTimeout(30, TimeUnit.SECONDS)
        .build()
    
    val retrofit: Retrofit = Retrofit.Builder()
        .baseUrl(BASE_URL)
        .client(okHttpClient)
        .addConverterFactory(GsonConverterFactory.create())
        .build()
    
    val api: AstrocoinsApi = retrofit.create(AstrocoinsApi::class.java)
}
```

---

### 2. API Interface

```kotlin
// AstrocoinsApi.kt
interface AstrocoinsApi {
    // Аутентификация
    @POST("auth/login/")
    suspend fun login(@Body request: LoginRequest): LoginResponse
    
    @POST("auth/logout/")
    suspend fun logout(): MessageResponse
    
    // Профиль
    @GET("profile/")
    suspend fun getProfile(): ProfileResponse
    
    @GET("profile/balance/")
    suspend fun getBalance(): BalanceResponse
    
    // Транзакции
    @GET("transactions/")
    suspend fun getTransactions(@Query("page") page: Int = 1): PaginatedResponse<Transaction>
    
    // Магазин
    @GET("shop/categories/")
    suspend fun getCategories(): List<ProductCategory>
    
    @GET("shop/products/")
    suspend fun getProducts(
        @Query("category") categoryId: Int? = null,
        @Query("page") page: Int = 1
    ): PaginatedResponse<Product>
    
    @POST("shop/purchase/")
    suspend fun purchaseProduct(@Body request: PurchaseRequest): PurchaseResponse
    
    // Лидерборд
    @GET("leaderboard/")
    suspend fun getLeaderboard(@Query("limit") limit: Int = 100): List<LeaderboardItem>
    
    // Вклады
    @GET("deposits/")
    suspend fun getDeposits(): PaginatedResponse<Deposit>
    
    @POST("deposits/")
    suspend fun createDeposit(@Body request: CreateDepositRequest): Deposit
    
    @POST("deposits/{id}/close/")
    suspend fun closeDeposit(@Path("id") depositId: Int): CloseDepositResponse
    
    // AI
    @GET("ai/subscription/")
    suspend fun getAISubscription(): AISubscriptionResponse
    
    @POST("ai/purchase/")
    suspend fun purchaseAISubscription(): PurchaseAIResponse
    
    @POST("ai/chat/")
    suspend fun sendAIMessage(@Body request: AIChatRequest): AIChatResponse
    
    @GET("ai/history/")
    suspend fun getAIChatHistory(@Query("limit") limit: Int = 50): AIChatHistoryResponse
}
```

---

### 3. Data Models

```kotlin
// Models.kt
data class LoginRequest(
    val username: String,
    val password: String
)

data class LoginResponse(
    val token: String,
    val user: User,
    val profile: Profile
)

data class User(
    val id: Int,
    val username: String,
    val email: String,
    val first_name: String,
    val last_name: String,
    val role: String
)

data class Profile(
    val balance: Int,
    val date_of_birth: String?,
    val phone: String?,
    val avatar_url: String?,
    val group_name: String?,
    val role: String,
    val created_at: String
)

data class Product(
    val id: Int,
    val name: String,
    val description: String,
    val price: Int,
    val category: Int,
    val category_name: String,
    val image_url: String?,
    val in_stock: Boolean
)

data class PurchaseRequest(
    val product_id: Int,
    val quantity: Int = 1
)

data class PurchaseResponse(
    val success: Boolean,
    val message: String,
    val new_balance: Int,
    val transaction_id: Int?
)

data class PaginatedResponse<T>(
    val count: Int,
    val next: String?,
    val previous: String?,
    val results: List<T>
)
```

---

### 4. Использование в ViewModel

```kotlin
// ProfileViewModel.kt
class ProfileViewModel(private val api: AstrocoinsApi) : ViewModel() {
    private val _profile = MutableStateFlow<Profile?>(null)
    val profile: StateFlow<Profile?> = _profile.asStateFlow()
    
    private val _isLoading = MutableStateFlow(false)
    val isLoading: StateFlow<Boolean> = _isLoading.asStateFlow()
    
    private val _error = MutableStateFlow<String?>(null)
    val error: StateFlow<String?> = _error.asStateFlow()
    
    fun loadProfile() {
        viewModelScope.launch {
            _isLoading.value = true
            try {
                val response = api.getProfile()
                _profile.value = response.profile
                _error.value = null
            } catch (e: Exception) {
                _error.value = e.message ?: "Ошибка загрузки профиля"
            } finally {
                _isLoading.value = false
            }
        }
    }
}
```

```kotlin
// ShopViewModel.kt
class ShopViewModel(private val api: AstrocoinsApi) : ViewModel() {
    private val _products = MutableStateFlow<List<Product>>(emptyList())
    val products: StateFlow<List<Product>> = _products.asStateFlow()
    
    fun loadProducts(categoryId: Int? = null) {
        viewModelScope.launch {
            try {
                val response = api.getProducts(categoryId = categoryId)
                _products.value = response.results
            } catch (e: Exception) {
                // Handle error
            }
        }
    }
    
    fun purchaseProduct(productId: Int, quantity: Int = 1) {
        viewModelScope.launch {
            try {
                val response = api.purchaseProduct(
                    PurchaseRequest(productId, quantity)
                )
                if (response.success) {
                    // Показать успешное сообщение
                    // Обновить баланс
                }
            } catch (e: Exception) {
                // Handle error
            }
        }
    }
}
```

---

## 📝 Рекомендации

### Хранение токена
Используйте **DataStore** или **SharedPreferences** для безопасного хранения токена:

```kotlin
// TokenManager.kt
class TokenManager(private val dataStore: DataStore<Preferences>) {
    companion object {
        private val TOKEN_KEY = stringPreferencesKey("auth_token")
    }
    
    suspend fun saveToken(token: String) {
        dataStore.edit { preferences ->
            preferences[TOKEN_KEY] = token
        }
    }
    
    fun getToken(): String? {
        return runBlocking {
            dataStore.data.map { it[TOKEN_KEY] }.first()
        }
    }
    
    suspend fun clearToken() {
        dataStore.edit { it.remove(TOKEN_KEY) }
    }
}
```

### Обработка ошибок
```kotlin
sealed class Result<out T> {
    data class Success<T>(val data: T) : Result<T>()
    data class Error(val message: String, val code: Int? = null) : Result<Nothing>()
    object Loading : Result<Nothing>()
}

suspend fun <T> safeApiCall(apiCall: suspend () -> T): Result<T> {
    return try {
        Result.Success(apiCall())
    } catch (e: HttpException) {
        when (e.code()) {
            401 -> Result.Error("Не авторизован", 401)
            403 -> Result.Error("Нет доступа", 403)
            404 -> Result.Error("Не найдено", 404)
            else -> Result.Error(e.message() ?: "Ошибка сети", e.code())
        }
    } catch (e: Exception) {
        Result.Error(e.message ?: "Неизвестная ошибка")
    }
}
```

### Автоматическое обновление токена
Если токен истек (401), автоматически перенаправляйте на экран входа.

---

## 🎨 UI Компоненты (Рекомендации)

### Экраны приложения:
1. **Вход** - Форма логина/пароля
2. **Главная** - Баланс + быстрые действия
3. **Магазин** - Категории + товары + покупка
4. **Вклады** - Список вкладов + создание/закрытие
5. **Профиль** - Информация о пользователе + история транзакций
6. **AI Помощник** - Чат с AI
7. **Лидерборд** - Таблица лидеров

### Важные UI элементы:
- Pull-to-refresh для обновления данных
- Индикаторы загрузки
- Обработка ошибок с retry
- Кэширование данных (Room Database)
- Offline режим (показывать кэшированные данные)

---

## 📞 Поддержка

При возникновении проблем:
1. Проверьте, что токен отправляется в заголовке
2. Проверьте формат JSON запроса
3. Проверьте коды ошибок в ответе
4. Логируйте запросы/ответы для отладки

**Контакты:**
- Email: support@algoritmika25.store
- Telegram: @algoritmika25

---

## 🔄 Версия API: 1.0.0

Последнее обновление: 20 октября 2025

