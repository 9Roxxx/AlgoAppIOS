# 📱 Схема разработки мобильного приложения Астрокоины

## 🎯 Общая стратегия

### Этап 1: Подготовка (1-2 дня)
### Этап 2: MVP (1-2 недели)
### Этап 3: Полная версия (2-3 недели)
### Этап 4: Полировка (1 неделя)

---

## 📋 ЭТАП 1: ПОДГОТОВКА (1-2 дня)

### 1.1. Изучение API
- [ ] Прочитать `README_API.md` полностью
- [ ] Прочитать `QUICKSTART_API.md`
- [ ] Протестировать основные эндпоинты в Postman/Insomnia:
  - `POST /api/auth/login/`
  - `GET /api/profile/`
  - `GET /api/shop/products/`
  - `POST /api/shop/purchase/`
- [ ] Понять структуру JSON ответов
- [ ] Записать примеры запросов/ответов

### 1.2. Настройка проекта
- [ ] Создать новый проект в Android Studio
- [ ] Настроить `build.gradle`:
  ```kotlin
  // Основные библиотеки
  - Retrofit 2 (для API)
  - Gson (для JSON)
  - Kotlin Coroutines (для async)
  - Jetpack Compose или XML Views
  - Navigation Component
  - DataStore (для хранения токена)
  - Glide (для изображений)
  - Koin/Dagger (для DI)
  ```
- [ ] Настроить структуру пакетов:
  ```
  app/
  ├── data/
  │   ├── api/           # Retrofit интерфейсы
  │   ├── models/        # Data классы
  │   ├── repository/    # Репозитории
  │   └── local/         # DataStore, SharedPreferences
  ├── domain/
  │   ├── models/        # Domain модели
  │   └── usecases/      # Use cases
  ├── presentation/
  │   ├── auth/          # Экраны входа
  │   ├── home/          # Главный экран
  │   ├── shop/          # Магазин
  │   ├── profile/       # Профиль
  │   └── common/        # Общие компоненты
  └── di/                # Dependency Injection
  ```

### 1.3. Получить тестовые данные
- [ ] Попросить создать тестовых пользователей:
  - Тестовый ученик (с балансом)
  - Тестовый учитель
- [ ] Проверить вход через API
- [ ] Сохранить тестовые креденшалы

---

## 🚀 ЭТАП 2: MVP (Минимальный продукт, 1-2 недели)

### 2.1. Core инфраструктура (2-3 дня)

#### Настройка Retrofit
```kotlin
// ApiClient.kt
object ApiClient {
    private const val BASE_URL = "https://algoritmika25.store/api/"
    
    val api: AstrocoinsApi by lazy {
        Retrofit.Builder()
            .baseUrl(BASE_URL)
            .client(createOkHttpClient())
            .addConverterFactory(GsonConverterFactory.create())
            .build()
            .create(AstrocoinsApi::class.java)
    }
    
    private fun createOkHttpClient(): OkHttpClient {
        return OkHttpClient.Builder()
            .addInterceptor(AuthInterceptor())
            .addInterceptor(HttpLoggingInterceptor().apply {
                level = HttpLoggingInterceptor.Level.BODY
            })
            .connectTimeout(30, TimeUnit.SECONDS)
            .build()
    }
}
```

#### TokenManager (DataStore)
```kotlin
class TokenManager(context: Context) {
    private val dataStore = context.dataStore
    
    suspend fun saveToken(token: String)
    fun getToken(): Flow<String?>
    suspend fun clearToken()
    suspend fun isLoggedIn(): Boolean
}
```

#### Models
```kotlin
// Основные data классы
data class LoginRequest(val username: String, val password: String)
data class LoginResponse(val token: String, val user: User, val profile: Profile)
data class User(...)
data class Profile(val balance: Int, ...)
data class Product(...)
data class Transaction(...)
```

**Чек-лист:**
- [ ] Настроен Retrofit с Token interceptor
- [ ] Создан TokenManager с DataStore
- [ ] Созданы все основные Models
- [ ] Протестирован вход и получение токена

