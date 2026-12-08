# Eaves app (Flutter)

- **SDK:** always use FVM: `fvm flutter …` / `fvm dart …` (version pinned in `.fvmrc`). Never call bare `flutter`/`dart`.
- **Material:** in Flutter 3.50 `package:flutter/material.dart` is deprecated. Import `package:material_ui/material_ui.dart`, and only inside `packages/eaves_design_system`. Feature code imports `package:flutter/widgets.dart` plus `package:eaves_design_system/eaves_design_system.dart`.
- **Codegen:** after editing `freezed` or `json_serializable` classes, run `fvm dart run build_runner build -d`. Add `--force-jit` on Windows if AOT fails. Generated files are committed.
- **Before finishing:** `fvm flutter analyze` must report zero issues; the custom lints are errors. Also run `fvm dart format lib test` (width 120) and `fvm flutter test`. If you touched the DS, also run its tests in `packages/eaves_design_system`.

## Architecture (enforced by `eaves_lints` + `test/architecture_test.dart`)

- Feature-first clean architecture: `lib/features/<feature>/{domain,data,presentation}`.
- `domain/` is pure Dart: entities (freezed), value objects, repository contracts and use cases. Each use case is one class with `call()` returning `Future<Result<T>>`.
- `data/`: `*_model.dart` DTOs with `toEntity()`, `*_data_source.dart` and `*_repository_impl.dart`. Map errors with `guardRequest`.
- `presentation/`: `providers/` for DI and Riverpod controllers, `screens/*_screen.dart`, `widgets/`. Screens and widgets never import `data/`.
- Across features you may import only `domain/` or `presentation/providers/`.
- Files are `snake_case`, with one main public type per file named after it. Imports are always `package:eaves/...`.

## UI rules (design system)

- Build UI only from `Eaves*` components and tokens: `EavesColors`, `EavesSpacing`, `EavesRadius`, `EavesMotion`, `EavesTextVariant`, `EavesTextTone`.
- No `Color(...)`, `Colors.*`, `TextStyle`, raw Material widgets (`Text`, `Icon`, `Scaffold`, buttons, fields, `Card`, `Chip`, dialogs/sheets), or numeric literals in `EdgeInsets`/`SizedBox` outside the DS package.
- Missing something? Add it to `packages/eaves_design_system` first, with closed variants, docs and a golden test, then use it.
- `EavesScaffold` scrolls its body by default. Pass `scrollable: false` when the body is already scrollable.
- User-facing text is Brazilian Portuguese. Keep route paths in `lib/core/router/app_routes.dart` unchanged, because email links depend on them.
