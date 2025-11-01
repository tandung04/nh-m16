# Comic Reader (Flutter + Riverpod + GoRouter)

This is a minimal, student-friendly skeleton for a comic/manga reader app.
It ships with:
- Discover (list + search), Detail (chapters), Reader (page view with zoom)
- Mock data service to run immediately (no backend needed)
- Simple bottom navigation and light/dark theme
- Ready to extend with downloads, favorites, history, settings

## Quick Start

> Requires Flutter 3.22+ (Dart 3.4+).

### 1) Create a new Flutter app
```bash
flutter create comic_reader
cd comic_reader
```

### 2) Replace the default files with this skeleton
- Overwrite the `lib/` directory and `pubspec.yaml` with the ones from this package.

### 3) Install dependencies
```bash
flutter pub get
```

### 4) Run on device/emulator
```bash
flutter run
```

If you see a grid of mock comics on the Home screen, you're good!

## Notes
- Internet permission is already default for Flutter Android templates.
- For iOS, only HTTPS image URLs are used (picsum), so no ATS changes needed.
- The mock service uses Picsum photos as fake covers/pages.

## Next Steps
- Implement `favorites`, `history` using `shared_preferences`.
- Implement offline downloads using `hive` + `path_provider`.
- Swap `MockComicService` with your real `ApiComicService` and endpoints.
