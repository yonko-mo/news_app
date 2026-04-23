# NewsCloud

A Flutter learning project that demonstrates how to consume a REST API, parse JSON data, and display dynamic content in a clean news application UI.

## Overview

`NewsCloud` is a simple news app built as a practical example for learning how to work with APIs in Flutter.

The app fetches top headlines from [NewsAPI](https://newsapi.org/) based on category, converts the API response into Dart models, and displays the data using reusable widgets.

## What Is Implemented

This project includes practical examples of:

- Consuming a REST API using `Dio`
- Parsing JSON into Dart models
- Separating the project into `models`, `services`, `views`, and `widgets`
- Building a category-based news browsing experience
- Navigating between screens using `Navigator`
- Displaying remote images with `cached_network_image`
- Handling loading state while waiting for API data
- Handling invalid or missing article images gracefully
- Using `FutureBuilder` to render asynchronous API results
- Building scrollable layouts with `CustomScrollView`, `SliverList`, and `SliverToBoxAdapter`
- Using local assets for category cards

## Features

- Home screen with multiple news categories
- Category cards with local images
- Separate screen for each category
- Top headlines fetched from an external API
- Article card UI with image, title, and subtitle
- Loading indicator while data is being fetched
- Fallback UI for broken or missing images

## Tech Stack

- Flutter
- Dart
- Dio
- Cached Network Image
- NewsAPI

## Project Structure

```text
lib/
|-- main.dart
|-- models/
|   |-- article_model.dart
|   |-- category_model.dart
|-- services/
|   |-- news_service.dart
|-- views/
|   |-- news_views.dart
|   |-- category_view.dart
|-- widgets/
|   |-- category_card.dart
|   |-- category_list_view.dart
|   |-- news_list_view.dart
|   |-- news_list_view_builder.dart
|   |-- news_tiles.dart
|   |-- loading_indicator.dart
|   |-- error_message.dart
```

## How The App Works

1. The app starts from `main.dart` and opens `NewsView`.
2. The home screen shows a horizontal list of categories.
3. When a category is selected, the app navigates to `CategoryView`.
4. `NewsService` sends a request to the NewsAPI endpoint using `Dio`.
5. The response is converted into a list of `ArticleModel`.
6. `FutureBuilder` waits for the result and updates the UI automatically.
7. Articles are displayed in a scrollable list using reusable widgets.

## API Endpoint Used

The project currently uses:

```text
https://newsapi.org/v2/top-headlines
```

Example query parameters:

- `country=us`
- `category=business`
- `apiKey=YOUR_API_KEY`

## Packages Used

```yaml
dependencies:
  dio: ^5.9.2
  cached_network_image: ^3.3.1
```

## Getting Started

1. Install Flutter on your machine.
2. Clone the project.
3. Run:

```bash
flutter pub get
```

4. Create an API key from [NewsAPI](https://newsapi.org/).
5. Add your API key inside `lib/services/news_service.dart`.
6. Run the app:

```bash
flutter run
```

## Learning Goals Covered

This project is useful for practicing:

- API integration in Flutter
- Async programming with `Future`
- JSON parsing
- Reusable widget design
- Basic app architecture
- Navigation between screens
- Displaying network and local images together

## Notes

- The API key is currently written directly inside the service file for learning simplicity.
- In production apps, it is better to move secrets out of source code.
- The project is focused on learning API integration and UI rendering, not on advanced state management.

## Possible Improvements

- Add pull-to-refresh
- Add article details screen
- Open full article in browser
- Add search functionality
- Improve error handling for API failures
- Store the API key securely using environment variables or a config layer
- Add state management such as Cubit, Bloc, or Provider

## Author

Built as a Flutter practice project for learning how to use APIs inside a real application flow.
