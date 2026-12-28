# CodeNova website (Flutter)

## Run
```
flutter pub get
flutter run -d chrome
```

## Build for hosting
```
flutter build web --release -t lib/prod.dart
```
Upload everything inside `build/web` to your hosting.

## Where to change things
| What | File |
| --- | --- |
| Email, phone, working hours | `lib/utils/app_constants.dart` |
| Services, technologies, questions | `lib/models/static_data.dart` |
| Headings and button text | `lib/utils/strings.dart` |
| Colours | `lib/themes/app_colors.dart` |
| Text sizes | `lib/themes/app_textstyles.dart` |
| Pages and URLs | `lib/routes/routes.dart` and `lib/routes/routes_string.dart` |

## Add a new page
1. Add the route name in `routes_string.dart`.
2. Make the screen in `views/screens/<page>/` and use `SitePage` for the layout.
3. Add a `GetPage` in `routes.dart`. If the page has data, add a controller and a binding.
4. Add the page to `sitePages` in `views/widget/site_nav_bar.dart`. The menu and footer update from it.
