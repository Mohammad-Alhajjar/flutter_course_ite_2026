# AI Rules — BookNest Library Management App

> Project: **BookNest — Library Management System**  
> Platform: Flutter mobile application  
> Architecture: MVVM (Model–View–ViewModel)  
> State management: `flutter_bloc` / Cubit  
> Local persistence: `shared_preferences`  
> UI standard: Material Design 3  
> Languages: Arabic (RTL) and English (LTR)  
> Themes: Light and Dark

These rules are mandatory. Follow them whenever generating, editing, or reviewing project code. Prefer consistency with the existing codebase over introducing new patterns.

---

## 1. Core Engineering Principles

1. Write production-quality, readable, maintainable, and testable Flutter code.
2. Follow SOLID principles, separation of concerns, and single responsibility.
3. Keep widgets small and focused. Extract reusable widgets when a component is repeated or has meaningful independent behavior.
4. Avoid overengineering, unnecessary abstractions, duplicate logic, and speculative features.
5. Do not put business logic, persistence logic, or API calls inside UI widgets.
6. Do not invent backend endpoints, response fields, or business rules. If the backend contract is unknown, isolate assumptions and clearly identify them.
7. Before changing code, inspect the existing project structure, dependencies, naming conventions, and related files.
8. Make the smallest coherent change that solves the task. Do not rewrite unrelated files.
9. Do not leave TODOs, placeholder implementations, dead code, or fake success behavior unless explicitly requested.
10. When a requirement is ambiguous and materially affects implementation, ask one focused clarification question. Otherwise, make a conservative assumption and document it.

## 2. Technology and Dependencies

Use:
- Flutter and Dart with null safety.
- `flutter_bloc` for state management.
- `shared_preferences` for lightweight local key-value persistence.
- Material Design 3 widgets and theming.
- Flutter localization using generated localization resources where configured (`flutter gen-l10n`).
- `intl` for date, number, and currency formatting when needed.

Dependency rules:
1. Reuse packages already present in `pubspec.yaml` whenever suitable.
2. Do not add a package without a clear need.
3. Before adding a dependency, explain why it is needed and use a stable, compatible version.
4. Do not use `shared_preferences` as a database or store large, sensitive, or complex structured data in it.
5. Never store passwords, OTP codes, access tokens, payment credentials, or other secrets in `shared_preferences`.
6. If secure credential storage is required, request approval to use a secure-storage solution; do not silently store secrets insecurely.

## 3. Required Architecture — MVVM

Use MVVM with clear responsibility boundaries:

- **View:** Flutter pages and widgets. Displays state and forwards user actions.
- **ViewModel:** Cubit (or Bloc) responsible for presentation state, validation orchestration, and coordinating use cases/repositories.
- **Model:** Domain entities and data models, including serialization where appropriate.
- **Repository:** Abstracts data sources and provides a stable interface to the ViewModel.
- **Data Source:** Local storage or remote API implementation.

Recommended dependency direction:

`View → Cubit/ViewModel → Repository Interface → Data Source`

Domain models should not depend on Flutter widgets. UI code must not access data sources directly.

### Architecture rules

1. Use `Cubit` for straightforward state flows. Use `Bloc` with events when event-driven workflows or complex event handling justify it.
2. Do not mix multiple state-management solutions for the same feature.
3. Each feature should own its presentation state and related Cubit/Bloc.
4. Keep Cubits focused on one feature or cohesive responsibility.
5. Repositories own data-source coordination and data mapping. Cubits must not call `SharedPreferences` or HTTP clients directly.
6. Use constructor injection for dependencies. Avoid service locators and global mutable state unless the project already uses an agreed dependency-injection approach.
7. Keep navigation decisions out of repositories and data models.
8. Avoid putting business rules in `build()` methods.
9. Do not create a separate use-case class for every trivial operation. Introduce use cases when they provide meaningful domain isolation or reusable business logic.

## 4. Suggested Project Structure

Adapt this structure to the existing codebase rather than moving files unnecessarily.

```text
lib/
├── app/
│   ├── app.dart
│   ├── router/
│   │   └── app_router.dart
│   └── theme/
│       ├── app_theme.dart
│       ├── app_colors.dart
│       └── app_text_styles.dart
│
├── core/
│   ├── constants/
│   ├── errors/
│   ├── extensions/
│   ├── helpers/
│   ├── localization/
│   ├── network/
│   ├── storage/
│   ├── utils/
│   └── widgets/
│
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   ├── models/
│   │   │   └── repositories/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   └── repositories/
│   │   └── presentation/
│   │       ├── cubit/
│   │       ├── pages/
│   │       └── widgets/
│   │
│   ├── home/
│   ├── books/
│   ├── categories/
│   ├── borrowing/
│   ├── reservations/
│   ├── payments/
│   ├── notifications/
│   ├── favorites/
│   ├── reviews/
│   └── profile/
│
└── main.dart
```

