# Cinema App (Flutter)

Cross-platform ֆիլմերի և սերիալների կատալոգի Flutter հավելված (`my_app`), որը կառուցված է մոդուլային/feature-based ճարտարապետությամբ և աշխատում է տեղական տվյալների ու պաստառների հիման վրա (`assets/images/`):

## Հիմնական էկրաններ
- **Home (`lib/features/home/home_screen.dart`)** — ընտրանի և կատալոգի բաժիններ
- **Search (`lib/features/search/search_screen.dart`)** — որոնում կատալոգում
- **My List (`lib/features/my_list/my_list_screen.dart`)** — պահպանված և դիտացանկի միավորներ
- **Details (`lib/features/details/details_screen.dart`)** — ֆիլմի կամ սերիալի մանրամասն դիտում
- **Rate & Review (`lib/features/rate/rate_review_screen.dart`)** — գնահատական և կարծիք
- **Stats (`lib/features/stats/stats_screen.dart`)** — դիտումների և գնահատականների ամփոփ ցուցանիշներ

## Կառուցվածք
- `lib/main.dart` — հավելվածի մուտքի կետ
- `lib/models/media_items.dart` — մեդիա միավորների մոդել
- `lib/data/movies_data.dart` — տեղական նախնական տվյալներ
- `lib/core/theme/` — թեմաներ և գունային համակարգ (`app_colors.dart`, `app_theme.dart`)
- `lib/core/widgets/` — վերօգտագործվող UI բաղադրիչներ
- `lib/features/shell/main_shell.dart` — հիմնական նավիգացիա
- `assets/images/` — տեղական պաստառներ

## Գործարկում
```bash
flutter pub get
flutter analyze
flutter run