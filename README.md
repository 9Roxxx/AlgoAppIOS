# 📱 Астрокоины - Flutter App для iOS

Мобильное приложение для магазина Астрокоины, написанное на Flutter с интеграцией API вашего магазина algoritmika25.store.

## 🚀 Особенности

- ✅ **Аутентификация** - вход с использованием Token Authentication
- ✅ **Профиль** - просмотр баланса и информации о пользователе
- ✅ **Магазин** - просмотр и покупка товаров
- ✅ **Вклады** - создание депозитов и отслеживание прибыли
- ✅ **AI Помощник** - чат с AI с поддержкой Markdown
- ✅ **Лидерборд** - таблица лидеров по балансу
- ✅ **История транзакций** - полная история всех операций
- ✅ **Красивый UI** - современный Material Design 3

## 📋 Требования

- Flutter SDK 3.0.0 или выше
- Dart 3.0.0 или выше
- iOS 12.0 или выше (для iOS)
- Xcode 14+ (для сборки iOS)

## 🔧 Установка и запуск

### 1. Клонирование репозитория

Если у вас еще нет проекта:
```bash
git clone <repository-url>
cd AlgoAppIOS
```

### 2. Установка зависимостей

```bash
flutter pub get
```

### 3. Настройка iOS

```bash
cd ios
pod install
cd ..
```

### 4. Запуск приложения

**На эмуляторе iOS:**
```bash
flutter run
```

**На физическом устройстве:**
```bash
flutter run -d <device-id>
```

Чтобы посмотреть список доступных устройств:
```bash
flutter devices
```

## 📱 Структура проекта

```
lib/
├── config/           # Конфигурация приложения
│   └── app_config.dart
├── models/           # Модели данных
│   ├── user.dart
│   ├── profile.dart
│   ├── product.dart
│   ├── transaction.dart
│   ├── deposit.dart
│   └── ai_message.dart
├── providers/        # State Management (Provider)
│   ├── auth_provider.dart
│   ├── profile_provider.dart
│   ├── shop_provider.dart
│   ├── deposit_provider.dart
│   └── ai_provider.dart
├── router/           # Навигация (GoRouter)
│   └── app_router.dart
├── screens/          # Экраны приложения
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── main_screen.dart
│   ├── home_screen.dart
│   ├── shop_screen.dart
│   ├── deposits_screen.dart
│   ├── ai_chat_screen.dart
│   ├── profile_screen.dart
│   ├── transactions_screen.dart
│   └── leaderboard_screen.dart
├── services/         # Сервисы для работы с API
│   ├── api_service.dart
│   └── auth_service.dart
├── widgets/          # Переиспользуемые виджеты
│   ├── balance_card.dart
│   ├── transaction_list_item.dart
│   ├── product_card.dart
│   └── deposit_card.dart
└── main.dart         # Точка входа
```

## 🔑 API Конфигурация

API настроен в файле `lib/config/app_config.dart`:

```dart
static const String apiBaseUrl = 'https://algoritmika25.store/api/';
```

Если нужно изменить базовый URL API, отредактируйте этот файл.

## 🧪 Тестовые данные

Для тестирования используйте следующие данные:

**Ученик:**
- Логин: `test_student`
- Пароль: `Test123456!`

**Учитель:**
- Логин: `test_teacher`
- Пароль: `Test123456!`

## 📦 Основные зависимости

- **provider** - State Management
- **go_router** - Навигация
- **http** - HTTP запросы
- **shared_preferences** - Локальное хранилище
- **cached_network_image** - Кэширование изображений
- **flutter_markdown** - Отображение Markdown
- **intl** - Интернационализация и форматирование

## 🎨 Функциональность

### Аутентификация
- Вход по логину/паролю
- Автоматический вход при наличии токена
- Безопасное хранение токена

### Главная страница
- Отображение баланса
- Быстрые действия
- Последние транзакции

### Магазин
- Категории товаров
- Просмотр товаров
- Покупка с подтверждением
- Обновление баланса

### Вклады
- Создание вкладов
- Калькулятор прибыли
- Отслеживание активных вкладов
- Закрытие вкладов

### AI Помощник
- Покупка подписки (2 AC за 24 часа)
- Чат с AI
- Поддержка Markdown форматирования
- История сообщений

### Профиль
- Информация о пользователе
- История транзакций
- Таблица лидеров
- Выход из аккаунта

## 🔨 Сборка для продакшена

### iOS

1. Откройте проект в Xcode:
```bash
open ios/Runner.xcworkspace
```

2. Настройте Bundle Identifier и подписание

3. Соберите проект:
```bash
flutter build ios --release
```

4. Загрузите в App Store через Xcode

## 🐛 Отладка

Для просмотра логов:
```bash
flutter logs
```

Для запуска в режиме отладки:
```bash
flutter run --debug
```

## 📝 TODO

- [ ] Добавить push-уведомления
- [ ] Добавить поиск товаров
- [ ] Добавить фильтры в магазине
- [ ] Добавить темную тему
- [ ] Добавить биометрическую аутентификацию
- [ ] Добавить offline режим

## 🤝 Поддержка

При возникновении проблем:
1. Проверьте подключение к API
2. Убедитесь, что все зависимости установлены
3. Проверьте логи приложения

## 📄 Лицензия

Это приложение создано специально для магазина Астрокоины.

## 🎉 Готово!

Приложение полностью готово к использованию! Запустите его и протестируйте все функции.

---

**API Документация:** См. файлы `README_API.md` и `QUICKSTART_API.md`

**Автор:** Разработано для algoritmika25.store

