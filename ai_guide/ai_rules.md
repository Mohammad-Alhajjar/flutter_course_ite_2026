# Implementation Brief: Theme Management Training App (Provider Version)

## 1. Project Context

You are working on an existing Flutter training project. The purpose of
this project is to demonstrate:

-   Light and dark theme support.
-   State management using **Provider**.
-   Fetching product data from a backend through a service layer.
-   Connecting Provider-based state management to Flutter user
    interfaces.
-   Persisting the selected theme preference using
    **`shared_preferences`**.

The existing project architecture contains these layers:

``` text
lib/
├── pages/
├── services/
├── models/
├── providers/
└── core/
```

Your task is to implement the application screens and supporting logic
while following the established conventions in the supplied reference
project.

## 2. Mandatory Reference-Code Inspection

Before writing or modifying any code, carefully inspect:

``` text
ai_guider/
└── base_project/
    └── lib/
```

Treat `ai_guider/base_project/lib` as the **authoritative coding
reference** for this task.

Inspect the relevant files and understand the existing implementation
patterns for:

1.  **Services**
    -   How API requests are made.
    -   How the backend base URL and endpoints are configured.
    -   How request parameters, headers, and responses are handled.
    -   How errors and exceptions are represented and propagated.
    -   How service methods return data.
2.  **State management**
    -   Inspect how state management is implemented in the reference
        project.
    -   If the reference project contains Provider examples, follow
        their structure, naming, and lifecycle patterns.
    -   If the reference project uses a different state-management
        solution, do not copy that solution into this project. Implement
        the required features using Provider.
    -   Understand how services are injected into or accessed by state
        classes, how asynchronous operations are handled, and how UI
        widgets subscribe to state changes.
    -   Use appropriate Provider mechanisms such as `ChangeNotifier`,
        `ChangeNotifierProvider`, `MultiProvider`, `Consumer`,
        `context.watch`, and `context.read` where suitable.
    -   Keep state updates predictable and avoid unnecessary widget
        rebuilds.
3.  **Pages and widgets**
    -   How pages are structured and how navigation is implemented.
    -   How state is provided to and accessed from UI widgets.
    -   How loading, success, empty, and error states are represented.
    -   How user interactions invoke state-management methods.
4.  **Models**
    -   How JSON responses are parsed.
    -   How model constructors, fields, nullability, and `fromJson`
        methods are written.
    -   How model objects are passed between services, state classes,
        and pages.

Do not start implementation until you have inspected enough of the
reference code to understand its conventions. Follow the existing
project conventions where applicable, while using Provider as the
state-management solution required by this brief.

If a reference implementation is unclear, inspect related files and
trace how the service, state class, model, and page work together.

## 3. Existing Project Core: Strictly Protected Files

Inspect the current project's `lib/core` directory.

Two existing parts of `core` are already implemented and must be reused
exactly as they are:

### 3.1 Theme State Management

The project contains an existing theme-management component under:

``` text
lib/core/blocs/
```

Although the folder is currently named `blocs`, inspect its contents to
identify the existing theme logic and its public API.

**Do not modify, rename, replace, refactor, or recreate the existing
theme-management implementation.**

Reuse its existing behavior and API as provided. However, the
application-level state management required for this task must use
Provider.

Important: do not create a second, competing theme state or a parallel
theme-management mechanism. First inspect the existing theme
implementation and determine the smallest compatible way to expose and
use its functionality through Provider without editing protected files.
If the existing implementation cannot be integrated with Provider
without modifying it, stop and report the exact conflict and the
available options instead of silently modifying or replacing it.

### 3.2 Theme Definitions

The project also contains the application's theme definitions under:

``` text
lib/core/theme/
```

These definitions are the source of truth for the application's visual
themes.

**Do not modify, rename, replace, or recreate any existing theme
definitions.**

Use the existing light and dark themes when configuring the application
and building its screens. Do not hardcode a separate color system that
conflicts with the supplied theme.

If the current app entry point already connects the theme implementation
to `MaterialApp` (or an equivalent app-level widget), preserve that
integration. If integration is incomplete, make only the minimum
necessary changes outside the protected theme files.

## 4. Screens to Implement

Build the following three screens.

### 4.1 Home Page

Create the main page that displays products retrieved from the backend.

Requirements:

-   Fetch products through the existing service-layer approach
    demonstrated in `base_project`.
-   Use or create a product model that follows the reference project's
    model conventions.
-   Use a Provider-based state class, preferably a `ChangeNotifier`
    where appropriate, to manage the product-fetching process.
-   Display an appropriate loading UI while products are being fetched.
-   Display the products when the request succeeds.
-   Display a clear error state if the request fails.
-   Handle an empty product list gracefully.
-   Use the existing application theme so the page adapts correctly to
    both light and dark modes.
