## Unreleased

* Android: The plugin no longer logs `authToken`, `tappToken`, or raw method arguments.

## 2.0.2

* This change pins iOS `Tapp` to `1.1.26` and `Tapp-Networking` to `1.1.8`. These native versions give SDK errors readable descriptions, for example when Tapp rejects the credentials (HTTP 401).
* `Tapp` `1.1.25` and later are published only to the `tapp-so/Specs` CocoaPods repo. Apps must add `source 'https://github.com/tapp-so/Specs.git'` followed by `source 'https://cdn.cocoapods.org/'` at the top of `ios/Podfile`.
* iOS: `Tapp.shouldProcess` and `fetchLinkData` apply the same check under an MMP affiliate.
* iOS: Deferred link data is stored even when no delegate is set, so `fetchOriginLinkData` can return it.
* No Dart API, model, or method-channel signature changes.

## 2.0.1

* This patch pins iOS `Tapp` to `1.1.24` and keeps `Tapp-Networking` at `1.1.7`.
* Tapp 1.1.24 includes the stale-keychain affiliate configuration fix from Tapp-iOS: the affiliate/environment configuration is re-saved correctly.

## 2.0.0

* **Breaking:** minimum iOS is now 15.0, required by Tapp 1.1.23 / Tapp-Networking 1.1.7. Apps targeting iOS 13 or 14 must raise their deployment target.
* Pinned iOS native dependencies: `Tapp` `1.1.23` and `Tapp-Networking` `1.1.7`.
* iOS: the Tapp affiliate device-match request now uses the updated `/v1/ref/touch` endpoint. That behavior lives inside Tapp 1.1.23. Dart and method-channel signatures are unchanged. The request contents are unchanged.
* Bumped Android native dependency to `Tapp-Native:1.1.6`:
  * A repeat install whose impression was already counted (within about 90 days) receives the deferred link instead of a resolve failure.
  * Tapp-Core now declares `android.permission.INTERNET`, which is merged into consuming apps. This fixes SDK requests failing in release builds of apps that did not declare the permission themselves (Flutter's app template adds it only to the debug and profile manifests).
  * The device-match request is retried at most once, and only after a network error, a timeout, HTTP 429, or HTTP 5xx. Other errors are not retried.
  * The install is reported as not attributed (no Dart event is emitted) instead of re-sending the device-match request on every cold start when the Play Install Referrer carries no Tapp match ID, when the backend answers 404 "Data miss-match", or when it answers 422 for a missing match ID after the real referrer was sent.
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
