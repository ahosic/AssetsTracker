# Assets Tracker

- This is a simple showcase app that fetches and shows current market values about crypto coins. 
- The main list shows the top 10 best and top 10 worst performing crypto assets.
- Crypto assets can be marked as Favorites and are stored in UserDefaults.

**Key facts:**

- SwiftUI lifecycle app
- In combination of UIKit ViewController to demonstrate bridging into UIKit world
- Usage of Swift Concurrency
- Swift Testing for testing
- Architecture: MVVM with repositories
- Adopts Observation framework
- iOS Keychain for secrets storage
- Test-driven development
- Minimum deployment target: **iOS 18**

> [!IMPORTANT]  
> In order to fetch market data of crypto assets, an API key is required. A free API key can be obtained from [CoinCap API Manager](https://pro.coincap.io/dashboard). The API key needs to be set in the Settings tab of the Assets Tracker app.

## Features

The app consists of three features

- Assets (SwiftUI)
    - Fetches the data from a remote service.
    - Shows a list of assets
    - Assets can be filtered by **Top 10 best** and **Top 10 worst assets**
    - Tapping on an asset opens the Asset details
    - Pull to refresh to force a refresh of the data
- Asset Details (UIKit)
    - Shows the name, symbol, price and marketCap of an asset
    - Asset can be marked as favorite
- Favorites (SwiftUI)
    - Provides a list of favorite assets
    - Swiping on an asset reveals a button to remove the asset from the favorites
    - Favorites are persisted in UserDefaults
    - Tapping on a favorite asset shows the details screen
- Settings (SwiftUI)
    - Configuration of server API key
    
## Screenshots

<img src="/Screenshots/assets.png" width="200" title="Assets" alt="Assets"> <img src="/Screenshots/asset-details.png" width="200" title="Asset-Details" alt="Asset-Details"> <img src="/Screenshots/favorites.png" width="200" title="Favorites" alt="Favorites"> <img src="/Screenshots/settings.png" width="200" title="Settings" alt="Settings">
    
## Implementation details

### Architecture

#### Models

* Asset: Contains the information about an asset e.g. name, symbol, change in percent etc.
* Rate: Contains the exchange rate for a currency relative to USD.
* Additional models:
    * Price: Provides a formatted price information based on a price in USD and an exchange rate
    * CurrencyId: An enum of currencies for which exchange rates can be fetched (currently only EUR)
    * AlertItem: A structure holidng information for an alert e. g. used for error handling.

#### Network Layer

* NetworkController: Fetches data from a specified endpoint. If a network call fails, it can retry the call for certain number of times (specified with the `maxAttempts` parameter)
* Endpoint: Used for URL construction. Contains extensions with predefined endpoints.

#### Data Layer

* RemoteAssetsRepository: Holds all fetched assets in memory. Provides methods for fetching assets remotely using the NetworkController.
* SecretsManager: Provides methods for storing and retrieving of secrets from an underlying secrets store. Caches secrets for in-memory access.
* KeychainStore: A secret store for storing secrets in the iOS Keychain. Used as secrets store by the SecretsManager.

#### ViewModels

* AssetsViewModel: Fetches assets for the Assets view and filters them based on the selected filter (Top Best/Top Worst). Provides also the current exchange rate to the Assets view.
* AssetDetailsViewModel: Simple ViewModel providing the data of the Asset and Rate model to the AssetDetailsViewController.
* FavoritesViewModel: Manages favorites in UserDefaults. Combines their IDs with actual Asset models and provides them to the Favorites view. Provides also the current exchange rate to the Favorites view for converting shown prices.
* SettingsViewModel: Manages interaction between Settings view and stored secrets.

#### Views

* Assets: Shows a list of fetched assets. Implemented in SwiftUI
* Asset Details: Shows information about an asset in detail. Implemented in UIKit with SwiftUI <> UIKit bridging. Consists of a UIStackView with UIKit views.
* Favorites: Shows a list of favorite assets.
* Settings: Provides option to set the server API key.

### Testing

* Important code paths tested using Swift Testing framework
* Some JSON test resources have also been provided to test the behavior of the networking and data decoding
* Usage of stubs and test fixtures to simplify testing with dependencies.
