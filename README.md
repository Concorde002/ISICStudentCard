# ISIC Student Card — iOS App (SwiftUI mockup)

A working iOS mockup of the ISIC Student Card app, built with Swift/SwiftUI and Xcode.
No external dependencies. Requires iOS 16.0+ and Xcode 27 (JSON `project.xcproj` format).

## Screens

- **Home** — welcome header, featured discounts, category tiles
- **Discounts** — search ("All discounts • Warsaw"), filter button, offer cards with
  discount-count pills, category pills, favorites, floating map button
- **Map** — MapKit (Warsaw) with colored SF-symbol pins and a bottom sheet
  (Empik / Empik Złote Tarasy / Wiślana 8, Warsaw, Poland / Navigate)
- **Show Card** — dark VALID bar with live timestamp, teal card with ISIC logo,
  card number `S 123 456 789 012 X`, circular photo, Stanisław Tomaszewski /
  Warsaw School of Economics, Validity 12/2027 + Born 01. 1. 2008, QR code,
  swipeable front/back, and scattered ISIC watermarks whose colours shift as the
  phone is tilted (CoreMotion, see Notes)
- **Vouchers** — voucher cards with redemption status
- **More / Profile** — ISIC logo header, user card (Stanisław Tomaszewski,
  stanislaw.tomaszewski@gmail.com, Edit), Country / Language / Dark Mode / Push / more rows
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
- The card's watermark medallions are tilt-reactive: a CoreMotion reader
  (`TiltModel`) reports smoothed device roll/pitch (±60° mapped to ±1.0) at 60 Hz,
  and each medallion shifts its hue accordingly for a holographic effect.
  The effect only shows on a real device — the simulator has no motion data,
  where the medallions simply hold their base colours.
