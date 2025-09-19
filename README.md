# NexLab - Mobile Test - Doan Quoc Thong

## 1. Platform:

### What is Flutter?
- Flutter is an open-source UI SDK from Google for building mobile, website, and desktop app from a single codebase using Dart language.

### How does Flutter work?
- Flutter renders every pixel using the Skia engine. Dart compiles to native machine code, so the app runs with near-native performance without depending on another widgets.

## 2. Source code:

- Source controls i used: Git, Github
- Common git command i often use:
  ```bash
  git init
  git clone <url>
  git add .
  git commit -m "add the features Login and Register"
  git push origin main
  git pull origin main
  git checkout -b feature
  git merge feature
  git status
## 3. Structure & Architecture

### What's BLoC pattern?
- BLoC (Business Logic Component) separates UI from business logic
- Flow: **UI sends Event → BLoC processes → emits State → UI listens and rebuilds**
- It uses **Streams** for reactive, one-way data flow

## What-s MVVM pattern?
- MVVM (Model–View–ViewModel) is an architectural pattern that separates the UI from the application logic.
- **Model:** Holds the data and business logic.
- **View:** Displays the data and handles user interactions.
- **ViewModel:** Acts as a bridge between View and Model, exposing observable state and handling user actions.
### BLoC vs MVVM
| Aspect        | BLoC                                      | MVVM                                      |
|---------------|-------------------------------------------|-------------------------------------------|
| Data Flow     | One-way (Event → State)                   | Two-way binding possible (View ↔ ViewModel)|
| Typical Tools | `flutter_bloc`, Streams                   | `Provider`, `ChangeNotifier`, `Riverpod`  |
| Boilerplate   | More ceremony with events and states      | Usually less code, simpler to start       |
| Similarities  | Both clearly separate UI from business logic and make testing easier |

## 4. Good to Have

### What’s clean code architecture?
- **Definition:** A way of structuring a project into clear, independent layers—commonly **Presentation**, **Domain**, and **Data**.
- **Goal:** High testability, easy maintenance, and flexibility for future changes.
- **Key idea:** Inner layers (domain/business rules) are independent of outer layers (UI, frameworks).
- **Benefit:** You can change UI or database without affecting core business logic.

### What's reactive programming?
- **Definition:** A programming paradigm centered around **data streams** and the propagation of changes.
- **In Flutter:** Streams, `StreamBuilder`, and libraries like `rxdart` or `flutter_bloc` are reactive.
- **Concept:** Instead of polling for changes, your app reacts automatically when data updates.

### Can we apply MVVM or BLoC with clean code architecture?
- **Yes.**
    - **BLoC + Clean Architecture:**
        - Use BLoC in the Presentation layer.
        - Domain layer contains use cases and entities.
        - Data layer provides repositories and API access.
    - **MVVM + Clean Architecture:**
        - ViewModel sits in the Presentation layer.
        - Same domain/data separation applies.
- **Advantage:** Combining them keeps UI logic thin and business logic reusable and well-tested.

## Account to login
- Email: email1
- Password: 123456
## Picture product

<img src="img.png" alt="img" width="200" style="margin-bottom:8px;"> <img src="img_1.png" alt="img_1" width="200">


