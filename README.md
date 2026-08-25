<div align="center">
	<img src="images/apxicon.svg" alt="News App icon" width="72">
	<h1>APEX PRESS EXCHANGE</h1>
	<p>A focused Flutter news reader powered by NewsAPI.org.</p>
	<p>
		<img src="https://img.shields.io/badge/Flutter-Dart%203.11.5-42A5F5?logo=flutter&logoColor=white" alt="Flutter and Dart">
		<img src="https://img.shields.io/badge/API-NewsAPI.org-111827?logo=googlecloud&logoColor=white" alt="NewsAPI.org">
		<img src="https://img.shields.io/badge/Status-Early%20development-F59E0B" alt="Early development">
	</p>
</div>

<p align="center">
	Browse publisher headlines, explore categories, and open readable article summaries in a clean mobile-first interface.
</p>

## <img src="images/apxicon.svg" alt="News App" width="20"> What It Does

News App loads current stories from NewsAPI.org and presents them through two discovery paths: publisher headlines and topic categories. A tap opens a detail view with the article image, title, source, date, and description.

## Highlights

| | Feature | Details |
|:---:|---|---|
| <img src="images/apxicon.svg" alt="Publisher" width="22"> | **Publisher headlines** | CNN, ARY News, Al Jazeera English, and Newsweek. |
| <img src="images/apxicon.svg" alt="Categories" width="22"> | **Topic discovery** | General, Entertainment, Sports, and Health. |
| <img src="images/apxicon.svg" alt="Article" width="22"> | **Article details** | Title, description, source, formatted date, and image. |
| <img src="images/apxicon.svg" alt="Performance" width="22"> | **Image caching** | Cached remote images with placeholders and fallback states. |
| <img src="images/apxicon.svg" alt="Loading" width="22"> | **Loading feedback** | SpinKit indicators for splash, API, and image loading. |


## Screenshots

<div align="center">

<table>
<tr>
<td><img src="https://github.com/user-attachments/assets/6c43d766-6a63-4d82-b548-6b4f7399bff3" width="250"/></td>
<td><img src="https://github.com/user-attachments/assets/53886448-7bee-4e7b-afb9-7949dd737362" width="250"/></td>
<td><img src="https://github.com/user-attachments/assets/4500492c-9360-442e-b68b-3b20b28d4b79" width="250"/></td>
</tr>

<tr>
<td><img src="https://github.com/user-attachments/assets/ebe9979a-80a7-4880-813e-59e34eef9430" width="250"/></td>
<td><img src="https://github.com/user-attachments/assets/001bc386-b998-4aaf-83ab-a55aa07c2da3" width="250"/></td>
<td><img src="https://github.com/user-attachments/assets/e342daea-7e2c-41f2-b682-bd6152b22427" width="250"/></td>
</tr>

<tr>
<td><img src="https://github.com/user-attachments/assets/27a6002d-89a0-4c37-a0ec-7dc2f0cb39e7" width="250"/></td>
<td><img src="https://github.com/user-attachments/assets/b075117e-e8b9-4c83-8e01-85453ea0a1cb" width="250"/></td>
<td><img src="https://github.com/user-attachments/assets/97f2bf51-2c2e-49ed-82f9-c99c4d0c5586" width="250"/></td>
</tr>

</table>

</div>
## User Flow

```text
Launch
	-> SplashScreen (5 seconds)
	-> Homescreen (CNN headlines + General articles)
			 -> Publisher menu -> change source -> reload headlines
			 -> Category icon -> Categories -> choose topic -> reload articles
			 -> Tap article -> DetailScreen -> Back
```

## Architecture

The app uses a small, understandable data flow:

1. **Views** manage widget layout, local selections, loading indicators, and route transitions.
2. **`Newsviewmodel`** exposes typed async methods to the UI and delegates data work.
3. **`NewsRepository`** creates NewsAPI URLs, performs HTTP GET requests, decodes JSON, and returns models.
4. **Models** convert API maps into nullable Dart objects.
5. **`FutureBuilder`** connects each request to its loading and data presentation.