---

### 2.2. Экран входа (Login) - 1 день

**Что делать:**
- [ ] UI экрана входа:
  - TextField для username
  - TextField для password (с скрытием)
  - Кнопка "Войти"
  - ProgressBar при загрузке
  - Сообщения об ошибках
- [ ] ViewModel:
  ```kotlin
  class LoginViewModel : ViewModel() {
      private val _loginState = MutableStateFlow<LoginState>(LoginState.Idle)
      val loginState = _loginState.asStateFlow()
      
      fun login(username: String, password: String) {
          viewModelScope.launch {
              _loginState.value = LoginState.Loading
              try {
                  val response = api.login(LoginRequest(username, password))
                  tokenManager.saveToken(response.token)
                  _loginState.value = LoginState.Success(response)
              } catch (e: Exception) {
                  _loginState.value = LoginState.Error(e.message ?: "Ошибка")
              }
          }
      }
  }
  ```
- [ ] Навигация на главный экран после успешного входа
- [ ] Проверка токена при старте приложения:
  - Если токен есть → сразу на главный
  - Если нет → экран входа

**Чек-лист:**
- [ ] Можно ввести логин/пароль
- [ ] При входе получается токен
- [ ] Токен сохраняется в DataStore
- [ ] Показываются ошибки при неверных данных
- [ ] После входа переход на главный экран

---

### 2.3. Главный экран (Home/Dashboard) - 1 день

**Что показывать:**
- [ ] Аватар и имя пользователя
- [ ] Баланс астрокоинов (крупно, красиво)
- [ ] Быстрые кнопки:
  - "Магазин" 🏪
  - "Вклады" 💰
  - "AI Помощник" 🤖
  - "Профиль" 👤
- [ ] История последних транзакций (3-5 шт)

**ViewModel:**
```kotlin
class HomeViewModel : ViewModel() {
    private val _profile = MutableStateFlow<Profile?>(null)
    val profile = _profile.asStateFlow()
    
    private val _recentTransactions = MutableStateFlow<List<Transaction>>(emptyList())
    val recentTransactions = _recentTransactions.asStateFlow()
    
    init {
        loadData()
    }
    
    fun loadData() {
        viewModelScope.launch {
            _profile.value = api.getProfile().profile
            _recentTransactions.value = api.getTransactions().results.take(5)
        }
    }
}
```

**Чек-лист:**
- [ ] Отображается баланс пользователя
- [ ] Работает pull-to-refresh
- [ ] Показываются последние транзакции
- [ ] Работают кнопки навигации
- [ ] Красивый UI с карточками

---

### 2.4. Магазин (Shop) - 2-3 дня

#### 2.4.1. Список товаров
**Что делать:**
- [ ] Табы с категориями (или Chip группа)
- [ ] Grid/List товаров с карточками:
  - Изображение (Glide)
  - Название
  - Цена (в AC)
  - Кнопка "Купить"
- [ ] Фильтр по категориям
- [ ] Пагинация при скролле
- [ ] Skeleton loaders при загрузке

**ViewModel:**
```kotlin
class ShopViewModel : ViewModel() {
    private val _categories = MutableStateFlow<List<ProductCategory>>(emptyList())
    val categories = _categories.asStateFlow()
    
    private val _products = MutableStateFlow<List<Product>>(emptyList())
    val products = _products.asStateFlow()
    
    private val _selectedCategory = MutableStateFlow<Int?>(null)
    
    fun loadCategories() { ... }
    fun loadProducts(categoryId: Int? = null) { ... }
    fun selectCategory(categoryId: Int) { ... }
}
```

**Чек-лист:**
- [ ] Загружаются категории
- [ ] Загружаются товары
- [ ] Работает фильтр по категориям
- [ ] Изображения загружаются через Glide
- [ ] Grid адаптивный (2 колонки на portrait, 3+ на landscape)

