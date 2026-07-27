# 🐱 Cats App

A Flutter application that allows users to explore cat breeds using **The Cat API**.

Users can search cat breeds by **name** or **country of origin**, view detailed information about each breed, and save their favorite cats locally.

---

## 📱 Features

- Search cat breeds by name.
- Search cat breeds by country of origin.
- View a list of matching cat breeds.
- View detailed information about a selected breed.
- Save and remove favorite breeds.
- View all favorite breeds.
- Responsive loading and error handling.

---

## 📸 Screens

- Home
- Breed Details
- Favorites

---

## 🛠 Built With

- Flutter
- Dart
- Provider
- Clean Architecture
- Dio
- The Cat API

---

## 📂 Project Architecture

The project follows **Clean Architecture** to separate responsibilities into different layers.

```
lib/
│
├── core/
│   ├── constants/
│   ├── errors/
│   ├── dependency_injection.dart
│   └── ...
│
├── data/
│   ├── datasource/
│   ├── models/
│   └── repositories/
│
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
│
├── presentation/
│   ├── providers/
│   ├── screens/
│   └── widgets/
│
└── main.dart
```

---

## 🔍 Search

Users can filter breeds by:

- Breed name
- Country of origin

---

## ❤️ Favorites

Users can:

- Add a breed to favorites.
- Remove a breed from favorites.
- View the complete favorites list.

Favorites are stored locally.

---

## 🌐 API

This project consumes data from:

**The Cat API**

https://thecatapi.com/

API Documentation:

https://developers.thecatapi.com/

---

## 🚀 Getting Started

Clone the repository

```bash
git clone https://github.com/JeanSantacruz/cats-app.git
```

Install dependencies

```bash
flutter pub get
```

Run the application

```bash
flutter run
```

---

## 🧪 Testing

Run unit tests with:

```bash
flutter test
```

---

## 📋 Future Improvements

- Pagination
- Infinite scrolling
- Search suggestions
- Offline cache
- Dark mode
- Animations

---

## 👨‍💻 Author

Jean Santacruz