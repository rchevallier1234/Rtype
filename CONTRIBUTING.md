# Contributing

### Commit Message Header

    <type>(<scope>): <short summary>
    │       │             │
    │       │             └─⫸ Summary in present tense. Not capitalized. No period at the end.
    │       │
    │       └─⫸ Commit Scope: client|server|ecs|network|editor|config|build|ci|docs|tests|repo
    │
    └─⫸ Commit Type: build|ci|docs|feat|fix|perf|refactor|test

The `<type>` and `<summary>` fields are mandatory, the `(<scope>)` field is optional.

#### Type

Must be one of the following:

- `build`: Changes that affect the build system or external dependencies (example scopes: cmake, make, vcpkg)
- `ci`: Changes to our CI configuration files and scripts (example: GitHub Actions)
- `docs`: Documentation only changes
- `feat`: A new feature
- `fix`: A bug fix
- `perf`: A code change that improves performance
- `refactor`: A code change that neither fixes a bug nor adds a feature
- `test`: Adding missing tests or correcting existing tests

#### Scope

The scope should be the part of the project affected (as perceived by the person reading the changelog generated from commit messages).

The following is the list of supported scopes:

- `client`: Client launcher, Mediator, or engines (`GameEngine`, `RenderingEngine`, `AudioEngine`, `PhysicEngine`, `NetworkEngine`)
- `server`: Authoritative UDP server and game logic
- `ecs`: Shared ECS (`Registry`, `sparse_array`, components, systems)
- `network`: Binary protocol and networking layer
- `editor`: Standalone scene/level editor (`r-type_asset_editor`)
- `config`: Configuration files under `config/`
- `build`: `Makefile`, CMake configurations, and installers
- `ci`: GitHub Actions workflows
- `docs`: Documentation files
- `tests`: Unit tests
- `repo`: Repository-wide maintenance
- `none/empty string`: useful for changes across the whole project (e.g., `test` or `docs`).

#### Summary

Use the summary field to provide a succinct description of the change:

- Use the imperative, present tense: "change" not "changed" nor "changes".
- Don't capitalize the first letter.
- No dot (.) at the end.

### Commit Message Body

Use the imperative, present tense, just like in the summary: "fix" not "fixed" nor "fixes".

Explain the motivation for the change. You can include a comparison of the previous behavior with the new behavior to illustrate the impact of the change.

---

### Code Formatting

We use `clang-format` for code formatting. Here's the `.clang-format` configuration:

```yaml
BasedOnStyle: LLVM
IndentWidth: 4
UseTab: Never
ColumnLimit: 110
AlignAfterOpenBracket: Align
BraceWrapping:
  AfterClass: true
  AfterControlStatement: false
  AfterEnum: true
  AfterFunction: true
  AfterNamespace: true
  AfterStruct: true
  BeforeCatch: true
  BeforeElse: true
  SplitEmptyFunction: false
  SplitEmptyRecord: false
  SplitEmptyNamespace: false
BreakBeforeBinaryOperators: NonAssignment
CommentPragmas: '^ IWYU pragma:'
SortIncludes: false
PointerAlignment: Left
AlignConsecutiveAssignments: true
AllowShortFunctionsOnASingleLine: None
BinPackParameters: false
SpaceBeforeParens: ControlStatements
AllowShortIfStatementsOnASingleLine: true
IncludeBlocks: Regroup
IncludeCategories:
  - Regex: '.*'
    Priority: 1
IndentAccessModifiers: true
AccessModifierOffset: -4
NamespaceIndentation: All
```

---
