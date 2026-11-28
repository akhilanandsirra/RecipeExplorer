# RestaurantExplorer

RestaurantExplorer is a SwiftUI practice project for browsing recipes. The Discover screen uses the DummyJSON recipes API and shows each recipe’s photo, cuisine, rating, and combined prep and cook time.

## Preview

<img src="docs/screenshots/discover-dark.png" alt="Discover screen in dark mode showing recipes with photos, cuisines, ratings, and cooking times" width="300">

## Run locally

1. Clone the repository and open the Xcode project.

   ```sh
   git clone https://github.com/akhilanandsirra/RestaurantExplorer.git
   cd RestaurantExplorer
   open RestaurantExplorer.xcodeproj
   ```

2. Select the **RestaurantExplorer** scheme and an iPhone or iPad simulator running iOS 17.0 or later. The project’s minimum deployment target is iOS 17.0.
3. Press **⌘R** to run. The app needs an internet connection to load recipes and images. The project requires no API key.

## Features

- Browse recipes on the Discover screen and pull down to refresh.
- See a loading indicator while the initial request runs, an empty state when no recipes are returned, and a Retry button if the initial load fails.
- Load recipe photos asynchronously and show a placeholder when an image fails to load.

## Architecture

The app uses Model–View–ViewModel (MVVM). `RestaurantExplorerApp` opens the Discover screen, and `RestaurantListView` owns the view model and reacts to its published state.

| Layer | Responsibility |
| --- | --- |
| [Views](RestaurantExplorer/Views) | `RestaurantListView` renders screen state and triggers initial loading, retry, and refresh. `RestaurantRowView` displays each recipe and loads its thumbnail with `AsyncImage`. |
| [View models](RestaurantExplorer/ViewModels) | `RestaurantViewModel` fetches recipes through an injected `NetworkServiceProtocol` and publishes the list, loading state, and errors. |
| [Services](RestaurantExplorer/Services) | `NetworkService` uses `URLSession` to fetch data, checks the HTTP response, and decodes JSON. |
| [Models](RestaurantExplorer/Models) | `RestaurantResponse` represents the API response, and each `Restaurant` represents one recipe and computes its total cook and prep time. |
