# Parcel

A modern parcel delivery & wallet app UI built with Flutter, inspired by a "DailyFlutterUI" demo clip. This is a standalone Flutter project (separate from the Node/Express app in the repo root).

## Screens

- **Splash** — animated logo intro, auto-navigates to Login.
- **Login / Sign up** — form validation, show/hide password, "keep me signed in", social login buttons (demo), guest mode.
- **Home** — greeting header, notifications sheet, search bar, auto-scrolling promo carousel, wallet balance card (Pay / Top Up / More), income vs. spending, services grid (Ride, Transit, Car, Truck, Send, More), recent activity feed.
- **Send a Parcel** — pickup/drop-off addresses, package size selector, live price estimate, confirms into order tracking.
- **Orders** — Active / History tabs, tap through to a live tracking timeline with courier contact card.
- **Wallet** — balance card, filterable transaction history (All / Income / Spending).
- **Account** — profile, settings sections, log out.

## Getting started

```bash
cd parcel_app
flutter pub get
flutter run
```

Requires the Flutter SDK (3.19+) with a configured iOS/Android/desktop target.