```mermaid
flowchart LR
		A[main.dart] --> B[SplashScreen]
		B -->|5 seconds| C[Homescreen]
		C --> D[Categories]
		C --> E[DetailScreen]
		D --> E
		C --> F[Newsviewmodel]
		D --> F
		F --> G[NewsRepository]
		G -->|GET| H[NewsAPI.org]
		H --> I[NewsChannelHeadLinesModel]
		H --> J[CategoriesNewsModel]
		I --> C
		J --> C
		J --> D
```

## Project Structure

```text
news_app/
├── images/                  # Bundled SVG and raster assets
├── lib/
│   ├── main.dart            # App entry point
│   ├── Detailed Screen.dart # Article detail UI
│   ├── Models/              # API response models
│   ├── news_view_model/     # UI-facing data layer
│   ├── repository/          # HTTP and JSON handling
│   └── view/                # Splash, home, and category screens
├── test/                    # Flutter widget tests
├── analysis_options.yaml    # Dart and Flutter lint configuration
├── pubspec.yaml             # Project metadata and dependencies
└── pubspec.lock             # Resolved package versions
```

## Screens

| Screen | Purpose |
|---|---|
| **SplashScreen** | Displays `apxicon.svg`, `apx.svg`, and a five-second `SpinKitChasingDots` loader. |
| **Homescreen** | Shows a horizontal selected-publisher headline feed, a vertical General feed, the publisher menu, and the category action. |
| **Categories** | Offers General, Entertainment, Sports, and Health filters with a vertical article list. |
| **DetailScreen** | Presents a cached hero image and scrollable article metadata and description. |

## Widgets and Reuse

| Widget or API | Purpose |
|---|---|
| `MaterialApp`, `Scaffold`, `AppBar` | Application shell and page structure. |
| `PopupMenuButton<FilterList>` | Publisher selection. |
| `FutureBuilder` | Async loading-to-content rendering. |
| `ListView.builder` | Scrollable article lists. |
| `CachedNetworkImage` | Remote images, placeholders, and errors. |
| `SvgPicture.asset` | Bundled SVG branding. |
| `InkWell` and `Navigator` | Tappable content and route changes. |

There is no `lib/widgets/` directory and no project-defined reusable widget class yet. Reuse currently comes from Flutter widgets, SpinKit indicators, the view model, and the repository.

## <img src="images/apxicon.svg" alt="API" width="20"> API Reference

**Base URL:** `https://newsapi.org/v2`

| Method | Endpoint | Values used | Repository method |
|---|---|---|---|
| `GET` | `/everything` | `q=General`, `Entertainment`, `Sports`, `Health` | `fetchcategories(String categoryname)` |
| `GET` | `/top-headlines` | `sources=cnn`, `ary-news`, `al-jazeera-english`, `newsweek` | `fetchnewschannelheadlineapi(String channelname)` |

Both requests also append `apiKey`. Only HTTP `200` is accepted; other responses throw a generic exception.

### Response Fields

| API field | Model field | Current use |
|---|---|---|
| `status` | `status` | Parsed, not displayed. |
| `totalResults` | `totalResults` | Parsed, not displayed. |
| `articles` | `articles` | Drives article lists. |
| `source.id` | `Source.id` | Parsed, not displayed. |
| `source.name` | `Source.name` | Publisher label. |
| `title` | `Articles.title` | Cards and detail heading. |
| `description` | `Articles.description` | Detail body. |
| `urlToImage` | `Articles.urlToImage` | Article image. |
| `publishedAt` | `Articles.publishedAt` | Formatted as `MMM dd,yyyy`. |
| `author`, `url`, `content` | Matching fields | Parsed, not currently displayed. |

## Models and Services

