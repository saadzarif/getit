# GetIt

A shopping app interface built with Flutter. It includes an animated welcome screen, product browsing and search, category pages, and product details with size and quantity controls.

![GetIt app preview](https://github.com/saadzarif/getit/assets/102945917/6c7ad7ee-623f-41dd-bf93-29b2d82de621)

## Run locally

Install a current [Flutter stable SDK](https://docs.flutter.dev/get-started/install), then run:

```sh
flutter pub get
flutter run
```

Use `flutter devices` to list available devices and `flutter run -d <device-id>` to choose one.

## Quality checks

```sh
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
flutter build web --release
```

The same checks run automatically on pushes and pull requests through GitHub Actions.

## Design credit

Based on the [Shopping App UI design on Dribbble](https://dribbble.com/shots/22731660-Shopping-App-UI).

## Licence

GetIt is available under the [MIT Licence](LICENSE).

The licence covers the source code. Brand names, logos and product images shown in the app belong to their respective owners and are included for demonstration only.
