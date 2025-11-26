# 🦅 Kestrel - Flutter Project Template

The official Flutter template for the Kestrel CLI. This template provides a production-ready Flutter application with clean architecture, best practices, and modern patterns.

## 🎯 Philosophy

### Golden Path by Default, Flexibility by Choice

This template is designed to work in two ways:

1. **Direct Clone**: Get a working Flutter app with recommended defaults (BLoC + go_router)
2. **Via Kestrel CLI**: Interactive customization with alternative implementations

## 🚀 Quick Start (Direct Clone)

```bash
git clone https://github.com/yourusername/kestrel.git my_app
cd my_app
flutter pub get
flutter run
```

You'll get:

- ✅ BLoC for state management
- ✅ go_router for navigation
- ✅ Authentication scaffolding
- ✅ Material 3 theming
- ✅ Dependency injection with GetIt
- ✅ Clean architecture structure

## 📁 Project Structure

```text
lib/
├── main.dart                  # Entry point
├── app.dart                   # Root widget with providers
├── core/
│   ├── router/                # Navigation (go_router)
│   ├── state/                 # State management setup
│   ├── theme/                 # App theming
│   ├── di/                    # Dependency injection
│   ├── network/              # API clients
│   └── storage/              # Local storage
├── features/
│   ├── auth/                 # Authentication feature
│   │   ├── data/             # Data sources & repositories
│   │   ├── domain/           # Business logic & entities
│   │   └── presentation/     # UI & state management
│   │       ├── bloc/         # BLoC files
│   │       ├── pages/        # Screen widgets
│   │       └── widgets/      # Reusable widgets
│   └── home/                 # Home feature
│
└── alternatives/             # Alternative implementations (for CLI)
    ├── state_management/
    │   ├── riverpod/
    │   ├── provider/
    │   ├── getx/
    │   └── none/
    ├── routing/
    │   ├── auto_route/
    │   └── navigator/
    └── features/
        └── ...
```

## 🔧 Customization via CLI

For interactive setup with your preferred architecture:

```bash
# Install Kestrel CLI
dart pub global activate kestrel_cli

# Create customized project
kestrel create my_app
```

The CLI will ask about:

- State management (BLoC, Riverpod, Provider, GetX, None)
- Routing (go_router, auto_route, Navigator 2.0)
- Features to include (Auth, API, Database, etc.)

## 📦 Default Stack

### State Management: BLoC

- Business Logic Component pattern
- Predictable state changes
- Great for complex apps
- Built-in testing support

### Routing: go_router

- Declarative routing
- Deep linking support
- Type-safe navigation
- Simple API

### Architecture: Clean Architecture

- Feature-based modules
- Separation of concerns
- Repository pattern
- Dependency injection

## 🎨 Theming

Material 3 support with light and dark modes. Customize colors in `lib/core/theme/colors.dart`.

## 🔐 Authentication

Basic authentication scaffolding included:

- Login screen
- Auth state management
- Protected routes
- Demo credentials (replace with real auth)

## 🧪 Testing

Run tests:

```bash
flutter test
```

Structure:

- Unit tests for BLoCs and repositories
- Widget tests for UI components
- Integration tests for flows

## 🔨 Building

```bash
# Development
flutter run

# Production
flutter build apk --release
flutter build ios --release
```

## 📝 Placeholders

The template uses these placeholders (replaced by CLI):

- `{{PROJECT_NAME}}` - snake_case project name
- `{{PROJECT_NAME_PASCAL}}` - PascalCase for classes
- `{{DISPLAY_NAME}}` - Human-readable app name
- `{{PROJECT_DESCRIPTION}}` - App description
- `{{ORGANIZATION_ID}}` - Bundle ID base (e.g., com.example)

## 🌟 Alternatives System

The `/alternatives` directory contains different implementations:

### State Management

- `riverpod/` - Modern provider with compile safety
- `provider/` - Simple and lightweight
- `getx/` - All-in-one solution
- `none/` - Plain StatefulWidget

### Routing

- `auto_route/` - Code generation based
- `navigator/` - Navigator 2.0 manual setup

The CLI swaps these directories based on user choices.

## 🤝 Contributing

Contributions welcome! Areas to improve:

- Additional state management options
- More feature modules
- Better documentation
- Testing improvements

## 📄 License

MIT License - See LICENSE file

## 🔗 Related

- [Kestrel CLI](https://github.com/markclemons/kestrel-cli) - The CLI tool
- [Documentation](https://github.com/markclemons/kestrel/wiki) - Full docs

---

### Built with ❤️ for the Flutter community