#### 2.4.2. Покупка товара
**Что делать:**
- [ ] Диалог подтверждения покупки:
  - "Купить [Название] за [Цена] AC?"
  - "Ваш баланс: [Balance] AC"
  - Кнопки: "Отмена" / "Купить"
- [ ] Обработка покупки:
  ```kotlin
  fun purchaseProduct(productId: Int) {
      viewModelScope.launch {
          try {
              val response = api.purchaseProduct(
                  PurchaseRequest(productId, quantity = 1)
              )
              if (response.success) {
                  // Обновить баланс
                  // Показать Snackbar: "Успешно куплено!"
                  loadProducts() // Refresh
              }
          } catch (e: Exception) {
              // Показать ошибку
          }
      }
  }
  ```
- [ ] Обновление баланса после покупки
- [ ] Показ успешного сообщения

**Чек-лист:**
- [ ] Работает покупка товара
- [ ] Списываются AC с баланса
- [ ] Показывается успешное сообщение
- [ ] Обрабатываются ошибки (недостаточно средств)
- [ ] Баланс обновляется автоматически

---

### 2.5. Профиль (Profile) - 1 день

**Что показывать:**
- [ ] Аватар (большой)
- [ ] ФИО
- [ ] Email
- [ ] Группа
- [ ] Роль (Ученик/Учитель)
- [ ] Баланс (дублировать)
- [ ] Кнопка "История транзакций"
- [ ] Кнопка "Выйти"

**История транзакций (отдельный экран):**
- [ ] RecyclerView/LazyColumn с транзакциями:
  - Тип (иконка: +/-)
  - Описание
  - Сумма (цветная: зеленая/красная)
  - Дата
- [ ] Пагинация
- [ ] Pull-to-refresh

**Выход:**
```kotlin
fun logout() {
    viewModelScope.launch {
        api.logout()
        tokenManager.clearToken()
        // Навигация на экран входа
    }
}
```

**Чек-лист:**
- [ ] Отображается вся информация профиля
- [ ] Работает история транзакций
- [ ] Работает выход из системы
- [ ] После выхода возврат на экран входа

---

### 2.6. Navigation (Bottom Nav или Drawer) - 0.5 дня

**BottomNavigationBar:**
```
[Главная] [Магазин] [Профиль]
```

или более полный:
```
[Главная] [Магазин] [Вклады] [AI] [Профиль]
```

**Настройка Navigation Component:**
```kotlin
// nav_graph.xml
<navigation>
    <fragment id="homeFragment" />
    <fragment id="shopFragment" />
    <fragment id="depositsFragment" />
    <fragment id="aiFragment" />
    <fragment id="profileFragment" />
</navigation>
```

**Чек-лист:**
- [ ] Работает навигация между экранами
- [ ] Выделяется активный экран
- [ ] Back button работает корректно

---

## 🎨 ЭТАП 3: ПОЛНАЯ ВЕРСИЯ (2-3 недели)

### 3.1. Вклады (Deposits) - 2-3 дня

#### Список вкладов
- [ ] RecyclerView с карточками вкладов:
  - Сумма вклада
  - Срок (месяцев)
  - Процентная ставка (30%)
  - Прогресс бар (сколько дней прошло)
  - Прибыль
  - Статус (Активный/Закрыт)
  - Кнопка "Закрыть" (если активный)
- [ ] FAB "Создать вклад"

#### Создание вклада
- [ ] Экран/Диалог:
  - Слайдер/TextField для суммы (min 10 AC)
  - Слайдер/Picker для срока (1-12 месяцев)
  - Калькулятор прибыли в реальном времени:
    ```
    Вы вкладываете: 100 AC
    Срок: 3 месяца
    Ставка: 30% годовых
    -------------------
    Прибыль: 7 AC
    Итого получите: 107 AC
    ```
  - Кнопка "Создать вклад"
- [ ] Валидация (достаточно ли средств)
- [ ] Создание через API

