Даний проєкт демонструє розширені можливості мережевої взаємодії у Flutter.  
У застосунку реалізовано роботу з HTTP API, GraphQL, WebSocket та JWT авторизацією.

Основні можливості
- HTTP клієнт на базі **Dio**
- Використання **Interceptors**
- Імітація **JWT авторизації**
- Робота з **GraphQL API**
- **WebSocket** real-time комунікація
- Централізована **обробка помилок**
- Простий **dashboard UI** для демонстрації можливостей

Технології
У проєкті використано:
- Flutter
- Dio
- GraphQL Flutter
- WebSocket (dart:io)
- Material UI

Архітектура проєкту
lib/
│
├── main.dart
│
├── core/
│ ├── network/
│ │ ├── dio_client.dart
│ │ └── interceptors/
│ │ ├── auth_interceptor.dart
│ │ ├── logging_interceptor.dart
│ │ └── error_interceptor.dart
│ │
│ └── storage/
│ └── token_storage.dart
│
├── features/
│ ├── auth/
│ │ └── auth_service.dart
│ │
│ ├── graphql/
│ │ └── graphql_service.dart
│ │
│ └── websocket/
│ └── websocket_service.dart
│
└── shared/
├── models/
│ └── user.dart
├── services/
│ └── api_service.dart
└── widgets/
├── user_card.dart
└── loading_widget.dart

Опис функціоналу
1. Авторизація (JWT)
При натисканні кнопки **Login** виконується імітація авторизації користувача.  
Після успішного входу створюється та зберігається JWT токен.
Токен автоматично додається до HTTP запитів через **AuthInterceptor**.

2. HTTP запити (Dio)
Для роботи з REST API використовується бібліотека **Dio**, яка дозволяє:
- налаштовувати таймаути
- використовувати interceptors
- централізовано обробляти помилки
- логувати запити та відповіді

3. GraphQL
GraphQL клієнт використовується для отримання списку країн через GraphQL API.
Можливості:
- виконання GraphQL queries
- кешування даних
- робота з результатами через `GraphQLClient`

4. WebSocket
WebSocket використовується для реалізації **real-time чату**.
Можливості:
- встановлення WebSocket з'єднання
- надсилання повідомлень
- отримання повідомлень у реальному часі
- відображення їх у чаті

5. Інтерфейс користувача
UI реалізовано у вигляді **dashboard сторінки**, яка містить:
- Header з інформацією про застосунок
- Статус мережевих операцій
- Кнопки керування:
    - Login
    - GraphQL
    - WebSocket
- Список даних GraphQL
- WebSocket чат