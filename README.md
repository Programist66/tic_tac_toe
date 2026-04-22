# ❌⭕ Tic-Tac-Toe Client (Flutter)

Клиентская часть сетевой игры "Крестики-Нолики" на поле 25x25. Приложение построено с использованием современных подходов к разработке на Flutter, обеспечивая масштабируемость и легкость тестирования.

## 🚀 Особенности проекта

- **Стек:** Flutter (Desktop Windows / Android).
- **Архитектура:** Clean Architecture (разделение на Data, Domain и Presentation слои).
- **State Management:** [flutter_bloc](https://pub.dev/packages/flutter_bloc) — предсказуемое состояние игры.
- **Dependency Injection:** [get_it](https://pub.dev/packages/get_it) — управление зависимостями.
- **UI:** Адаптивное игровое поле 25x25, система чата в реальном времени и индикация ходов.

---

## 🛠 Подготовка к запуску

Перед началом убедитесь, что у вас установлена последняя стабильная версия Flutter и настроена среда разработки для Windows.

### 1. Требования

- **Flutter SDK:** `>=3.0.0`
- **Visual Studio 2022:** (с установленной рабочей нагрузкой "Desktop development with C++")
- **Сервер:** Запущенный [C# Server проекта](https://github.com/Programist66/Game.Server).

### 2. Загрузка проекта

```bash
git clone [https://github.com/Programist66/tic_tac_toe.git](https://github.com/Programist66/tic_tac_toe.git)
cd tic_tac_toe
```

### 3. Очистка и установка зависимостей
Крайне важно выполнить очистку, если проект перемещался между папками (особенно если в путях была кириллица):

```bash
flutter clean
flutter pub get
```

### 4. Запуск приложения
* **Вариант А: Windows (Рекомендуется)**
    Поскольку проект использует сырые TCP-сокеты (dart:io), Windows-версия является наиболее стабильной для тестирования.
    ```bash
    flutter run -d windows
    ```

* **Вариант Б: Android**
    Убедитесь, что сервер и устройство находятся в одной локальной сети
    ```bash
    flutter run -d android
    ```

