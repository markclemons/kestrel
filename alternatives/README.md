# Alternatives Directory

This directory contains alternative implementations that the Kestrel CLI can swap in based on user choices during project generation.

## 📁 Structure

```
alternatives/
├── state_management/
│   ├── riverpod/
│   ├── provider/
│   ├── getx/
│   └── none/
├── routing/
│   ├── auto_route/
│   └── navigator/
└── features/
    └── (optional feature variants)
```

## 🔄 How It Works

1. **Default Template**: The main `/lib` directory contains the "golden path" (BLoC + go_router)
2. **User Chooses Alternative**: During CLI setup, user picks different options
3. **CLI Swaps Directories**: The CLI replaces directories from `/lib` with matching ones from `/alternatives`
4. **Clean Up**: The `/alternatives` directory is deleted from the final project

## 📝 Adding New Alternatives

### For State Management

Create a new directory under `alternatives/state_management/{name}/`:

```
alternatives/state_management/riverpod/
├── core/
│   └── state/              # Replace lib/core/state/
│       └── (riverpod setup files)
├── features/
│   └── auth/              # Replace lib/features/auth/
│       └── presentation/
│           └── (riverpod version)
└── dependencies.yaml      # Additional pubspec dependencies
```


### For Routing

Create a new directory under `alternatives/routing/{name}/`:

```
alternatives/routing/auto_route/
├── core/
│   └── router/            # Replace lib/core/router/
│       └── (auto_route setup)
└── dependencies.yaml      # auto_route dependencies
```

### Dependencies Format

The `dependencies.yaml` file should list packages to add/remove:

```yaml
add:
  riverpod: ^2.4.0
  flutter_riverpod: ^2.4.0
remove:
  - flutter_bloc
  - bloc
```

## 🎯 Guidelines

1. **Match the Default Structure**: Keep the same file organization as the default implementation
2. **Use Placeholders**: Include `{{PROJECT_NAME}}` and other placeholders
3. **Complete Features**: Include ALL features that exist in default (auth, home, etc.)
4. **Test Thoroughly**: Ensure the alternative works standalone
5. **Document Dependencies**: Always include `dependencies.yaml`

## 🧪 Testing Alternatives

Test your alternative by running the CLI:

```bash
cd kestrel-cli
dart run bin/main.dart create test_app
# Choose your alternative during prompts
cd test_app
flutter pub get
flutter run
```

## 📋 Current Alternatives

### State Management
- [ ] Riverpod - TODO
- [ ] Provider - TODO
- [ ] GetX - TODO
- [ ] None - TODO

### Routing
- [ ] auto_route - TODO
- [ ] Navigator 2.0 - TODO

### Features
- [ ] Auth (optional) - TODO
- [ ] Database (SQLite) - TODO

## 🤝 Contributing

Want to add a new alternative? Please:

1. Create the directory structure
2. Implement complete feature parity with default
3. Add `dependencies.yaml`
4. Test with the CLI
5. Submit a PR with documentation

## ⚠️ Important Notes

- **Don't cross-reference**: Each alternative should be self-contained
- **No default imports**: Don't import from `/lib` in alternatives
- **Consistent naming**: Use the same class names as the default implementation
- **Placeholder consistency**: Use the same placeholders throughout

---

**Questions?** Open an issue in the main Kestrel repository.
