# Claude Developer Rules & Commands

This file defines the commands and guidelines for working on the `swd_project` Flutter application.

---

## 🛠 Commands

* **Initialize/Get dependencies**: `flutter pub get`
* **Clean dependencies**: `flutter clean`
* **Code Generation (Build Runner)**: `dart run build_runner build --delete-conflicting-outputs`
* **Run Static Analysis**: `flutter analyze` or `make analyze`
* **Run Unit/Widget Tests**: `flutter test` or `make test`
* **Setup Git Pre-Push Hook**: `make setup-hooks`

---

## 📌 Development Workflow & Architectural Rules

You must follow the modular rules defined in the `.ai-rules/` directory:

1. **SDLC Planning & Questions**: You MUST plan first before making code edits. Compare at least 2 solutions with trade-offs and ask at least 3 clarifying questions.
   * Details in: [.ai-rules/sdlc_workflow.md](file:///.ai-rules/sdlc_workflow.md)
2. **Coding Style (KISS, DRY, SOLID)**: Adhere strictly to Clean Architecture boundaries and Flutter-specific rules (e.g. use `.withValues()` instead of deprecated `.withOpacity()`).
   * Details in: [.ai-rules/coding_conventions.md](file:///.ai-rules/coding_conventions.md)
3. **DevOps & Branch/Commit Naming**: Use kebab-case/snake-case for branches with ticket IDs. Follow Conventional Commits format under 72 chars.
   * Details in: [.ai-rules/devops.md](file:///.ai-rules/devops.md)
