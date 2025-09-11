# VKU.DESKTOP-BROWSER Coding Agent Guide

## Project Overview
VKU.DESKTOP-BROWSER is a Flutter-based desktop web browser application. It follows a clean architecture approach with features organized into separate modules.

## Architecture
The project uses a **feature-first** architecture with **Clean Architecture** principles:

- **Features**: Each feature (browser, bookmark, history, download, settings) is a self-contained module with its own:
  - **Domain layer**: Contains business logic, entities, repositories interfaces, and use cases
  - **Data layer**: Implements repositories, data sources, and models
  - **Presentation layer**: Contains BLoC/Cubit state management, screens, and widgets

Example path structure: `lib/features/browser/{domain,data,presentation}/...`

## State Management
- Uses **Flutter BLoC** with **Cubits** for state management
- All features initialized in `main.dart` with dependency injection
- State objects are created using **Freezed** for immutability

Example from `browser_cubit.dart`:
```dart
class BrowserCubit extends Cubit<BrowserState> {
  final GetBrowserInfoUseCase getBrowserInfo;
  final SetZoomLevelUseCase setZoomLevel;
  // ...
}
```

## Key Features and Integration Points

### WebView Integration
- Uses both `flutter_inappwebview` and `webview_flutter` for web rendering
- WebView controllers are managed in `HomeScreen` class

### Download System
- Uses `flutter_downloader` plugin for background downloads
- Initialization happens in `main.dart` via `DownloadDependencyInjection.initialize()`
- WebView downloads are intercepted through `WebViewDownloadInterceptor`

### Browser Features
- History tracking (with enable/disable option)
- Bookmarks management
- Download handling
- Search suggestions via Google API

## Common Workflows

### Adding a New Feature
1. Create directory structure: `lib/features/your_feature/{domain,data,presentation}/...`
2. Define entities and repository interfaces in domain layer
3. Implement data sources and repositories in data layer
4. Create state management with Cubits and UI components
5. Register in `main.dart` with dependency injection

### Adding Web Functionality
Add JavaScript evaluations to `HomeScreen`:
```dart
webViewController?.evaluateJavascript(source: "your_js_code_here");
```

### Working with Downloads
- Use the `DownloadManager` to initiate and track downloads
- Update the UI through the `DownloadCubit`

## Project Setup and Commands
- Use `flutter pub get` to install dependencies
- Use `flutter run -d windows` for Windows desktop build
- Use `flutter run -d linux` for Linux desktop build
- Use `flutter run -d macos` for macOS desktop build

## Testing
The project uses standard Flutter testing practices. Create tests in the `test/` directory for each feature.