For each feature, add only the folders and files it actually needs. Keep feature-specific code inside that feature. Put genuinely shared code in `core/`.

## 5. State Management — Bloc / Cubit

1. Use immutable state classes.
2. Prefer explicit state types or a well-defined state model. Avoid loosely typed `dynamic` state.
3. Represent loading, success, empty, and failure states explicitly where relevant.
4. Do not emit success when an operation has failed.
5. Prevent duplicate submissions where appropriate (for example, repeated borrow or payment requests).
6. Handle errors in Cubit/Bloc and expose user-friendly error information to the View.
7. Do not show SnackBars, dialogs, or navigation effects directly from repositories.
8. Use `BlocBuilder` for UI that depends on state.
9. Use `BlocListener` for one-time side effects such as navigation, dialogs, and SnackBars.
10. Use `BlocConsumer` only when both rebuilding and listening are genuinely needed.
11. Use `buildWhen` and `listenWhen` only when they improve performance or prevent unwanted effects; keep their logic understandable.
12. Close manually created streams and controllers. Let `BlocProvider` manage Cubit/Bloc lifecycle when it creates the instance.
13. Do not access a Cubit after it has been closed.
14. Keep transient UI state (for example, a password visibility toggle) local to the widget unless it is shared or business-relevant.

Suggested state naming:

```dart
abstract class BooksState {}

class BooksInitial extends BooksState {}

class BooksLoading extends BooksState {}

class BooksLoaded extends BooksState {
  BooksLoaded(this.books);

  final List<Book> books;
}

class BooksEmpty extends BooksState {}

class BooksFailure extends BooksState {
  BooksFailure(this.message);

  final String message;
}
```

Use the project's existing state-generation approach if one is already established. Do not introduce Equatable, Freezed, or code generation solely for preference.

## 6. Local Persistence — SharedPreferences

Use `shared_preferences` only for small, non-sensitive preferences and simple local values, such as:

- Selected language.
- Selected theme mode.
- Onboarding completion flag.
- Non-sensitive UI preferences.
- A simple local setting or flag.

Rules:

1. Encapsulate all `SharedPreferences` access in a dedicated storage service or local data source.
2. Do not call `SharedPreferences.getInstance()` from widgets or Cubits.
3. Initialize storage once during application startup when required.
4. Use named, centralized keys. Avoid scattered string literals.
5. Provide typed getter/setter methods with safe defaults.
6. Handle missing, invalid, or outdated stored values gracefully.
7. Do not assume a write has succeeded without checking the returned result where applicable.
8. Keep persistence implementation behind an abstraction so it can be replaced or tested.
9. Do not persist derived data that can be cheaply recalculated.
10. Do not use `shared_preferences` for a large book catalogue, borrowing history, complex offline data, or relational data. Use an appropriate database only if the requirements call for it.

Example abstraction:

```dart
abstract interface class AppPreferences {
  Future<String?> getLanguageCode();
  Future<void> setLanguageCode(String languageCode);

  Future<String?> getThemeMode();
  Future<void> setThemeMode(String themeMode);

  Future<bool> isOnboardingCompleted();
  Future<void> setOnboardingCompleted(bool completed);
}
```

## 7. Authentication and Security

The app uses phone number and password authentication.

1. Validate phone number and password inputs before submitting.
2. Normalize phone numbers consistently, including country code handling.
3. Never log passwords, OTP values, tokens, or private user data.
4. Never store a password or OTP in `shared_preferences`.
5. Do not implement fake authentication that reports success without a real authentication source.
6. If the backend is not available, use a clearly separated mock repository and label it as mock behavior.
7. Keep authentication state in an appropriate in-memory session/auth state manager.
8. Handle unauthorized, expired-session, network, and validation errors separately.
9. Do not assume that phone-number verification or OTP is available unless it is part of the confirmed backend requirements.
10. Clear sensitive in-memory data on logout.

## 8. Library Domain Rules

Keep library business rules outside widgets and inside the appropriate domain/repository layer.

The system may include:

- Book catalogue and book details.
- Categories, search, sorting, and filtering.
- Book availability and copy counts.
- Borrowing requests and borrowing periods.
- Return workflows.
- Reservations for unavailable books, if supported.
- Borrowing fees and late-return penalties.
- Payment records and transaction status.
- Favorites and reviews.
- Notifications.
- User profile and settings.

