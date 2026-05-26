# AI Coding Conventions & Best Practices

All code written in this project must adhere to standard architectural boundaries, coding principles (SOLID, KISS, DRY), and Flutter-specific best practices.

---

## 🏛 1. Clean Architecture Boundaries

The project is structured around **Feature-First Clean Architecture**. You must strictly enforce layer isolation:

1. **Domain Layer**:
   - MUST contain pure Dart code only.
   - NO imports of `package:flutter/material.dart` or UI-related packages.
   - Contains business logic (Use Cases), entities, and abstract Repository contracts.
   - MUST NOT depend on the Data layer or the Presentation layer.

2. **Data Layer**:
   - Contains Repository implementations, local/remote Data Sources, and Data Models.
   - Data Models (e.g. serialization/deserialization) must extend or map to Domain Entities.
   - Depends only on the Domain layer and the core utilities.

3. **Presentation Layer**:
   - Contains UI components (Screens, Widgets) and state management (Blocs/Cubits).
   - MUST NOT access Data Sources or Models directly; it must interact with the Domain layer via Use Cases.
   - Blocs/Cubits are injected using `@injectable`.

---

## 🧠 2. Core Coding Principles

### SOLID
* **S (Single Responsibility)**: A class/module should have only one reason to change. Separate UI widgets from business controllers, and data mapping from data fetching.
* **O (Open/Closed)**: Code should be open for extension but closed for modification. Use abstract classes and interfaces for data source implementations.
* **L (Liskov Substitution)**: Subclasses must be substitutable for their superclasses. Repository implementations must fully satisfy their domain repository interfaces.
* **I (Interface Segregation)**: Create small, specific interfaces rather than large, monolithic ones.
* **D (Dependency Inversion)**: High-level modules should not depend on low-level modules; both should depend on abstractions. Depend on Repository interfaces, not Repository implementations.

### KISS (Keep It Simple, Stupid)
* Avoid over-engineering. Do not write complex abstraction layers or generic wrapper classes until there is a clear, immediate requirement.
* Prioritize readability, clear naming, and simple control structures over clever or highly nested syntax.

### DRY (Don't Repeat Yourself)
* Avoid duplicating logic.
* Put shared logic (e.g., API request builders, date formats, theme tokens) into the `core/` folder under appropriate sub-packages (`core/network`, `core/utils`).
* If a visual style or layout is repeated across multiple screens, abstract it into a reusable widget under `core/widgets/` or the feature's `presentation/widgets/` folder.

---

## 💙 3. Flutter & Dart Specific Rules

* **API Deprecations**: Avoid using deprecated APIs. For color opacity, **do not use `color.withOpacity(opacity)`**; instead, use the latest **`color.withValues(alpha: opacity)`** API.
* **State Management (Bloc/Cubit)**:
  - Every screen representing a stateful feature should have a corresponding Cubit or Bloc.
  - Expose states clearly using sealed classes or state objects.
  - Avoid mutating states directly; always emit a new state instance.
* **Dependency Injection**:
  - Register new services, repositories, and blocs using annotations (`@singleton`, `@lazySingleton`, `@injectable`).
  - Always run code generation (`make build-runner`) after modifying DI annotations.
