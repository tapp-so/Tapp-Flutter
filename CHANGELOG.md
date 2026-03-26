## 1.1.0

* Removed test-only Flutter API surface:
  - Removed `simulateTestEvent()`
  - Removed `onTestListener`
* Removed native Android bridge wiring for test-only method/event hooks.
* Unified method channel usage for `getPlatformVersion` with the production channel (`com.tapp.so/methods`).
* Hardened unsupported-platform behavior to avoid runtime `_TypeError` and return safe defaults.
* Added iOS `getPlatformVersion` native handling.
* Refreshed README integration docs and publish metadata for release.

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
