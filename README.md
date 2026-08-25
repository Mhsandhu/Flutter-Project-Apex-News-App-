# <img src="images/apxicon.svg" alt="News App icon" width="28"> News App

News App is a Flutter application that displays current articles from NewsAPI.org. It combines channel headlines, category-based discovery, cached article images, and a focused article detail screen in a simple mobile news-reading flow.

## Purpose

The project provides a small, API-driven news reader for browsing headlines by publisher or topic and opening an article summary with its source and publication date.

## <img src="images/apxicon.svg" alt="News icon" width="20"> Main Features

| Feature | What the source code implements |
| --- | --- |
| <img src="images/apxicon.svg" alt="News icon" width="18"> Publisher headlines | Loads top headlines for CNN, ARY News, Al Jazeera English, or Newsweek. |
| <img src="images/apxicon.svg" alt="News icon" width="18"> Category browsing | Loads General, Entertainment, Sports, or Health articles. |
| <img src="images/apxicon.svg" alt="News icon" width="18"> Article details | Opens an article summary with title, image, description, source, and formatted date. |
| <img src="images/apxicon.svg" alt="News icon" width="18"> Image handling | Uses `cached_network_image` placeholders, fallbacks, and an error icon. |
| <img src="images/apxicon.svg" alt="News icon" width="18"> Loading feedback | Uses `flutter_spinkit` indicators during API and image loading. |
| <img src="images/apxicon.svg" alt="News icon" width="18"> Branded UI | Uses the bundled SVG logo assets and Google Fonts styling. |

## <img src="images/apxicon.svg" alt="News icon" width="20"> Screenshots

No screenshots are currently committed to the repository. This section is intentionally kept single and can be updated when approved app captures are added.

## User Flow

1. `main.dart` starts `MyApp` and opens `SplashScreen`.
2. The splash screen displays the bundled logo SVGs and a chasing-dots loader for five seconds.
3. `Navigator.pushReplacement` moves the user to `Homescreen`.
4. The home screen requests top headlines for the default `cnn` source and shows them in a horizontal featured list.
5. The home screen also requests the default `General` category and shows a vertical article list.
6. The publisher menu changes the selected NewsAPI source to CNN, ARY News, Al Jazeera English, or Newsweek and rebuilds the screen.
7. The category icon opens `Categories`, where the user can select General, Entertainment, Sports, or Health.
8. Tapping an article from either list opens `DetailScreen`.
9. The detail screen displays the article image, title, source, formatted publication date, and description. The standard back button returns to the previous screen.

## Architecture

The project follows a lightweight repository and view-model arrangement:

- **Views** own the Flutter widget trees, local selection state, loading indicators, and navigation.
- **`Newsviewmodel`** is the UI-facing middle layer. It forwards category and publisher requests to `NewsRepository`.
- **`NewsRepository`** builds NewsAPI URLs, performs HTTP GET requests, decodes JSON, checks for HTTP 200, and creates typed model objects.
- **Models** map the NewsAPI response into Dart objects. The two model files currently contain equivalent `status`, `totalResults`, `articles`, `Source`, and article fields.
- **`FutureBuilder`** connects asynchronous repository calls to loading and data states in the home and category views.

```mermaid
flowchart TD
	A[main.dart] --> B[MyApp]
	B --> C[SplashScreen]
	C -->|5 second replacement| D[Homescreen]
	D -->|category icon| E[Categories]
	D -->|article tap| F[DetailScreen]
	E -->|article tap| F
	D --> G[Newsviewmodel]
	E --> G
	G --> H[NewsRepository]
	H -->|HTTP GET| I[NewsAPI.org]
	H --> J[NewsChannelHeadLinesModel]
	H --> K[CategoriesNewsModel]
	J --> D
	K --> D
	K --> E
```

## Project Structure

```text
news_app/
├── images/
│   ├── apx.svg
│   ├── apxicon.svg
│   ├── category.png
│   ├── Container (1).png
│   ├── Container.svg
│   └── splash.jpg
├── lib/
│   ├── main.dart
│   ├── Detailed Screen.dart
│   ├── Models/
│   │   ├── Categoriesnewsmode.dart
│   │   └── Newschannelheadlinesmodel.dart
│   ├── news_view_model/
│   │   └── news view model.dart
│   ├── repository/
│   │   └── news repository.dart
│   └── view/
│       ├── category.dart
│       ├── homescreen.dart
│       └── splashScreen.dart
├── test/
│   └── widget_test.dart
├── analysis_options.yaml
├── pubspec.yaml
└── pubspec.lock
```

## Screens