-   Make each product item navigable to its product details page.
-   Pass the selected product to the details page using the cleanest
    approach consistent with the existing project.

Do not invent backend endpoints, response fields, or request parameters.
Discover them from the existing project configuration, reference code,
or already available backend-related files. If the endpoint or response
structure cannot be established, report exactly what is missing instead
of guessing.

### 4.2 Product Details Page

Create a page that displays the details of the selected product.

Requirements:

-   Display the relevant product information available in the existing
    product model and backend response.
-   Receive the selected product from the home page using the project's
    established navigation approach.
-   Keep the implementation consistent with the existing model and UI
    conventions.
-   Use the application's existing theme definitions for all relevant
    colors and styling.
-   Ensure the page looks correct in both light and dark modes.
-   Handle optional or missing product fields safely. Do not assume that
    every backend field is non-null.

Do not add unsupported product fields or fabricate product information.

### 4.3 Settings Page

Create a settings page containing a theme-selection switch.

Requirements:

-   Display a clear setting that allows the user to switch between light
    mode and dark mode.
-   The switch must reflect the **current application theme state**.
-   When the user changes the switch, invoke the existing theme
    implementation through the compatible Provider integration
    established after repository inspection.
-   Do not maintain a separate local theme state that can become
    inconsistent with the actual application theme.
-   Use the existing theme definitions and ensure the whole application
    updates when the theme changes.
-   Use `shared_preferences` to persist the selected theme.
-   When the application starts, restore the saved theme preference so
    the user's previous selection is applied.
-   If no preference has been saved yet, preserve the project's existing
    default theme behavior.
-   Keep persistence logic consistent with the existing architecture. If
    the existing theme implementation already supports persistence,
    reuse that implementation rather than duplicating it.
-   Do not modify the protected theme implementation or theme files to
    add persistence. If persistence is not already supported, implement
    the smallest compatible integration outside those protected files
    and explain where it belongs.

The theme switch must remain synchronized with the actual application
theme after navigation, rebuilds, and application restarts.

## 5. Shared Preferences Requirements

Use the `shared_preferences` package already available in the project,
if present. Do not add a different storage package.

For theme persistence:

-   Store a simple, stable preference representing the selected theme,
    such as a boolean indicating whether dark mode is enabled, or follow
    the representation already used by the project.
-   Use one consistent preference key.
-   Read the saved value during application initialization, before or as
    the app-level theme is initialized, according to the existing
    architecture.
-   Apply the restored value through the compatible theme-management
    integration.
-   Save the new value whenever the user changes the theme.
-   Handle the absence of a saved value without overriding the app's
    established default.
-   Avoid unnecessary repeated reads and writes.
-   Handle asynchronous initialization safely so the app does not
    briefly apply an incorrect theme or access uninitialized state.

Do not create a parallel theme-management mechanism.

## 6. Architecture and Code Organization

Preserve the existing project architecture:

``` text
lib/
├── pages/
├── services/
├── models/
├── providers/
└── core/
    ├── blocs/   # Existing theme implementation: protected
    └── theme/   # Existing theme definitions: protected
```

Add files only where needed and follow the naming, folder, and
separation conventions found in `base_project`.

Responsibilities should remain separated:

-   **Pages:** UI composition, navigation, and invoking Provider state
    methods.
-   **Services:** Backend communication and data retrieval.
-   **Models:** Typed representation and JSON parsing of backend data.
-   **Providers:** Application and feature state, asynchronous
    operations, and notifying the UI about changes.
-   **Core:** Reusing the existing shared theme infrastructure.

Do not put backend requests directly inside widgets or pages.

Do not put substantial UI logic inside services or models.

Do not introduce BLoC, Cubit, or another state-management solution for
the new features. Use Provider consistently.

## 7. Provider Implementation Guidelines

-   Prefer `ChangeNotifier` for state classes that expose mutable
    feature state and notify listeners.
-   Register providers at the appropriate application or feature scope.
-   Use `MultiProvider` if multiple providers need to be registered at
    the same level.
-   Use `context.read` for invoking methods without subscribing to
    rebuilds.
-   Use `context.watch` or `Consumer` when a widget needs to react to
    state changes.
-   Keep loading, error, and data state explicit and easy to understand.
-   Prevent duplicate requests when they are not needed.
-   Dispose resources owned by a provider when appropriate.
-   Avoid calling `notifyListeners()` after the provider has been
    disposed.
-   Do not use Provider merely as a wrapper around a second
    state-management solution.
-   Follow the project's existing dependency-injection and
    service-construction conventions where applicable.

## 8. UI and Theme Requirements

-   Use Flutter's existing Material components and the project's current
    design conventions.
-   Use the supplied theme definitions rather than duplicating theme
    colors.
-   Avoid hardcoded colors when a suitable theme color or color scheme
    value exists.
