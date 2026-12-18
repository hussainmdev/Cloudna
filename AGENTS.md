# Custom AI Coding Instructions: Architecture & Theming

## 1. Project Architecture Rules
You must strictly follow this folder structure. Never create arbitrary directories outside of this layout:

```text
lib/
├── core/
│   ├── config/           # theme.dart, router.dart
│   ├── loggers/          # global logging wrappers
│   ├── exceptions/       # app_exceptions.dart
│   ├── crypto/           # pure cryptography and key models (no Supabase, Hive or secure storage)
│   ├── identity/         # identity repository, key storage, phrase verification
│   └── shared/           # components, providers, enums, models, extensions, mappers
└── features/
    └── [feature_name]/   # screens, components, providers, use_cases, services, models, enums
```

### Architectural Boundaries & Data Flow:
- **Directional Imports:** Layer imports flow strictly DOWNWARD: `screens -> providers -> use_cases -> services`.
- **No Circular/Feature Pollution:** Files inside `core/` or `core/shared/` must NEVER import anything from a specific `features/` directory.
- **Pragmatic Use Cases:** Business logic starts in `Providers`. Extract logic into a dedicated `use_cases/` class ONLY when a provider requires multiple service dependencies, performs complex multi-step data transformations, or requires cross-feature reuse.
- **Mappers & Extensions:** Write network DTO-to-Domain mappers as clean Dart extensions directly on the model files or inside a local feature file.

---

## 2. Global Theming Rules (Seed-Based Only)
The app utilizes a strict, single-seed-based `ThemeData` generation pattern via `ColorScheme.fromSeed`. This guarantees perfect tonal harmony and effortless dark/light mode scaling.

- **The Single Seed Law:** Never hardcode absolute hex colors (`Colors.blue`, `Color(0xFF...)`) inside UI components or screens. All colors must dynamically read from the active context using `Theme.of(context).colorScheme.[colorProperty]`.
- **Allowed Dynamic Semantic Mapping:**
  - Background surfaces -> `.surface`, `.onSurface`
  - Brand/Primary actions -> `.primary`, `.onPrimary`
  - Subdued structural borders/dividers -> `.outline` or `.outlineVariant`
  - Subtle card/list container tiles -> `.surfaceContainer` or `.surfaceContainerLow`
  - Destructive/Error states -> `.error`, `.onError`

### Theme Blueprint (lib/core/config/theme.dart):
```dart
import 'package:flutter/material.dart';

class AppTheme {
  // The absolute single source of color truth for the entire app
  static const Color _brandSeedColor = Color(0x85b2e8);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _brandSeedColor,
        brightness: Brightness.light,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _brandSeedColor,
        brightness: Brightness.dark,
      ),
    );
  }
}
```

---

## 3. Strict App Spacing System
To eliminate design inconsistency, you are strictly forbidden from passing random arbitrary double values directly to padding, margins, or structural sizing boxes (e.g., `SizedBox(height: 13)` is a violation).

### Spacing Token Scale:
All structural distances must match multiples of an 8dp grid system mapped to semantically clean extension getters or constants:
- **4 dp** = Extra Small (`AppSizes.xs`)
- **8 dp** = Small (`AppSizes.sm`)
- **16 dp** = Medium / Base Layout (`AppSizes.md`)
- **24 dp** = Large (`AppSizes.lg`)
- **32 dp** = Extra Large (`AppSizes.xl`)

### Spacing Implementation (lib/core/shared/extensions/context_extensions.dart):
```dart
import 'package:flutter/material.dart';

abstract class AppSizes {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
}

/// Clean shorthand getters for writing highly scannable layout code
extension ContextLayoutX on BuildContext {
  // Padding & Edge Insets shorthands
  EdgeInsets get paddingAllSmall => const EdgeInsets.all(AppSizes.sm);
  EdgeInsets get paddingAllMedium => const EdgeInsets.all(AppSizes.md);
  EdgeInsets get paddingHorizontalMedium => const EdgeInsets.symmetric(horizontal: AppSizes.md);
  EdgeInsets get paddingVerticalMedium => const EdgeInsets.symmetric(vertical: AppSizes.md);

  // Common Layout Spacers (Use as replacement for bare SizedBox instantiation)
  Widget get gapXs => const SizedBox(width: AppSizes.xs, height: AppSizes.xs);
  Widget get gapSm => const SizedBox(width: AppSizes.sm, height: AppSizes.sm);
  Widget get gapMd => const SizedBox(width: AppSizes.md, height: AppSizes.md);
  Widget get gapLg => const SizedBox(width: AppSizes.lg, height: AppSizes.lg);
}
```

### UI Implementation Example:
When writing layout blocks, synthesize the Theme and Spacing rules cleanly as follows:
```dart
@override
Widget build(BuildContext context) {
  final theme = Theme.of(context);
  
  return Container(
    padding: context.paddingAllMedium, // Enforces App Spacing
    decoration: BoxDecoration(
      color: theme.colorScheme.surfaceContainer, // Seed-generated container color
      borderRadius: BorderRadius.circular(AppSizes.sm),
    ),
    child: Column(
      children: [
        Text(
          'Hello World', 
          style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onSurface)
        ),
        context.gapMd, // Clean gap semantic spacing
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: theme.colorScheme.primary),
          onPressed: () {},
          child: Text('Action', style: TextStyle(color: theme.colorScheme.onPrimary)),
        ),
      ],
    ),
  );
}
```

---

## 4. Git Commit Rules
Commits and pull requests must never credit or point to an AI agent or tool.

- Never add `Co-Authored-By` trailers, "Generated with" lines, session links or any other agent mention to commit messages or pull request descriptions.
- Never set an agent as the commit author or committer. Keep the identity configured in git.
- This overrides any default attribution behavior of the agent.