| Screen | Responsibility |
| --- | --- |
| **SplashScreen** | Shows the `apxicon.svg` and `apx.svg` branding with a five-second `SpinKitChasingDots` loader, then replaces itself with `Homescreen`. |
| **Homescreen** | Shows selected publisher headlines in a horizontal featured carousel-like list and category articles in a vertical list. It also provides the publisher popup menu and category navigation icon. |
| **Categories** | Provides horizontal category choices for General, Entertainment, Sports, and Health, then loads matching articles in a vertical list. |
| **DetailScreen** | Shows a large cached image, article title, source, formatted date, and description in a scrollable detail layout. |

## Important Widgets

The app uses Flutter's built-in widgets rather than a custom widget library:

| Widget | Purpose |
| --- | --- |
| `MaterialApp` | Application root with the splash screen as its home. |
| `Scaffold` and `AppBar` | Page structure and screen-level navigation/actions. |
| `PopupMenuButton<FilterList>` | Publisher selection on the home screen. |
| `FutureBuilder` | Renders loading indicators until API futures return data. |
| `ListView` / `ListView.builder` | Displays scrollable article and category content. |
| `CachedNetworkImage` | Loads remote article images with placeholders and error handling. |
| `SvgPicture.asset` | Renders the bundled SVG branding. |
| `InkWell` and `Navigator` | Makes articles and navigation controls interactive. |

### Reusable Widgets

There are no project-defined reusable widget classes under `lib/widgets/`. Reuse currently comes from Flutter widgets, `CachedNetworkImage`, `SpinKit` indicators, and the shared `Newsviewmodel`/repository flow.

## <img src="images/apxicon.svg" alt="News icon" width="20"> API Documentation

### Base URL

```text
https://newsapi.org/v2
```

The repository currently appends the API key directly to each request URL. The key is omitted from this documentation for security.

### Endpoints

| Method | Endpoint | Query values used | Repository method |
| --- | --- | --- | --- |
| `GET` | `/everything` | `q=General`, `Entertainment`, `Sports`, or `Health`; `apiKey` | `fetchcategories(String categoryname)` |
| `GET` | `/top-headlines` | `sources=cnn`, `ary-news`, `al-jazeera-english`, or `newsweek`; `apiKey` | `fetchnewschannelheadlineapi(String channelname)` |

The application treats only HTTP `200` as success. Other status codes throw a generic `Exception('error')`.

### Response Fields Used

Both model classes decode the following NewsAPI response structure:

| Response path | Dart field | Used in UI |
| --- | --- | --- |
| `status` | `status` | Parsed and retained by the models; not displayed. |
| `totalResults` | `totalResults` | Parsed and retained by the models; not displayed. |
| `articles` | `articles` | Drives article lists. |
| `articles[].source.id` | `Source.id` | Parsed; not displayed. |
| `articles[].source.name` | `Source.name` | Displayed as publisher/source. |
| `articles[].title` | `Articles.title` | Displayed in article cards and details. |
| `articles[].description` | `Articles.description` | Displayed on the detail screen. |
| `articles[].urlToImage` | `Articles.urlToImage` | Used for article images. |
| `articles[].publishedAt` | `Articles.publishedAt` | Parsed and formatted as `MMM dd,yyyy`. |
| `articles[].author`, `url`, `content` | Matching nullable fields | Parsed by the models but not currently displayed. |

## Models and Services

| Layer | File | Role |
| --- | --- | --- |
| Model | `lib/Models/Categoriesnewsmode.dart` | Maps `/everything` responses, articles, and sources. |
| Model | `lib/Models/Newschannelheadlinesmodel.dart` | Maps `/top-headlines` responses, articles, and sources. |
| View model | `lib/news_view_model/news view model.dart` | Exposes typed async methods to the views and delegates to the repository. |
| Repository | `lib/repository/news repository.dart` | Performs HTTP requests and JSON decoding. |

## Dependencies

Versions below are taken from `pubspec.yaml`; resolved versions are included where the lockfile records them. Several runtime packages are currently declared under `dev_dependencies`, which should be corrected in `pubspec.yaml` before release.

