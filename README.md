# ISIC Student Card — iOS App (SwiftUI mockup)

A working iOS mockup of the ISIC Student Card app, built with Swift/SwiftUI and Xcode.
No external dependencies. Requires iOS 16.0+ and Xcode 27 (JSON `project.xcproj` format).

## Screens

- **Home** — welcome header, featured discounts, category tiles
- **Discounts** — search ("All discounts • Prague"), filter button, offer cards with
  discount-count pills, category pills, favorites, floating map button
- **Map** — MapKit (Prague) with colored SF-symbol pins and a bottom sheet
  (Dobrovsky Books / OC Billa labut' / Na Poříčí 1068/23, Prague, Czechia / Navigate)
- **Show Card** — dark VALID bar with live timestamp, teal card with ISIC logo,
  card number `S 123 456 789 012 X`, circular photo, John Smith / International
  University, Validity 12/2027 + Born 01. 1. 2008, QR code, swipeable front/back
- **Vouchers** — voucher cards with redemption status
- **More / Profile** — ISIC logo header, user card (John Smith,
  john.smith@gmail.com, Edit), Country / Language / Dark Mode / Push / more rows
  (Dark Mode toggle is functional, persisted via `@AppStorage`)

## Build & run

1. Open `ISICStudentCard.xcodeproj` in Xcode 27.
2. Select your team under Signing & Capabilities (Automatic signing) to install on a device.
3. Build & run (scheme `ISICStudentCard`, deployment target iOS 16.0).

Command line:

```sh
xcodebuild -project ISICStudentCard.xcodeproj -scheme ISICStudentCard \
  -destination 'generic/platform=iOS' build
```

## Notes

- Bundle ID: `com.sttom.isic`, portrait orientation, iPhone (device family 1).
- Offer thumbnails and category art are generated programmatically
  (gradients + SF Symbols) — no bundled image assets except the student photo.
- QR code is generated at runtime with Core Image (`CIFilter.qrCodeGenerator`).
