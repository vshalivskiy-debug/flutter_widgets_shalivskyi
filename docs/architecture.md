# Архітектура Flutter-застосунку

## 1. Дерево віджетів

```mermaid
graph TD
    A[MyApp] --> B[HomeScreen]
    B --> C[ProfileWidget]
    B --> D[CustomButton]
    B --> E[AnimatedCounter]
    B --> F[ProductCard]
```

## 2. Управління станом

```mermaid
graph TD
    A[HomeScreen] --> B[AppState]
    B --> C[ChangeNotifier]
    B --> D[AnimatedCounter]
    B --> E[ProductCard]
    D --> F[Counter]
    E --> G[CartCount]
    E --> H[IsFavorite]
```

## 3. Опис архітектури

Застосунок має модульну структуру.
Інтерфейс розділено на окремі віджети.
Управління станом реалізовано через AppState
та ChangeNotifier.
Модель зберігає значення лічильника,
кількість товарів у кошику та стан обраного.