#### Закрытие вклада
- [ ] Диалог подтверждения:
  - "Закрыть вклад?"
  - "Вы получите: [amount + profit] AC"
- [ ] Обновление баланса

**Чек-лист:**
- [ ] Отображается список вкладов
- [ ] Можно создать новый вклад
- [ ] Калькулятор прибыли работает
- [ ] Можно закрыть вклад
- [ ] Баланс обновляется корректно

---

### 3.2. AI Помощник (2-3 дня)

#### Подписка на AI
- [ ] Экран подписки (если нет активной):
  - Описание функций AI
  - Цена: 2 AC за 24 часа
  - Кнопка "Активировать"
- [ ] Диалог покупки подписки
- [ ] Обработка покупки

#### Чат с AI
- [ ] Интерфейс чата:
  - RecyclerView/LazyColumn с сообщениями
  - Сообщения пользователя (справа, синие)
  - Сообщения AI (слева, серые)
  - Поддержка markdown:
    - Жирный текст: `**текст**`
    - Код: `` `код` ``
    - Блоки кода: ` ```язык\nкод\n``` `
    - Списки
- [ ] Input с кнопкой отправки
- [ ] Индикатор "AI печатает..."
- [ ] Автоскролл к последнему сообщению

**ViewModel:**
```kotlin
class AIViewModel : ViewModel() {
    private val _messages = MutableStateFlow<List<ChatMessage>>(emptyList())
    val messages = _messages.asStateFlow()
    
    private val _subscription = MutableStateFlow<AISubscription?>(null)
    val subscription = _subscription.asStateFlow()
    
    fun loadHistory() { ... }
    fun sendMessage(text: String) { ... }
    fun purchaseSubscription() { ... }
}
```

**Markdown рендеринг:**
- Использовать библиотеку `Markwon` или `TextView` с `Html.fromHtml()`
- Для блоков кода - моноширинный шрифт + background

**Чек-лист:**
- [ ] Проверка статуса подписки
- [ ] Покупка подписки работает
- [ ] Отправка сообщений работает
- [ ] AI отвечает корректно
- [ ] Markdown форматирование работает
- [ ] История чата загружается
- [ ] Автоскролл к новым сообщениям

---

### 3.3. Лидерборд (1 день)

