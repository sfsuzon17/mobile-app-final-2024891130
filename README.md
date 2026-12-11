# Recipe Explorer <!-- PERSONALIZE: your app name -->

A Flutter app to browse recipes by category, search for meals, read the full
recipe, and save favorites on the device. Recipe data comes from
[TheMealDB](https://www.themealdb.com).

Final project for Mobile App Design (Flutter), semester 2026-2.

## Student

| | |
|---|---|
| Name | Farid Sheikh |
| Student ID | 2024891130 |
| App name | Recipe Explorer |
| Flutter version | Flutter 3.x.x • channel stable • ... <!-- paste the first line of `flutter --version` --> |

## Features

- **Home**: all meal categories in a grid (image and name).
- **Meal list**: tap a category to see its meals with thumbnails.
- **Meal detail**: image, name, category, area, ingredients with measures, and instructions.
- **Search**: search meals by name, with a clear message when nothing is found.
- **Favorites**: heart button on the detail screen; favorites are saved with
  `shared_preferences` and stay after the app restarts.
- **Bottom navigation bar**: Home, Search, Favorites.
- **Loading and error states**: a loading indicator while fetching, and a
  readable error message with a Retry button when the request fails.
- **About screen**: my name, student ID and photo (info button on the Home app bar).

## Optional extensions implemented

- [x] Random Meal button (shuffle icon on the Home app bar)
- [x] Pull-to-refresh on the Home grid and the Meal list
- [ ] Filtering meals by area
- [ ] Dark mode switch
- [ ] Open the recipe video on YouTube

## How to run

1. Install Flutter and start an Android emulator (or iOS simulator).
2. Clone this repository:
   ```
   git clone https://github.com/<username>/mobile-app-final-2024891130.git
   cd mobile-app-final-2024891130
   ```
3. Get the packages and run:
   ```
   flutter pub get
   flutter run
   ```

## Project structure

```
lib/
  main.dart                    App name, theme, bottom navigation bar
  models/
    category.dart              Category model with fromJson
    meal.dart                  Meal model with fromJson (collects the 20 ingredients)
  services/
    meal_api.dart              All calls to TheMealDB
    favorites_storage.dart     Saves favorites with shared_preferences
  screens/
    home_screen.dart           Categories grid, Random Meal, About button
    meal_list_screen.dart      Meals in one category
    meal_detail_screen.dart    Full recipe and favorite button
    search_screen.dart         Search by name
    favorites_screen.dart      Saved meals
    about_screen.dart          Name, student ID and photo
  widgets/
    meal_card.dart             One meal row (thumbnail + name)
    error_view.dart            Error message with Retry button
```

## Packages

- [http](https://pub.dev/packages/http) for API calls
- [shared_preferences](https://pub.dev/packages/shared_preferences) for saving favorites

## Screenshots

<!-- Take screenshots on the emulator, put them in a "screenshots" folder,
     and update the file names below. At least three are required. -->

| Home | Meal detail | Search | Favorites |
|---|---|---|---|
| ![Home](screenshots/home.png) | ![Detail](screenshots/detail.png) | ![Search](screenshots/search.png) | ![Favorites](screenshots/favorites.png) |
