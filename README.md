# LIVWEL — Premium Fitness Arena (Flutter App)

A full starter Flutter app for **LIVWEL Premium Fitness Arena**, themed entirely
from your logo: black canvas, hot-crimson red, and bone-white text.

## What's included

- **Splash → Login → Sign up → Main app** flow
- **Bottom-nav shell** with 5 tabs: Home, Offers, Supplements, Plans, Profile
- **Home dashboard**: greeting header, gym hours/location/contact strip, featured offers carousel, supplement highlights
- **Offers**: featured + full list of gym promotions (discounts, referral deals, seasonal offers)
- **Supplements**: in-store product showcase, filterable by category (Protein, Pre-Workout, Mass Gainer, Vitamins, Accessories), with stock status and an "Enquire" action pointing members to the front counter — no online checkout, since this is a physical retail counter inside the gym
- **Membership / Plans**: 3 pricing tiers (Basic / Premium / Elite) with a
  "Most Popular" highlight, matching your brand red
- **Profile**: account menu (membership, offers, supplement enquiries, etc.) + logout
- Centralized **design tokens** in `lib/theme/app_theme.dart` (colors, type, button/input themes)
- Demo/sample data in `lib/models/` so the app runs immediately with no backend

This app is intentionally scoped to **promoting the physical gym** — showcasing
offers/promotions and in-store supplements — and does **not** include online
class booking or virtual/online coaching features.

All data right now is **static demo data** (`lib/models/*.dart`) so you can see
the full UI without hooking up a server. Swap it for real API/Firebase calls
when you're ready — the screens already consume simple Dart lists/objects, so
wiring real data in is mostly just replacing the `demoX` lists with data from
your backend.

## Color tokens (from the logo)

| Token | Hex | Use |
|---|---|---|
| `background` | `#0A0A0A` | App background |
| `surface` | `#151515` | Cards |
| `surfaceRaised` | `#1F1F1F` | Inputs, highlighted cards |
| `primary` | `#D2122E` | Buttons, CTAs, active states |
| `primaryBright` | `#FF3B52` | Accents, icons, links |
| `primaryDeep` | `#8C0A1F` | Gradient shadows |
| `textPrimary` | `#F7F5F3` | Main text (off-white) |
| `textSecondary` | `#A8A6A4` | Secondary/muted text |

Change any of these in one place — `lib/theme/app_theme.dart` — and the whole
app updates.

## Project structure

```
lib/
  main.dart                  # App entry point
  theme/
    app_theme.dart           # Colors, typography, ThemeData
  models/
    offer.dart
    supplement.dart
    membership_plan.dart
  screens/
    splash_screen.dart
    login_screen.dart
    signup_screen.dart
    main_nav_screen.dart      # Bottom-nav shell
    home_screen.dart
    offers_screen.dart
    supplements_screen.dart
    membership_screen.dart
    profile_screen.dart
  widgets/
    primary_button.dart
    section_header.dart
    offer_card.dart
    offer_banner.dart
    supplement_card.dart
    membership_card.dart
assets/
  images/
    logo.jpg                 # Your LIVWEL logo
```

## How to run

1. Install [Flutter](https://docs.flutter.dev/get-started/install) (3.x or later).
2. Unzip this project, then from the project root:
   ```bash
   flutter pub get
   flutter run
   ```
3. To build a release APK:
   ```bash
   flutter build apk --release
   ```

## Logo / branding notes

- `assets/images/logo.jpg` is your uploaded logo — already registered in `pubspec.yaml` under `assets:`.
- For best results, replace it with a **transparent-background PNG** version of
  the logo (export at e.g. 512×512) and update the path/extension in:
  - `pubspec.yaml`
  - every `Image.asset('assets/images/logo.jpg')` call (splash, login, header, profile)
- The app icon is **not** auto-generated from the logo yet. To do that, add the
  [`flutter_launcher_icons`](https://pub.dev/packages/flutter_launcher_icons) package,
  point it at your logo PNG, and run `flutter pub run flutter_launcher_icons`.

## Suggested next steps

- Connect a backend (Firebase, Supabase, or your own REST API) for auth,
  live offers, and membership/payments.
- Add real product photos for supplements instead of icon placeholders in `supplement.dart`.
- Wire up push notifications for new offers and stock arrivals.
- Add a payment gateway (Razorpay/Stripe) on the membership "Choose plan" buttons.
- If you ever want online class booking or virtual coaching back, the original
  Classes/Trainers screens followed the same card + grid pattern as Offers/Supplements,
  so they're straightforward to re-add later.
