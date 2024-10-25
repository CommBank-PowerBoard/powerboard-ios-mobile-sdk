# Changelog

## [1.2.0] - 25-09-2024

### Added

- Access token functionality to widget contracts
- Moved network logic into separate dependency module
- `enableTestMode` flag to `MobileSDKConfig` initialisation 

### Changed

- Card widget input field error label(s) update
- Removed `publicKey` functionality, in place of `accessToken`
- Renamed "MastercardSRC" to "ClickToPay"
- Improved error handling for WebView and NetworkLib
- Added initial loader state to WebView (3DS & ClickToPay)
- Updated client-sdk version to `v1.108.3`
- Updated NetworkLib to `1.1.0`

### Fixed

- Checkout Example flow(s) for card details
- Expiry and CVV alignment issues
- Scroll issue on WebViews
- Presenting Afterpay SDK with top VC