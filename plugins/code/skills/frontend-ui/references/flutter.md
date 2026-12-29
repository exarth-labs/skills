# Flutter / Dart

Use the state library, router and folders the project already has. Never add a second one.

| Topic | Rule |
| --- | --- |
| After `await` | Check `context.mounted` (in a `State`: `mounted`) before using `context`, `setState`, a dialog or navigation |
| Buttons that save | Disabled while running, so a double tap cannot send twice; enabled again when it ends |
| Errors | A failed call keeps the user and their input on the screen and says what to do. Never an empty `catch` |
| Dispose | Controllers, focus nodes, animations, timers and stream subscriptions made in a `State` are closed in `dispose()` |
| `build()` | Draws only: no network, file work, `.listen()`, or sorting of big lists. A `Future` for `FutureBuilder` is created in `initState`, not in `build()` |
| State | Loading, empty, error and data are separate states (a sealed class or the library's async type), not three booleans |
| Rebuilds | `const` where possible; keep `setState` and listeners low in the tree; `MediaQuery.sizeOf` instead of `MediaQuery.of` |
| Lists | `ListView.builder` for long lists, paged from the API; `ValueKey(id)` when rows move |
| Images | `cacheWidth` near the shown size; a placeholder and an error widget for network images |
| Look | Colours and text styles from `Theme.of(context)`; check dark mode, large text and a small phone |
| Access | A label on every icon button (`tooltip` or `Semantics`); touch targets of at least 48 |
| Null safety | `!` only where null is impossible and the reason is visible; `late` only when set in `initState` |
| Secrets | Tokens in secure storage, not `SharedPreferences`. A key inside the app is public: call our server instead |
| Generated files | Change the source and run the project's generator; never edit `*.g.dart` or `*.freezed.dart` |
| Check | `flutter analyze` and the widget test for that screen: loading, error, double tap |