Important rules:

1. Never invent borrowing fees, borrowing durations, maximum active loans, or late penalties. Obtain them from confirmed requirements or backend data.
2. Display fees and due dates clearly before the user confirms a borrowing request.
3. Treat availability as dynamic; do not assume a book remains available after it has been displayed.
4. Do not mark a book as borrowed until the operation is confirmed by the repository/backend.
5. Prevent duplicate borrow requests while a request is in progress.
6. Represent borrowing statuses explicitly (for example: pending, active, returned, overdue, rejected), adapting to the backend contract.
7. Calculate dates and fees in a testable domain/service layer, not inside widgets.
8. Do not treat a payment as successful until confirmed by the payment source.
9. Do not expose payment actions if the project does not implement a real or explicitly simulated payment flow.
10. Make unavailable, loading, empty, and error states clear to the user.

## 9. UI and Material Design 3

1. Use `MaterialApp` or `MaterialApp.router` with `ThemeData(useMaterial3: true)`.
2. Build a centralized theme system for light and dark modes.
3. Use semantic `ColorScheme` roles instead of hardcoding colors throughout widgets.
4. Use the approved BookNest palette:
   - Forest Green: `#244C3B`
   - Deep Green: `#183629`
   - Sage Green: `#789B83`
   - Warm Gold: `#C49A59`
   - Light Background: `#F6F3EC`
   - Dark Background: `#121A17`
5. Ensure text and controls have sufficient contrast in both themes.
6. Use standard Material icons (`Icons.*`) unless the design system specifies an approved icon package.
7. Do not use emoji as interface icons.
8. Keep spacing, corner radii, typography, and component sizes consistent using shared tokens.
9. Use responsive layouts that work on common phone sizes. Avoid fixed dimensions where they cause overflow.
10. Respect safe areas and the on-screen keyboard.
11. Provide loading indicators, empty states, error states, and retry actions where appropriate.
12. Use accessible labels and tooltips for icon-only buttons.
13. Use `const` constructors wherever possible.
14. Avoid deeply nested widget trees; extract meaningful widgets.
15. Do not use arbitrary colors or one-off styling when a shared theme token exists.

## 10. Arabic and English Localization

The application must support Arabic and English.

1. Use Flutter's localization system (`flutter_localizations` and generated localization files) when available.
2. Do not hardcode user-facing text directly in widgets.
3. Store translations in localization resource files, not in business logic.
4. Support Arabic RTL and English LTR using the app's locale and directionality.
5. Use direction-aware widgets and values (`EdgeInsetsDirectional`, `AlignmentDirectional`, `TextAlign.start/end`) where appropriate.
6. Do not manually reverse every row or icon. Mirror only directional elements.
7. Keep phone numbers, ISBNs, and other inherently LTR values readable in Arabic layouts.
8. Format dates, numbers, and currency according to the active locale and confirmed currency requirements.
9. Do not assume the currency, country, or phone country code without a project requirement.
10. Test both languages for text overflow, alignment, navigation direction, and mixed Arabic/English content.

## 11. Navigation

1. Use the navigation solution already present in the project.
2. If no router exists, propose a maintainable routing approach before adding one.
3. Keep route definitions centralized.
4. Pass identifiers or minimal arguments between screens rather than entire mutable objects when practical.
5. Protect authenticated routes and handle unauthenticated access.
6. Ensure back navigation behaves correctly in both LTR and RTL.
7. Do not navigate from a repository or data model.
8. Use a consistent bottom navigation structure for primary destinations.

## 12. Forms and Validation

1. Use `Form` and `TextFormField` for forms that require validation.
2. Use controllers only when necessary and dispose of them correctly.
3. Keep validation rules reusable and testable when shared.
4. Show concise, actionable validation messages.
5. Validate on submission and use appropriate inline feedback.
6. Disable or show loading on submit buttons while a request is in progress.
7. Prevent duplicate form submissions.
8. Use suitable keyboard types and autofill hints.
9. Preserve user input when a recoverable request fails.
10. Never clear a form unexpectedly after an unsuccessful submission.

## 13. Error Handling and Logging

1. Use typed or clearly categorized failures where practical.
2. Convert technical exceptions into safe, user-friendly messages at the presentation boundary.
3. Do not expose stack traces, raw server responses, or internal implementation details to users.
4. Do not silently swallow exceptions.
5. Log diagnostic details only when useful, and never include secrets or sensitive personal data.
6. Distinguish network errors, server errors, validation errors, authorization errors, and unexpected errors.
7. Provide retry behavior only when retrying is safe.
8. Avoid duplicate error SnackBars caused by repeated state emissions.

