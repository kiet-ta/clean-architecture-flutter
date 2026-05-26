# AI DevOps Rules & Conventions

To maintain a clean and trace-friendly repository history, all Git operations (branching, commits, and pull requests) must comply with these guidelines.

---

## 🌿 1. Branch Naming Convention

Branches must follow the pattern:
```text
<type>/<ticket-id>-<short-description>
```
* **Case**: Always use **kebab-case** or **snake-case** (lowercase letters only).
* **Ticket ID**: Must include the task or issue ID (e.g. `PRJ-123`).
* **Types**:
  - `feat` or `feature`: New features (e.g., `feat/PRJ-123-add-login-api`).
  - `fix` or `bugfix`: Bug fixes (e.g., `fix/PRJ-456-token-expiration`).
  - `refactor`: Refactoring without functional changes (e.g., `refactor/PRJ-789-clean-network-client`).
  - `chore`: Maintenance tasks (e.g., `chore/PRJ-012-upgrade-dependencies`).
  - `docs`: Documentation changes (e.g., `docs/PRJ-999-update-architecture-doc`).

---

## 💬 2. Commit Message Convention (Conventional Commits)

Commit messages must follow the standard Conventional Commits format:
```text
<type>(<scope>): <short summary>

[optional body]

[optional footer]
```
* **Title constraints**: The first line must be **72 characters or less**.
* **Scope**: Always specify the target module (e.g., `auth`, `router`, `network`, `splash`).
* **Footer**: If the commit resolves an issue or ticket, reference it at the bottom (e.g., `Closes #123` or `Ref: PRJ-123`).

### Allowed Types:
* `feat`: New feature.
* `fix`: Bug fix.
* `docs`: Documentation changes.
* `style`: Code style changes (formatting, spacing) without logic changes.
* `refactor`: Reorganizing code without adding features or fixing bugs.
* `test`: Adding or modifying tests.
* `chore`: Build system, CI/CD, or dependency updates.

---

## 🔀 3. Pull Request (PR) Policy

* **Target Branch**: Never open a PR directly into `main` or `master`. All PRs must target `develop` or the current `release` branch.
* **PR Title Format**: `[Type][Scope] Short description` (e.g., `[Feature][Auth] Add JWT validation`).
* **Reviews**:
  - A PR requires at least 1-2 positive approvals from reviewers before it can be merged.
* **PR Checklist**:
  - [ ] Code has been successfully formatted and statically analyzed.
  - [ ] All unit and widget tests pass.
  - [ ] Documentation (like `system_architecture.md`) has been updated if structural changes were introduced.
  - [ ] Related issues or tickets are linked in the description.
