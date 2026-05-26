# Commit Message Convention

All commit messages in this project must follow the Conventional Commits specification.

## Format

```text
<type>(<scope>): <short summary>

[optional body]

[optional footer]
```

### Types

* `feat`: New feature
* `fix`: Bug fix
* `docs`: Documentation changes
* `style`: Formatting/code style (no logic changes)
* `refactor`: Reorganizing code (no features/bug fixes)
* `test`: Adding or modifying tests
* `chore`: Maintenance tasks (dependency updates, build scripts, CI/CD)

### Rules
* **Scope**: Always specify the scope in parentheses (e.g., `auth`, `router`, `network`, `splash`) to indicate what area of the codebase is affected.
* **Length**: The title (first line) should be 72 characters or less.
- **Reference**: Reference ticket or issue numbers in the footer (e.g., `Closes #123` or `Ref: PRJ-456`).

### Examples

#### Simple Commit
```text
feat(auth): add JWT validation
```

#### Detailed Commit
```text
feat(auth): add JWT validation

Implement JWT validation middleware for login flow.
Closes #123
```