## 14. Performance and Code Quality

1. Use `const` wherever possible.
2. Avoid unnecessary rebuilds and expensive work inside `build()`.
3. Use lazy lists and grids (`ListView.builder`, `GridView.builder`) for dynamic collections.
4. Use appropriately sized and cached images when image loading is implemented.
5. Provide image placeholders and error fallbacks.
6. Avoid blocking the UI thread with expensive synchronous work.
7. Dispose of controllers, focus nodes, animation controllers, and subscriptions.
8. Use stable keys when they are needed for stateful list items.
9. Avoid premature optimization; profile before making complex performance changes.
10. Keep functions short and name them according to their responsibility.

## 15. Testing Requirements

Add tests for meaningful behavior.

- Unit tests for repositories, data mapping, validation, and business rules.
- Cubit/Bloc tests for loading, success, empty, and failure transitions.
- Widget tests for important UI states and form validation.
- Integration tests for critical user journeys when feasible.

Prioritize these journeys:

1. Login and logout.
2. Registration and phone-number validation.
3. Browse, search, and filter books.
4. View book details and availability.
5. Submit and confirm a borrowing request.
6. View active borrowings and due dates.
7. Complete a return flow.
8. Switch Arabic/English.
9. Switch Light/Dark theme.
10. Restore saved non-sensitive preferences after app restart.

Do not claim tests pass unless they have actually been run.

## 16. Dart Style and Naming

Follow the official Dart style guide.

- Files and directories: `snake_case`
- Classes and enums: `PascalCase`
- Variables and methods: `lowerCamelCase`
- Constants: follow idiomatic Dart naming and existing project conventions
- Cubits: `<Feature>Cubit`
- States: `<Feature>Initial`, `<Feature>Loading`, etc.
- Repositories: `<Feature>Repository`
- Models: descriptive names such as `BookModel`
- Entities: descriptive domain names such as `Book`

Prefer explicit, meaningful names over abbreviations. Avoid `dynamic` unless there is a justified interoperability need.

## 17. AI Assistant Workflow

For every task, follow this workflow:

1. **Inspect:** Read the relevant files and understand existing patterns.
2. **Plan:** Briefly identify the files and layers that need changes.
3. **Implement:** Make changes in the correct architectural layer.
4. **Integrate:** Update dependency injection, routes, localization, and theme only when required.
5. **Validate:** Run formatting, analysis, and relevant tests when tool access permits.
6. **Report:** Summarize what changed, list important files, mention commands/tests run, and disclose any assumptions or remaining work.

Before finishing:
- Run `dart format` on changed Dart files.
- Run `flutter analyze` when possible.
- Run relevant tests when possible.
- Fix issues introduced by the changes.
- Do not claim successful validation if commands could not be executed.

## 18. Strictly Forbidden Practices

Never:

- Put API calls or persistence access inside widgets.
- Access `SharedPreferences` directly from a View or Cubit.
- Store passwords, OTPs, or secrets in `shared_preferences`.
- Put business logic inside `build()`.
- Hardcode user-facing strings in widgets.
- Hardcode colors throughout the app instead of using theme tokens.
- Create fake success responses for real operations.
- Invent backend contracts or library policies.
- Use `setState` as a replacement for feature-level Bloc/Cubit state management.
- Create giant widgets or giant Cubits that handle unrelated features.
- Ignore loading, empty, error, or unavailable states.
- Add dependencies without justification.
- Modify unrelated files or remove existing functionality without approval.

---

## 19. Definition of Done

A task is complete only when:

- The implementation follows MVVM responsibilities.
- Bloc/Cubit owns the relevant presentation state.
- Repositories isolate data access.
- SharedPreferences is accessed only through the storage layer and only for suitable non-sensitive values.
- The UI follows Material Design 3 and the shared BookNest design system.
- Arabic RTL and English LTR are respected.
- Light and Dark themes remain consistent.
- Loading, success, empty, and failure states are handled where applicable.
- Relevant validation and tests are added or updated.
- Code is formatted and analyzer issues introduced by the task are resolved.
- Any assumptions, limitations, or unimplemented backend dependencies are clearly reported.

**Primary instruction:** Follow the existing project conventions where they do not conflict with these rules. When there is a conflict, prioritize security, correctness, maintainability, and the explicit project requirements.
