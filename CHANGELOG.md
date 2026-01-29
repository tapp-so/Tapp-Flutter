## 1.0.0

* Initial stable release
* Full iOS and Android support
* Core SDK methods:
  - `start()` - Initialize SDK with callbacks
  - `shouldProcess()` - Check if URL should be handled
  - `generateUrl()` - Generate affiliate URLs
  - `handleTappEvent()` - Track conversion events with metadata
  - `fetchLinkData()` - Fetch link attribution data
  - `fetchOriginLinkData()` - Fetch original install attribution
* Event listeners:
  - `onDeferredDeepLink` - Receive deferred deep link attributions
  - `onFailResolvingUrl` - Handle URL resolution errors
* Deferred deep link handling via callbacks
* Event streaming for real-time attribution updates