**Что показывать:**
- [ ] RecyclerView с рейтингом:
  - Место (#1, #2, #3 с медалями 🥇🥈🥉)
  - Аватар
  - Имя пользователя
  - Баланс AC
  - Highlight текущего пользователя (другой цвет)
- [ ] Pull-to-refresh
- [ ] Топ 100 пользователей

**ViewModel:**
```kotlin
class LeaderboardViewModel : ViewModel() {
    private val _leaderboard = MutableStateFlow<List<LeaderboardItem>>(emptyList())
    val leaderboard = _leaderboard.asStateFlow()
    
    fun loadLeaderboard() {
        viewModelScope.launch {
            _leaderboard.value = api.getLeaderboard(limit = 100)
        }
    }
}
```

**UI фишки:**
- Топ 3 - медали/иконки
- Текущий пользователь - выделен
- Анимация при загрузке

**Чек-лист:**
- [ ] Загружается список лидеров
- [ ] Текущий пользователь выделен
- [ ] Топ 3 с медалями
- [ ] Аватары загружаются

---

## 🎨 ЭТАП 4: ПОЛИРОВКА (1 неделя)

### 4.1. UI/UX улучшения

#### Дизайн
- [ ] Единый стиль во всем приложении
- [ ] Material Design 3 / Material You
- [ ] Темная тема (опционально)
- [ ] Анимации:
  - Переходы между экранами
  - Skeleton loaders
  - Shimmer эффект
  - Плавные изменения баланса

#### Обработка ошибок
- [ ] Нет интернета → Snackbar + Retry
- [ ] 401 Unauthorized → Выход на Login
- [ ] 403 Forbidden → Сообщение об ограничении
- [ ] 500 Server Error → "Попробуйте позже"
- [ ] Timeout → "Сервер не отвечает"

#### Состояния загрузки
- [ ] Empty states (пустые списки):
  - "Здесь пока ничего нет"
  - Иллюстрация + описание
- [ ] Loading states:
  - Skeleton screens
  - Progress indicators
- [ ] Error states:
  - Иконка + сообщение + кнопка Retry

---

### 4.2. Оптимизации

#### Кэширование
- [ ] Room Database для offline режима:
  - Кэш профиля
  - Кэш товаров
  - Кэш транзакций
- [ ] Показ кэшированных данных при отсутствии сети

#### Производительность
- [ ] LazyLoading изображений (Glide)
- [ ] Pagination для длинных списков
- [ ] Debounce для поиска
- [ ] Отмена запросов при смене экрана

#### Батарея
- [ ] Не делать запросы в фоне без необходимости
- [ ] Использовать WorkManager для периодических задач

---

### 4.3. Тестирование

#### Unit тесты
- [ ] ViewModel тесты
- [ ] Repository тесты
- [ ] UseCase тесты

#### UI тесты (Espresso)
- [ ] Тест входа
- [ ] Тест навигации
- [ ] Тест покупки товара

#### Ручное тестирование
- [ ] Тест на разных устройствах
- [ ] Тест на разных версиях Android
- [ ] Тест portrait/landscape
- [ ] Тест медленного интернета
- [ ] Тест без интернета

---

## 📦 ДОПОЛНИТЕЛЬНЫЕ ФИЧИ (Опционально)

### 5.1. Push-уведомления
- [ ] Firebase Cloud Messaging
- [ ] Уведомления о:
  - Новых наградах
  - Закрытии вкладов
  - Истечении AI подписки
  - Новых товарах

### 5.2. Поиск
- [ ] Поиск товаров в магазине
- [ ] Фильтры (цена, категория)
- [ ] Сортировка

### 5.3. Графики
- [ ] График изменения баланса
- [ ] MPAndroidChart для визуализации
- [ ] История за период

### 5.4. Виджеты
- [ ] Виджет с балансом на главном экране
- [ ] Обновление раз в час

### 5.5. Биометрия
- [ ] Вход по отпечатку/Face ID
- [ ] BiometricPrompt API

---

## 🎯 ПРИОРИТИЗАЦИЯ

### Must Have (MVP):
1. ✅ Вход в систему
2. ✅ Главный экран с балансом
3. ✅ Магазин (просмотр + покупка)
4. ✅ Профиль + история транзакций
5. ✅ Навигация

### Should Have (Full Version):
6. ✅ Вклады
7. ✅ AI Помощник
8. ✅ Лидерборд

### Nice to Have:
9. ⭐ Push-уведомления
10. ⭐ Поиск и фильтры
11. ⭐ Графики
12. ⭐ Виджеты
13. ⭐ Биометрия

---

## 📊 TIMELINE (ориентировочно)

```
Неделя 1: Подготовка + Login + Home
├─ День 1-2: Setup проекта, API тестирование
├─ День 3-4: Login screen + Token management
└─ День 5-7: Home screen + Navigation

Неделя 2: Магазин + Профиль (MVP готов!)
├─ День 1-3: Shop (список + категории + покупка)
├─ День 4-5: Profile + Transactions
└─ День 6-7: Полировка MVP, фикс багов

Неделя 3: Вклады + AI
├─ День 1-3: Deposits (список + создание + закрытие)
├─ День 4-7: AI Assistant (чат + подписка + markdown)

Неделя 4: Лидерборд + Полировка
├─ День 1-2: Leaderboard
├─ День 3-5: UI/UX полировка, анимации
└─ День 6-7: Тестирование, багфиксы

Опционально (Неделя 5+): Дополнительные фичи
```

---

## 🔧 ТЕХНИЧЕСКИЙ СТЕК (Рекомендации)

### Обязательно:
- **Kotlin** (100%)
- **Retrofit 2** (API)
- **Kotlin Coroutines + Flow** (async)
- **ViewModel + LiveData/StateFlow** (MVVM)
- **Navigation Component** (навигация)
- **DataStore** (токен)
- **Glide/Coil** (изображения)

### Желательно:
- **Jetpack Compose** (современный UI) или **XML Views**
- **Koin** (DI, проще) или **Dagger Hilt** (мощнее)
- **Room** (кэширование offline)
- **Paging 3** (пагинация)
- **Markwon** (markdown в AI чате)

### Опционально:
- **Firebase** (push, analytics)
- **MPAndroidChart** (графики)
- **WorkManager** (фоновые задачи)

---

## 📝 ЧЕКЛИСТЫ ДЛЯ КАЖДОГО ЭКРАНА

### ✅ Login Screen
- [ ] Валидация полей
- [ ] Показ ошибок
- [ ] Loading state
- [ ] Запоминание токена
- [ ] Auto-login если токен есть

### ✅ Home Screen
- [ ] Баланс отображается
- [ ] Pull-to-refresh
- [ ] Последние транзакции
- [ ] Кнопки навигации работают
- [ ] Loading state

### ✅ Shop Screen
- [ ] Категории загружаются
- [ ] Товары загружаются
- [ ] Изображения работают
- [ ] Фильтр по категории
- [ ] Покупка работает
- [ ] Баланс обновляется
- [ ] Loading/Empty/Error states

### ✅ Profile Screen
- [ ] Данные отображаются
- [ ] История транзакций
- [ ] Выход работает
- [ ] Загрузка аватара

### ✅ Deposits Screen
- [ ] Список вкладов
- [ ] Создание работает
- [ ] Калькулятор прибыли
- [ ] Закрытие работает
- [ ] Баланс обновляется

### ✅ AI Assistant Screen
- [ ] Проверка подписки
- [ ] Покупка подписки
- [ ] Отправка сообщений
- [ ] Получение ответов
- [ ] Markdown рендеринг
- [ ] История чата
- [ ] Автоскролл

### ✅ Leaderboard Screen
- [ ] Топ пользователей
- [ ] Текущий выделен
- [ ] Медали для топ-3
- [ ] Pull-to-refresh

---

## 🚨 ВАЖНЫЕ МОМЕНТЫ

### Безопасность:
- ⚠️ НЕ логировать токены в production
- ⚠️ Хранить токен в зашифрованном DataStore
- ⚠️ Использовать ProGuard/R8
- ⚠️ Валидировать все inputs

### Производительность:
- ⚠️ Не блокировать Main Thread
- ⚠️ Использовать Coroutines правильно
- ⚠️ Освобождать ресурсы (Glide, Retrofit)
- ⚠️ Не создавать memory leaks (ViewModels)

### UX:
- ⚠️ Всегда показывать состояния (Loading/Empty/Error)
- ⚠️ Обрабатывать все ошибки
- ⚠️ Давать feedback пользователю (Snackbar)
- ⚠️ Анимации для плавности

---

## 📞 КОММУНИКАЦИЯ

### Что согласовывать:
1. **Дизайн макеты** - показать mockup перед разработкой
2. **Изменения API** - если нужны новые эндпоинты
3. **Сроки** - реалистичная оценка времени
4. **Приоритеты фич** - что важнее

### Когда обращаться:
- API не работает / возвращает ошибку
- Нужны дополнительные данные
- Найден баг на сервере
- Нужны тестовые аккаунты

---

## 🎉 ГОТОВО!

После выполнения всех этапов у вас будет:
- ✅ Полноценное Android приложение
- ✅ Вход/Выход с токенами
- ✅ Магазин с покупками
- ✅ Вклады с процентами
- ✅ AI чат с markdown
- ✅ Лидерборд
- ✅ Профиль и история
- ✅ Красивый UI/UX
- ✅ Обработка ошибок
- ✅ Offline режим

**API готов. Начинайте разработку!** 🚀