| Layer | File | Role |
|---|---|---|
| Model | `lib/Models/Categoriesnewsmode.dart` | Maps `/everything` responses. |
| Model | `lib/Models/Newschannelheadlinesmodel.dart` | Maps `/top-headlines` responses. |
| View model | `lib/news_view_model/news view model.dart` | Forwards typed requests from views. |
| Repository | `lib/repository/news repository.dart` | HTTP requests and JSON decoding. |

## Dependencies

Versions are listed exactly as declared in `pubspec.yaml`; resolved versions come from `pubspec.lock`.

| Package | Declared | Resolved | Usage |
|---|---:|---:|---|
| `flutter` | SDK | SDK | Material UI and runtime. |
| `cupertino_icons` | `^1.0.8` | `1.0.9` | Declared but currently unused. |
| `flutter_test` | SDK | SDK | Widget testing. |
| `flutter_lints` | `^6.0.0` | `6.0.0` | Recommended lint rules. |
| `google_fonts` | `^8.2.1` | `8.2.1` | Poppins and Inter styles. |
| `flutter_spinkit` | `^5.2.2` | `5.2.2` | Loading indicators. |
| `http` | `^1.6.0` | `1.6.0` | NewsAPI GET requests. |
| `intl` | Unpinned | `0.20.2` | Date formatting. |
| `flutter_svg` | `^2.3.0` | `2.3.0` | SVG asset rendering. |
| `cached_network_image` | Unpinned | `3.4.1` | Cached article images. |

> Runtime packages are currently declared under `dev_dependencies`; move them to `dependencies` before release.

## Flutter Concepts

`StatelessWidget`, `StatefulWidget`, `initState`, `Timer`, `Future`, `async`/`await`, `FutureBuilder`, `setState`, `MediaQuery.sizeOf`, nullable models, `ListView`, `Stack`, `Card`, and `MaterialPageRoute` are used throughout the app. The splash uses `Navigator.pushReplacement`; category and article actions use `Navigator.push`.

### Loading and Animation

The app uses `flutter_spinkit` instead of custom animation controllers: chasing dots on the splash, fading circles for API loading, and three-bounce indicators for image/list loading. `CachedNetworkImage` supplies image placeholders and error states.

## Assets

`pubspec.yaml` registers the complete `images/` directory. The inspected Dart source references `apxicon.svg`, `apx.svg`, and `category.png`. `Container (1).png`, `Container.svg`, and `splash.jpg` are present but currently unused by the Dart source.

## Getting Started

### Requirements

- Flutter SDK with Dart constraint `^3.11.5`.
- A configured Flutter target: Android, iOS, web, Windows, macOS, or Linux.
- A valid NewsAPI.org key.

```bash

cd news_app
flutter pub get
flutter run
```

## Build and Test Commands

```bash
flutter build apk
flutter build appbundle
flutter test
flutter analyze
git diff --check
```

## Testing Status

The repository contains one default template test at `test/widget_test.dart`. It expects a counter, `0`, `1`, and an add button, but the current app starts on `SplashScreen`; therefore `flutter test` currently fails at the initial `0` assertion. `flutter analyze` was not available in the inspected shell because the Flutter executable was not on PATH.

## Current Limitations

- The NewsAPI key is hard-coded in `lib/repository/news repository.dart`.
- Runtime packages are under `dev_dependencies`; `intl` and `cached_network_image` are unpinned.
- API failures expose only a generic exception and there is no retry or empty-state UI.
- List rendering assumes fields such as `publishedAt` and `source` are present.
- The current widget test is outdated; model, repository, navigation, and screen tests are absent.
- No project-defined reusable widget layer exists.

## Future Improvements

Secure API configuration, corrected dependency placement, explicit error/empty/retry states, request caching, shared article models, pagination, article URL opening, accessibility labels, and meaningful widget/repository tests.

## Data and API Disclaimer

News content, images, availability, rate limits, licensing, and accuracy are controlled by NewsAPI.org and its sources. The embedded key should be considered exposed and rotated before distribution. Review NewsAPI terms and content/image rights before publishing.

## Author

       MUHAMMAD HASNAIN ANJUM 

