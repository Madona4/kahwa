# ☕ Kahwa

A Flutter coffee shop application with two flavors: a **User** app for browsing the menu and placing orders, and an **Owner** app for managing the menu and following incoming orders in real time.

This is my graduation project for the Flutter diploma.

## 📱 Screenshots

|   Splash    |   Sign In    | Coffees | Favourites |
|:-----------:|:------------:| :---: | :---: |
| ![Splash](screenshots/splash.png) | ![Sign In](screenshots/sign-in.png) | ![Coffees](screenshots/coffees.png) | ![Favourites](screenshots/favourites.png) |

| Cart | Owner Orders |   Add Coffee    | Categories |
| :---: | :---: |:---------------:| :---: |
| ![Cart](screenshots/cart.png) | ![Owner Orders](screenshots/owner_orders.png) | ![Add Coffee](screenshots/owner_add_coffee.png) | ![Categories](screenshots/owner-categories.png) |

## ✨ Features

### User flavor
- Splash screen with an animated intro.
- Authentication: sign up and sign in with Firebase Auth.
- Bottom navigation with three tabs: Home (coffees), Favorites, and Cart.
- Coffees: browse the menu, search by name, and filter by category.
- Favourites: mark/unmark coffees with a heart button and view them in a dedicated tab.
- Cart & Orders: add coffees to the cart, increase/decrease quantities, see the order summary, and confirm the order.

### Owner flavor
- Orders dashboard: incoming orders appear in real time, and the owner can mark each one as done.
- Manage categories: add and delete categories.
- Manage coffees: add and delete coffees.

### App states
Data screens handle **Loading**, **Success**, **Error**, and **Empty** states.

## 🏗️ Architecture

The project follows **Clean Architecture**, organized by feature. Features that deal with data (authentication, categories, coffees, orders) are split into three layers:

```
lib/
├── core/
│   ├── di.dart                 # Dependency injection with get_it
│   └── result.dart             # Result<T> wrapper: Success / Failure
├── flavors/
│   ├── flavor_widget.dart      # Decides the first screen per flavor
│   ├── main_owner.dart         # Owner entry point
│   └── main_user.dart          # User entry point
├── firebase_options.dart
└── features/
    ├── authentication/
    ├── categories/
    ├── Coffees/
    ├── orders/
    ├── favourites/             # presentation only (Cubit + view)
    └── splash/                 # presentation only
```

Each data-driven feature looks like this:

```
feature/
├── data/
│   ├── data source/
│   │   ├── local/              # Hive (coffees menu cache)
│   │   └── remote/firebase/    # Firestore data source (abstract + impl)
│   ├── model/                  # Models (toJson / fromJson)
│   └── repo/                   # Repository implementation
├── domain/
│   ├── entities/               # Pure Dart entities
│   ├── repo/                   # Repository contract (abstract)
│   └── useCase/                # One use case per action (add, get, update, delete)
└── presentation/
    ├── manager/                # Cubit + State
    └── view/                   # Screens and widgets
```

- **Presentation:** screens and widgets listen to Cubit states and react to them.
- **Domain:** pure Dart: entities, repository contracts, and use cases. It does not depend on Flutter or Firebase.
- **Data:** models, Firestore and Hive data sources, and repository implementations.
- **Repository Pattern:** the domain layer depends on abstract repositories, and the data layer implements them.
- **Error handling:** repositories wrap data source calls in try/catch and return a `Result<T>` (Success or Failure), which the Cubits turn into UI states.
- **Dependency Injection:** data sources, repositories, use cases, and Cubits are registered with `get_it` in `lib/core/di.dart`.

## 🛠️ Technologies Used

| Purpose | Technology |
| --- | --- |
| Framework | Flutter / Dart |
| State management | flutter_bloc (Cubit) |
| Dependency injection | get_it |
| Remote data source | Firebase Cloud Firestore |
| Authentication | Firebase Auth |
| Local storage | Hive (hive, hive_flutter) |
| Value comparison | equatable |
| Image caching | cached_network_image |

### Local storage
The coffee menu is cached locally with Hive (`MenuLocalDataSource`): coffees are saved to a Hive box and can be read back from it. The cache is versioned and gets rebuilt when the version changes.

### Flavors
Two Android product flavors, each with its own entry point, application ID suffix, and app name:

| Flavor | Entry point | Application ID | App name | First screen |
| --- | --- | --- | --- | --- |
| user | `lib/flavors/main_user.dart` | `<base>.user` | Flavor User | Sign in |
| owner | `lib/flavors/main_owner.dart` | `<base>.owner` | Flavor Owner | Orders dashboard |

## ▶️ How to Run

1. Make sure Flutter is installed, then get the packages:
```bash
flutter pub get
```

2. Run the User app:
```bash
flutter run --flavor user -t lib/flavors/main_user.dart
```

3. Run the Owner app:
```bash
flutter run --flavor owner -t lib/flavors/main_owner.dart
```

The project is already connected to a Firebase project (`firebase_options.dart` and `google-services.json`).

## 📝 Important Notes

- `lib/main.dart` is the default Flutter entry point and is not used; always run through one of the flavor entry points above.
- Orders are created with the status `pending`, and the owner can mark them as done.
- A delivery fee is added on top of the cart subtotal when an order is placed.
- Favourites are kept in the app state (`FavoritesCubit`) during the session.

## 👩‍💻 Author

**Madona** · [GitHub](https://github.com/Madona4)