| Package | Declared version | Resolved version | Actual usage |
| --- | --- | --- | --- |
| `flutter` | SDK | `0.0.0` SDK marker | Material UI and application runtime. |
| `cupertino_icons` | `^1.0.8` | `1.0.9` | Declared but currently unused; no `CupertinoIcons` import exists. |
| `flutter_test` | SDK | `0.0.0` SDK marker | Widget test framework. |
| `flutter_lints` | `^6.0.0` | `6.0.0` | Enables the recommended lint set through `analysis_options.yaml`. |
| `google_fonts` | `^8.2.1` | `8.2.1` | Provides Poppins and Inter text styles. |
| `flutter_spinkit` | `^5.2.2` | `5.2.2` | Provides splash, API, and image loading indicators. |
| `http` | `^1.6.0` | `1.6.0` | Sends NewsAPI GET requests. |
| `intl` | Unpinned | `0.20.2` | Formats article dates with `DateFormat`. |
| `flutter_svg` | `^2.3.0` | `2.3.0` | Renders `apx.svg` and `apxicon.svg`. |
| `cached_network_image` | Unpinned | `3.4.1` | Caches and displays remote article images. |

## Flutter Concepts Used

- `StatelessWidget` and `StatefulWidget` for app, splash, home, category, and detail screens.
- `initState` and `Timer` for delayed splash navigation.
- `Future`, `async`/`await`, and `FutureBuilder` for asynchronous network data.
- `setState` for publisher and category selection.
- `Navigator.push` and `Navigator.pushReplacement` for screen transitions.
- `MaterialApp`, `Scaffold`, `AppBar`, `PopupMenuButton`, `ListView`, `Stack`, `Card`, and `InkWell` for the UI.
- `MediaQuery.sizeOf` for layout sizing based on the device dimensions.
- Nullable model fields for API values that may be absent.

## Animations, Loading, and Navigation

The source uses animated `flutter_spinkit` indicators rather than custom animation controllers: chasing dots on the splash screen, fading circles for API loading, and three-bounce indicators for image/list loading. Navigation is performed with `MaterialPageRoute`; the splash uses replacement navigation, while article and category actions push new routes.

## Assets

The `images/` directory is registered in `pubspec.yaml` with `- images/`. The code currently uses `apxicon.svg` and `apx.svg` on the splash and home screens, and `category.png` for the home screen category action. Other checked-in image assets are available in the folder but are not referenced by the inspected Dart source.

## Getting Started

### Requirements

- Flutter SDK with Dart SDK constraint `^3.11.5`.
- A configured Android, iOS, web, Windows, macOS, or Linux Flutter target.
- A valid NewsAPI.org key with access to the requested endpoints.

### Setup

```bash
git clone <repository-url>
cd news_app
flutter pub get
```

The current repository embeds the NewsAPI key in `lib/repository/news repository.dart`. For any shared or production build, move it to a secure configuration mechanism and rotate the exposed key.

## Run, Build, and Test

```bash
# Run on a connected device or emulator
flutter run

# Build Android APK
flutter build apk

# Build a release app bundle
flutter build appbundle

# Run all tests
flutter test

# Run static analysis
flutter analyze

# Check whitespace errors in the working tree
git diff --check
```

## Testing Status

The repository contains one test at `test/widget_test.dart`. It is the default counter-app smoke test and does not match the current `MyApp` implementation: it expects `0`, `1`, and an add button that are not present. In the inspected environment, `flutter test` fails at the initial `0` assertion. `flutter analyze` could not be run because the `flutter` executable was not available on the shell PATH.

## Current Limitations

- The API key is hard-coded in the repository source.
- Runtime dependencies are placed under `dev_dependencies` in `pubspec.yaml`.
- `intl` and `cached_network_image` are declared without version constraints.
- API and image error states do not show user-facing retry or error messages; non-200 API responses become a generic exception.
- The app assumes nullable API fields such as `publishedAt` and `source` are present when building list/detail content.
- The default widget test is outdated and currently fails.
- There are no dedicated tests for repository parsing, navigation, loading states, or article rendering.
- No project-defined reusable widget layer exists yet.

## Future Improvements

- Move the API key to secure, environment-specific configuration and avoid exposing it in the client when possible.
- Move runtime packages to `dependencies` and pin or intentionally constrain all package versions.
- Add explicit loading, empty, error, and retry states for API requests.
- Cache request futures or introduce a state-management approach to avoid repeated fetches during rebuilds.
- Replace duplicated article model definitions with shared model types.
- Add repository, model, widget, and navigation tests, then replace the template counter test.
- Add pagination, article URL opening, and accessibility labels if those workflows are required.

## Data and API Disclaimer

This application depends on NewsAPI.org and displays data returned by that service. Availability, rate limits, licensing, article content, images, and source accuracy are controlled by the upstream provider. The repository's embedded API key should be treated as compromised and replaced before distribution. Confirm NewsAPI terms and the rights for displayed article data and images before publishing.

## Author

**Author:** Not specified in the project source or metadata.
