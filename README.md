# 📱 Maya Assessment Exam – Flutter Application

## 🚀 Overview

This project is a **Flutter-based mobile application** developed as part of my Maya Assessment exam. It demonstrates my ability to build scalable, maintainable, and testable applications using modern Flutter technologies and best practices.

I implemented **Clean Architecture**, structured as:

```id="n3y8rm"
UI → Bloc → UseCase → Repository
```

This ensures clear separation of concerns, testability, and long-term maintainability.

---

## 🛠️ Tech Stack

The project integrates the following tools and frameworks:

* **Flutter** – UI framework
* **Bloc** – State management
* **GetIt** – Dependency injection
* **Freezed** – Immutable models & union types
* **Drift** – Local database (offline-first support)
* **Dio** – Network requests
* **GoRouter** – Navigation
* **Either (either_dart)** – Functional error handling
* **Mocktail** – Mocking for tests
* **bloc_test** – Bloc unit testing

---

## 🧱 Architecture

The app follows **Clean Architecture**, ensuring each layer has a clear responsibility:

* **UI Layer** – Widgets & presentation logic
* **Bloc Layer** – State management and event handling
* **UseCase Layer** – Business logic
* **Repository Layer** – Data handling (API + local DB)

---

## 🎨 UI/UX

For the UI design, I utilized **Figma Make** to generate a clean and modern interface that I could efficiently implement in Flutter.

This highlights my ability to:

* Leverage **AI tools in development workflows**
* Translate designs into functional UI
* Build reusable and scalable UI components

---

## 📱 Features & Screens

The app contains fully working screens:

### 🔐 Login Screen

* Default credentials:

  * **Username:** `davedecastro`
  * **Password:** `Password123`
* Includes **input validation**:

  * Fields cannot be empty
  * Proper credential validation before login
* Implemented using Clean Architecture
* Successfully logs in and saves the user to the **local database**

---

### 🏠 Dashboard Screen

* Fetches the user from **local DB**
* Checks for **internet connectivity**
* If online:

  * Fetches todos from the API
  * Maps them into transactions
  * Syncs them with the **local database**
* If offline:

  * Falls back to locally stored data
* Displays:

  * Current balance
  * Most recent transaction
* Ensures the UI always reflects the **latest available synced data**

---

### 💸 Send Money Screen

* Fetches user balance from **local DB**
* Includes validation:

  * Cannot be empty
  * Cannot be zero
  * Cannot exceed current balance
* On success:

  * Saves transaction locally
  * Updates user balance
  * Shows **Bottom Sheet confirmation**
  * Allows navigation back to Dashboard with updated data

---

### 📄 Transaction History Screen

* Fetches data from **API (todos endpoint)**
* Maps API data → Transaction model
* Saves results into **local database (syncing behavior)**

**Important behavior:**

* Does **NOT override manually created transactions**
* Maintains a consistent local transaction history

---

## ⚠️ Error Handling

All screens include proper error handling:

* API failures
* Empty states
* Validation errors
* Local database issues

This ensures a **robust and user-friendly experience**.

---

## 🧪 Testing

The project includes comprehensive testing:

* ✅ **Unit Tests**

  * UseCases
  * Bloc logic

* ✅ **Widget Tests**

  * Screen rendering
  * UI behavior

Testing tools used:

* `mocktail`
* `bloc_test`

---

## 🎬 Demo

Below is a demo of the application showcasing the main features:

```id="g1v9ka"
[Maya Assessment Demo](https://github.com/user-attachments/assets/675a6c80-16e5-4ed5-9909-a13eb53348ad)
)
```

---

## ⏱️ Development Time

The project took approximately **32 hours** to complete.

This time was intentionally invested to:

* Properly implement **Clean Architecture**
* Build **reusable components**
* Integrate **modern Flutter tools**
* Ensure **test coverage**
* Deliver a polished and scalable solution

---

## 💡 Key Highlights

* Clean Architecture implementation
* Offline-first approach using local DB
* API-to-local syncing strategy
* Strong validation and error handling
* Use of AI tools (Figma Make) in UI design
* Full test coverage (Bloc, UseCase, Widget)

---

## 📌 Conclusion

This project showcases my ability to:

* Build production-ready Flutter applications
* Apply scalable architecture patterns
* Write testable and maintainable code
* Leverage modern tools and AI-assisted workflows

---
