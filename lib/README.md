# Flutter application

- `main.dart` is the Flutter entry point. The split form needs a SharerCubit and a named /split-preview route.

The widgets in `ui/` collect the amount and roommates. The Cubit in `state/` validates
the input and calls the whole-UZS allocator in `models/`. The form passes the share
records to the preview and keeps its draft until the entry screen is disposed.
