# Copilot Instructions for dart_latih1

## Project Overview
- **Type:** Dart command-line application
- **Entrypoints:** All main programs are in `bin/` (e.g., `dart_latih1.dart`, `calc.dart`, `percabangandanperulanagan.dart`, etc.)
- **Library code:** Shared logic is in `lib/dart_latih1.dart`.
- **Tests:** Example unit tests are in `test/dart_latih1_test.dart`.

## Key Patterns & Conventions
- Each file in `bin/` is a standalone Dart program, often with its own `main()` function.
- Use `lib/` for reusable code and logic shared across multiple entrypoints.
- Keep business logic out of `bin/` files when possible; delegate to `lib/`.
- Naming: Use descriptive file names for each program in `bin/` (e.g., `calc.dart` for calculator logic).

## Developer Workflows
- **Run a program:**
  ```sh
  dart run bin/<filename>.dart
  ```
  Example: `dart run bin/percabangandanperulanagan.dart`
- **Run all tests:**
  ```sh
  dart test
  ```
- **Add dependencies:**
  Edit `pubspec.yaml` and run:
  ```sh
  dart pub get
  ```

## Project Structure
- `bin/` — Entrypoint scripts (main programs)
- `lib/` — Shared library code
- `test/` — Unit tests
- `pubspec.yaml` — Project dependencies and metadata
- `README.md` — Project overview

## Example: Multiplication Table Logic
- `bin/percabangandanperulanagan.dart` demonstrates conditional formatting and looping for multiplication tables, with special handling for even/odd results.

## No custom build or CI scripts detected.

## Integration Points
- No external APIs or services are integrated by default.
- All dependencies are managed via `pubspec.yaml`.

## When in doubt
- Follow standard Dart CLI project conventions.
- See `README.md` for a high-level summary.
