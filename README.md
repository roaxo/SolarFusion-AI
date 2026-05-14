<h1 align="center">SolarFusion ☀️</h1>
<p align="center">Connect homeowners and engineers in a seamless solar installation workflow — from request submission to on-site completion.</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter" />
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey" />
  <img src="https://img.shields.io/badge/Backend-.NET%20REST%20API-purple?logo=dotnet" />
  <img src="https://img.shields.io/badge/State-GetX-brightgreen" />
</p>

---

## ✨ Highlights

- **Full auth suite** — sign up, sign in, OTP verification, password reset, Google/LinkedIn social login, and JWT-persisted sessions
- **Map-based installation requests** — homeowners pick their property location via an interactive OpenStreetMap picker with Nominatim reverse geocoding
- **Role-aware UI** — distinct card layouts, actions, and screens based on whether you're a homeowner or engineer
- **Request lifecycle management** — paginated pending/history tabs with infinite scroll, approve/reject flows with reason input
- **Custom typography** — Metropolis font family across 4 weights for a polished, branded look

## 🧠 State Management

Built on **GetX** — services own API calls and auth state, controllers manage per-screen logic, and JWT tokens are intercepted automatically via a Dio interceptor. Lazy-registered controllers prevent race conditions on cold start.

## 🗺️ Map Integration

Uses **flutter_map** with OpenStreetMap tiles and **latlong2** for coordinate math. The location picker screen lets users drop a marker on their property, with Nominatim resolving the pin to a human-readable address in real time.

## 📸 Screenshots

> Screenshots are in the `shots/` folder — drag them into the table below on GitHub.

| Screen | Preview |
|---|---|
| Home / Dashboard | ![Home](shots/home.png) |
| Installation Request | ![Request](shots/request.png) |
| Map Picker | ![Map](shots/map.png) |
| OTP Verification | ![OTP](shots/otp.png) |

## 📦 Key Packages

| Package | Purpose |
|---|---|
| `get` | State management, routing & DI |
| `dio` | HTTP client with JWT auth interceptor |
| `flutter_map` | Interactive map rendering |
| `latlong2` | Coordinate math for map integration |
| `shared_preferences` | Persistent JWT session storage |
| `otp_pin_field` | OTP verification input UI |
| `image_picker` | Profile photo selection |
| `video_player` | Onboarding / background video |
| `icons_plus` | Extended icon set |

## 🚀 Getting Started

```bash
git clone https://github.com/roaxo/SolarFusion-AI.git
cd SolarFusion-AI
flutter pub get
flutter run
```

> Requires Flutter 3.x+ (Dart SDK ^3.11.0). Set your `.NET` API base URL in `lib/core/constants/`.

---

<p align="center">Built with Flutter 💙 by <a href="https://github.com/roaxo">roaxo</a></p>
