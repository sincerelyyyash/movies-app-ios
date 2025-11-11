# BlockBiz iOS App

A native iOS app built with SwiftUI that lets users discover, search, and explore movies and TV shows. The app integrates with a movie and TV metadata API (configurable) and supports browsing trending content, viewing top-rated titles, exploring upcoming releases, and searching across movies and TV shows. A lightweight YouTube embed is used for trailers.

## Features
- Trending lists for movies and TV
- Top rated and upcoming sections
- Search for movies and TV shows with debounced queries
- Detail screens with richer metadata and trailer support
- Reusable horizontal and vertical list components
- Swift concurrency (`async/await`) networking with `URLSession`
- Centralized API configuration via `APIConfig.json`

## Architecture and Tech Stack
- SwiftUI for UI, Views and navigation
- `URLSession` for networking
- `Codable` models and `JSONDecoder.convertFromSnakeCase`
- Minimal MVVM: `ViewModel.swift`, `SearchViewModel.swift`
- Central config loader: `APIConfig.swift` loads `APIConfig.json` from the app bundle
- Error modeling: `Errors.swift` for API config and network errors
- UI constants and helpers in `constants.swift`

## Requirements
- Xcode 16 or later
- iOS 17 or later (deployment target can be adjusted in the project if needed)
- A valid API key for the configured movie/TV metadata provider

## Getting Started
1. Clone the repository.
2. Open `BlockBiz.xcodeproj` in Xcode.
3. Configure your API settings (see Configuration below).
4. Select a simulator or device.
5. Build and run.

## Configuration
All external endpoints and keys are configured in `APIConfig.json` and loaded at runtime by `APIConfig.swift`. This file is bundled with the app.

`BlockBiz/APIConfig.json`:

```json
{
    "apiBaseURL": "https://api.themoviedb.org",
    "apiKey": "<YOUR_API_KEY>",
    "youtubeBaseURL": "https://youtube.com/embed"
}
```

- Replace `<YOUR_API_KEY>` with your API key.
- The app builds URLs using `apiBaseURL` and `apiKey`, and appends `query` parameters where appropriate.
- The poster base URL is defined in `constants.swift` as `https://image.tmdb.org/t/p/w500`.

Security note:
- Do not commit real secrets to public repositories. Prefer storing keys securely or injecting them at build time for production distributions.

## Build and Run
- Open the project in Xcode, choose a target device or simulator, then press Run (⌘R).
- If you need to change the bundle identifier or signing, update the settings under the app target’s Signing & Capabilities.

## Project Structure
- `BlockBiz/BlockBizApp.swift`: App entry point.
- `BlockBiz/ContentView.swift`: Root tab layout wiring primary views.
- `BlockBiz/HomeView.swift`: Home surface with trending/top-rated sections.
- `BlockBiz/UpcomingView.swift`: Upcoming content list.
- `BlockBiz/SearchView.swift`, `BlockBiz/SearchViewModel.swift`: Search UI and logic.
- `BlockBiz/TitleDetailView.swift`: Title detail screen and trailer embedding.
- `BlockBiz/HorizontalListView.swift`, `BlockBiz/VerticalListView.swift`: Reusable list components.
- `BlockBiz/YoutubePlayer.swift`: Lightweight web-based YouTube trailer embed.
- `BlockBiz/DataFetcher.swift`: Networking layer for fetching lists and search results.
- `BlockBiz/APIConfig.swift`, `BlockBiz/APIConfig.json`: API configuration loader and values.
- `BlockBiz/constants.swift`: UI strings, symbols, poster URL utilities, and view helpers.
- `BlockBiz/Errors.swift`: Typed error definitions for config and network.
- `BlockBiz/Assets.xcassets`: App icons, colors, and other assets.
- `BlockBiz/Info.plist`: App configuration.

## Networking Overview
- `DataFetcher.fetchTitles(media:type:with:)` constructs endpoints based on media (`movie` or `tv`) and type (`trending`, `top_rated`, `upcoming`, `search`), appending the API key and optional search query.
- Responses are decoded into models using `JSONDecoder` with snake_case → camelCase conversion.
- Poster paths are normalized via `Constants.addPosterPath`.


