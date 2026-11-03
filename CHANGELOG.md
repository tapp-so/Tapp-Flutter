## 2.0.0

* **Breaking:** minimum iOS is now 15.0. Apps targeting iOS 12, 13, or 14 must raise their deployment target before upgrading.
* Pinned iOS native dependencies: `Tapp` `1.1.23` and `Tapp-Networking` `1.1.7`.
* iOS: the Tapp affiliate device-match request now uses the updated `/v1/ref/touch` endpoint. That behavior lives inside Tapp 1.1.23. Dart and method-channel signatures are unchanged.
* Bumped Android native dependency to `Tapp-Native:1.1.6`. A repeat install whose impression was already counted (within about 90 days) receives the deferred link instead of a resolve failure. When the Play Install Referrer carries no Tapp match ID, the install is reported as not attributed instead of re-sending the device-match request on every cold start.
* No Dart API, model, or method-channel signature changes.

## 1.1.1

* Bumped Android native dependency to `Tapp-Native:1.1.5`.
* Pinned iOS native dependencies: `Tapp` `1.1.22` and `Tapp-Networking` `1.1.6`.
* No public Dart API, model, or native bridge signature changes.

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
