# laza_ecommerce_app

A production-oriented Flutter e-commerce starter implementing a feature-first, clean-architecture approach (presentation / domain / data). Includes BLoC/Cubit state management, dependency injection (GetIt), network layer (Dio), and GoRouter-based routing.

## Key features

- Clean architecture (features divided into data / domain / presentation)
- State management with bloc/cubit
- Dependency Injection with GetIt
- Network layer with Dio and an ApiConsumer abstraction
- Named routing (GoRouter)
- Modular features: auth, products, categories, home, cart, orders, profile, rewards, wallet, brands
- Unit-testable repositories / data sources

## Tech stack

- Flutter (>= stable)
- Dart
- flutter_bloc
- dio
- get_it
- go_router
- flutter_svg, easy_localization (optional)

## Prerequisites

- Flutter SDK installed and on PATH
- Git
- (Optional) Android Studio / VS Code for development

## Quick start (Windows)

1. Clone
   - git clone <repo-url>
   - cd e:\mentorship\week3\laza_ecommerce_app
2. Install packages
   - flutter pub get
3. Add assets
   - Place images under `assets/images/` and register them in `pubspec.yaml` if needed.
4. Run the app
   - flutter run -d <device-id>
     - Example: flutter run -d windows

## Common developer commands

- Analyze: flutter analyze
- Format: flutter format .
- Tests: flutter test
- Generate code (if used): flutter pub run build_runner build --delete-conflicting-outputs

## Configuration

- API base URL and endpoints are configured in `lib/core/api/*` and `lib/core/api/end_points.dart`.
- Dependency injection is wired in `lib/core/di/dependency_injection.dart`.
- Routing configuration: `lib/config/routing/app_router.dart` and `lib/config/routing/routes.dart`.

## Project structure (high-level)

- lib/
  - core/ -> shared utilities, api, di, widgets
  - config/ -> theme, routing
  - features/
    - <feature>/
      - data/ -> models, remote/local data sources, repository implementations
      - domain/ -> repository interfaces, use-cases
      - presentation/ -> cubit/bloc, pages, widgets

## Screenshots

Add screenshots to the `screenshots/` folder (recommended names below) and they will be displayed here in the README.

- Recommended filenames:
  - `screenshots/splash.png` — splash screen
  - `screenshots/home.png` — home page / dashboard
  - `screenshots/categories.png` — categories grid/list
  - `screenshots/profile.png` — profile page

Example (replace files with your actual screenshots):

![Splash Screen](screenshots/splash.png)
_Splash — app entry / branding_

![Home Page](screenshots/home.png)
_Home — banner, categories, featured products_

![Categories](screenshots/categories.png)
_Categories — grid / list of categories_

![Profile](screenshots/profile.png)
_Profile — user details and logout_

If an image file is missing, the markdown will show a broken image placeholder in GitHub. To add screenshots:

- Capture the screen on your device/emulator.
- Save files to `screenshots/` with the recommended names.
- Commit:  
  git add screenshots/\* && git commit -m "Add README screenshots" && git push

Recommended image constraints: PNG/JPG, width between 800–1400px for good display on GitHub.

## How to add a new feature

1. Create feature folder under `lib/features/<feature>`.
2. Follow the same data/domain/presentation layout.
3. Register repository/data source in `dependency_injection.dart`.
4. Add routes in `config/routing` and import page widgets.

## Testing

- Write unit tests for repositories and cubits under `test/`.
- Use Mockito or fakes for data source isolation.
- Run: flutter test

## Troubleshooting

- Null-related runtime errors: verify cubit initialization and BlocProvider wiring.
- Layout overflows: check parent constraints (use SizedBox, Expanded, or shrinkWrap for nested scrollables).
- API errors: enable logs in Dio or inspect ApiConsumer responses.

## Contributing

- Follow the existing architecture and naming conventions.
- Keep widgets small and reusable.
- Open issues for bugs; create feature branches for PRs.

## License

- Add your project license here (e.g., MIT).