-   Ensure text, icons, cards, surfaces, borders, and other visible
    elements remain readable in both themes.
-   Keep the three pages visually consistent.
-   Use responsive layouts that work on common phone screen sizes.
-   Include sensible loading, empty, and error presentations on the home
    page.
-   Keep the implementation focused on the training purpose of the
    project. Avoid unnecessary features or dependencies.

## 9. Dependency and Scope Restrictions

-   Prefer packages already declared in `pubspec.yaml`.
-   Use `provider` for state management.
-   Use `shared_preferences` for theme persistence.
-   Do not add packages unless they are genuinely required and the
    existing project cannot meet the requirement without them.
-   Do not replace the existing HTTP client, navigation approach, or
    dependency-injection approach.
-   Do not make unrelated changes to existing features.
-   Do not modify the protected files under `lib/core/blocs/` or
    `lib/core/theme/`.

## 10. Implementation Workflow

Follow these steps in order.

### Step 1 --- Inspect

-   Inspect the full relevant structure of `ai_guider/base_project/lib`.
-   Read the service, state-management, page, and model examples.
-   Inspect the current project's `lib` directory.
-   Inspect `pubspec.yaml`, the app entry point, routing setup, and
    relevant configuration.
-   Inspect the existing theme implementation and theme definitions
    without modifying them.
-   Identify the actual backend endpoint and response format from
    available project evidence.
-   Check whether the existing theme implementation can be integrated
    with Provider without changing protected files.

### Step 2 --- Report Your Findings

Before implementation, provide a concise summary of:

-   The coding patterns found in the reference project.
-   The Provider patterns available in the reference project, or the
    approach you will use if no Provider examples exist.
-   The existing theme implementation's API and how it is currently
    connected.
-   Whether that theme implementation can be safely integrated with
    Provider without modifying protected files.
-   The available theme definitions.
-   The backend endpoint and product response structure, if
    discoverable.
-   The files you plan to create or modify.
-   Any missing information or architectural conflict that prevents a
    reliable implementation.

Do not ask questions for information that can be discovered by
inspecting the repository.

### Step 3 --- Implement

If the existing theme implementation can be integrated without violating
the protected-file rules:

-   Implement the home page, product details page, and settings page.
-   Create or update only the necessary services, models, providers,
    pages, widgets, and app-level integration.
-   Use Provider for product data and any new application state.
-   Reuse the existing theme implementation and theme definitions
    without modifying them.
-   Implement theme preference restoration and persistence using
    `shared_preferences`, without duplicating existing functionality.

If safe Provider integration is not possible without modifying protected
files, do not proceed with a workaround that violates the architecture.
Explain the conflict and request direction.

### Step 4 --- Verify

After implementation:

-   Run `flutter analyze`.
-   Resolve errors and warnings introduced by your changes.
-   Run available tests if the project has them.
-   Verify that product loading, success, empty, and error states are
    handled.
-   Verify navigation from the home page to product details.
-   Verify that the settings switch reflects the actual application
    theme.
-   Verify that switching themes updates all three pages.
-   Verify that the selected theme is restored after an application
    restart.
-   Check that no protected theme files were changed.
-   Check that no unrelated project files were modified.
-   Confirm that the new feature state management uses Provider and does
    not introduce BLoC or Cubit.

If a command cannot be run in the current environment, state that
clearly. Never claim that a check passed unless it was actually executed
successfully.

## 11. Final Report

When the work is complete, provide:

1.  A summary of the implemented screens and behavior.
2.  A list of created files.
3.  A list of modified files.
4.  A brief explanation of how product data flows from the backend
    through the service and Provider to the UI.
5.  A brief explanation of how theme state is restored and persisted.
6.  An explanation of how the existing protected theme implementation
    was reused.
7.  The result of `flutter analyze` and any tests that were run.
8.  Any remaining limitations or backend details that could not be
    verified.

## 12. Non-Negotiable Rules

-   Inspect the reference project before coding.
-   The reference project determines the coding style and implementation
    patterns where applicable.
-   Use Provider for the new feature state management.
-   Never modify the existing theme implementation under
    `lib/core/blocs/`.
-   Never modify the existing theme definitions under `lib/core/theme/`.
-   Never create a competing or duplicate theme-management mechanism.
-   Never duplicate theme state or persistence logic.
-   Never guess backend endpoints or JSON fields.
-   Never place API calls directly in UI widgets.
-   Never introduce BLoC or Cubit for the new features.
-   Never introduce an unrelated architecture or unnecessary
    dependencies.
-   Keep changes focused, consistent, null-safe, and maintainable.

**Primary objective:** Implement the Home, Product Details, and Settings
pages as a practical demonstration of backend data fetching and state
management with Provider, alongside application-wide light/dark theme
switching, while preserving and reusing the existing theme
infrastructure.
