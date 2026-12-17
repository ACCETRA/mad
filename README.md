# Travel Guide (Flutter)

A Flutter travel-guide app for a mobile application development course.

## Screens

- **Home:** a hero image and a destination search box. Searching with an empty
  box asks for a destination; otherwise it confirms the trip. **Clear** resets
  the field.
- **Destinations:** ten popular cities with short descriptions.
- **About:** information about the app.

You can switch screens from the bottom navigation bar or the side drawer.

## Run it

```bash
flutter pub get
flutter run
```

## Checks

```bash
flutter analyze
flutter test   # search validation, search confirmation, destinations tab
```

## Other folders

`task1/`, `untitled/`, `TaskAlpha/` and `project/` are separate course
exercises kept in this repository. They are excluded from the travel app's
analysis.
