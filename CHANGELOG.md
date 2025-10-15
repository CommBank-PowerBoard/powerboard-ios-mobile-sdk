# Changelog

## [4.1.0] - 2025-10-03

### Changed

- Implemented native PayPal checkout flow using the latest PayPal SDK (`2.0.0`)
- Updated to use PayPal's native button; removed reliance on web views for PayPal
- Updated existing widget errors to propagate underlying network errors
- General improvements to `AddressWidget` (input UX and defaults)

### Fixed

- `AddressWidget` will now scroll active text field to prevent keyboard overlap
- `CardDetailsWidget` cursor positioning while editing card number and expiry fields
- `CardDetailsWidget` will now show approapriate keyboard type for each text field
- Security code validation not refreshing when switching between card schemes
- Cardholder name validation issues (including hyphen handling and invalid characters)
- `ColesPayWidget` will no longer get reset when changing device orientation
- `GiftCardWidget` PIN length validation

### Added

- Voiceover readouts for various loading states across the widgets

### Removed

- All WebView dependencies related to PayPal checkout

## [4.0.0] - 2025-07-17

### Added

- New customisations for all Widgets with `Appearance` added to all Widget contracts

### Changed

- `Config` param standardised to all Widget contracts
- Handling of token callback results for Wallets now within SDK processing

### Fixed

- Address Widget popup will now disappear when search text is removed
- Card Details Widget security code validation on card type change not triggering

## [3.0.0] - 2025-04-02

### Added

- Add support for high contrast accessibility colors.
- Add support for hardware and software keyboard navigation.
- Add support for autofill for the text fields in widgets.

### Changed

- `Theme()` object now receives only a single color instead of the light mode and dark mode separately. Provided colors should have traits assigned to them.
- SDK default theme now supports light and dark mode along with the high contrast accessibility.
- `PayPalDataCollectorUtil` calling function from `collectDeviceData()` to `collectDeviceId()`

### Fixed

- Various accessibility fixes and improvements.

## [2.0.0] - 2025-03-12

### Added

- New `CardDetailsWidgetConfig` to manage card details
- Voiceover support for widgets.
- Card validation is now based on the supported BIN list.
- `PayPalSavePaymentSourceWidget` added to the SDK
- `PayPalDataCollectorUtil` added to the SDK
- Added `AccountProfileView` as an example for collection of PayPal Vault token and creating of Customer
- New `loadingDelegate` field added to `CardDetailsWidget`, `PayPalWidget` and `PayPalSavePaymentSourceWidget` for taking control of showing loaders
- New `viewState` field added to `CardDetailsWidget`, `PayPalWidget` and `PayPalSavePaymentSourceWidget` for externally controlling widget state
- Added option to `PayPalPaymentSourceWidget` to use custom icon in the button or no icon at all.

### Changed

- `CardDetailsWidget` now stores security code by default.
- Card scheme list matching supported schemes.
- Card security code validation is now based on card scheme.
- Icon to `PayPalVaultConfig` to apply custom icon or none
- Separated `cornerRadius` into 2 parts (`textFieldCornerRadius` & `buttonCornerRadius`)
- Refactored `ThreeDSWidget` to `Integrated3DSWidget`
- Updated Client-SDK version for web specific widgets to `v1.116.4`
- Updated NetworkingLib to `1.2.0`
- Changed default SDK color theme

### Fixed

- TextField validations not triggering on iOS 18
- Various fixes for `CardDetailsWidget` validations and focus states.

### Removed

- Settings screen from sample app
- `secretKey` functionality in place of `apiAccessToken`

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
