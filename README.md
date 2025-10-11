🛍️ Laza E-Commerce App

Laza is a production-ready Flutter e-commerce starter template built with a clean architecture approach (Presentation / Domain / Data layers).
It leverages BLoC/Cubit for state management, GetIt for dependency injection, Dio for networking, and GoRouter for declarative routing.

🚀 Key Features

Clean Architecture – Organized into clear feature modules (Data / Domain / Presentation)

State Management – Based on flutter_bloc (Cubit/BLoC)

Dependency Injection – Using GetIt

Networking – Built with Dio and an ApiConsumer abstraction layer

Routing – Declarative, named routing via GoRouter

Feature Modules – Auth, Products, Categories, Home, Cart, Orders, Profile, Rewards, Wallet, Brands

Testability – Repositories and data sources are fully unit-testable

🧱 Tech Stack
Layer	Technology
UI / State	Flutter, flutter_bloc
Networking	Dio
Dependency Injection	GetIt
Routing	GoRouter
Localization	easy_localization (optional)
SVG Assets	flutter_svg
⚙️ Prerequisites

Before you begin, make sure you have:

Flutter SDK installed and added to your PATH

Git installed

(Optional) Android Studio or VS Code for development and debugging

🏁 Getting Started (Windows Example)

Clone the Repository

git clone <repo-url>
cd e:\mentorship\week3\laza_ecommerce_app


Install Dependencies

flutter pub get


Add Assets

Place images under assets/images/

Register them in pubspec.yaml if necessary

Run the App

flutter run -d <device-id>
# Example:
flutter run -d windows

🧰 Common Commands
Action	Command
Analyze code	flutter analyze
Format code	flutter format .
Run tests	flutter test
Rebuild generated files	flutter pub run build_runner build --delete-conflicting-outputs
⚙️ Configuration Overview

API Settings: lib/core/api/ and lib/core/api/end_points.dart

Dependency Injection: lib/core/di/dependency_injection.dart

Routing: lib/config/routing/app_router.dart & lib/config/routing/routes.dart

🗂️ Project Structure
lib/
 ├── core/              # Shared utilities, API, DI, widgets
 ├── config/            # App theme, routing, localization setup
 └── features/          # Feature-based modules
      ├── <feature>/
      │    ├── data/          # Models, data sources, repository implementations
      │    ├── domain/        # Entities, repositories, use cases
      │    └── presentation/  # Cubits/BLoCs, pages, widgets

🧩 Adding a New Feature

Create a new folder under lib/features/<feature_name>/

Follow the same data, domain, and presentation layer structure

Register dependencies in dependency_injection.dart

Add your routes under config/routing/

Connect your Cubit/BLoC in the widget tree

🧪 Testing

Write unit tests for repositories and cubits under /test

Use Mockito or fake classes for isolating data sources

Run tests with:

flutter test

🖼️ Screenshots
		
<img src="screenshots/splash_page.png" width="280"/>	<img src="screenshots/login_page.png" width="280"/>	<img src="screenshots/register_page.png" width="280"/>
<img src="screenshots/home_page.png" width="280"/>	<img src="screenshots/products_page.png" width="280"/>	<img src="screenshots/categories_page.png" width="280"/>
🧩 Troubleshooting
Issue	Possible Fix
Null runtime errors	Check Cubit initialization and BlocProvider wiring
Layout overflows	Review widget constraints; use Expanded, SizedBox, or shrinkWrap
API request failures	Enable logging in Dio or inspect ApiConsumer responses
🤝 Contributing Guidelines

Follow the existing architecture and naming conventions

Keep widgets small, reusable, and testable

Use feature branches and open pull requests for new contributions

Report issues or feature requests via GitHub Issues

📜 License

This project is distributed under the terms of the MIT License.
Feel free to use and modify it for your own projects.