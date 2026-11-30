<p align="center">
  <img src="docs/logo.png" alt="Roshan Pakistan logo" width="140">
</p>

<h1 align="center">Roshan Pakistan</h1>

<p align="center">
  <b>Aapke mohalle ki light, aapke haath mein.</b><br>
  A community-powered load-shedding tracker for Pakistan, built with Flutter.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/State%20Management-GetX-3DDC97" alt="GetX">
  <img src="https://img.shields.io/badge/Platforms-Android%20%7C%20Web-0B2A2E" alt="Platforms">
</p>

<p align="center">
  <img src="docs/banner.png" alt="Roshan Pakistan app screens" width="100%">
</p>

---

## About

Power cuts are a daily reality in Pakistan, and most of us still ask neighbours or WhatsApp groups, "light gayi?"

**Roshan Pakistan** turns that habit into an app. People report their area's power status in one tap, and everyone nearby sees it live. Families, students, freelancers and small shops can plan their day around real reports from their own mohalla.

## Features

- **Area selection:** choose your province, city and area (Karachi, Hyderabad, Lahore, Faisalabad, Peshawar, Quetta and more).
- **Live status:** see at a glance whether your area has power, plus an estimate of how long it may stay off.
- **One-tap reports:** report "Light chali gayi" or "Light aa gayi", choose when it happened, and add an optional note.
- **Mohalle ki reports:** browse the latest reports from neighbours in one place.
- **Foran alerts:** notifications when power goes or returns in your area.
- **Weekly outages:** a day-by-day chart showing how often the light went in the last 7 days.
- **Average outage time:** how long your light usually stays off in a single outage.
- **Reporters:** see who is reporting in your area.

## Screens

| Screen | What it does |
| --- | --- |
| Splash | App intro with the three main features |
| Area chunein | Pick your city and area |
| Home | Live status, average outage, latest reports |
| Report karein | Report power on or off with time and note |
| Foran alerts | Notifications for your area |
| Hafte ka haal | Weekly outages chart and average outage time |

## Tech Stack

- **Flutter** and **Dart**
- **GetX** for state management and routing
- **flutter_svg** for vector assets
- MVVM-style structure with a custom dark theme

## Project Structure

```text
lib/
├── data/         # Locations and sample report data
├── routes/       # GetX named routes
├── theme/        # Colors and dark theme
├── utils/        # Shared helpers
├── viewmodels/   # App controller (GetX)
├── views/        # All screens
├── widgets/      # Reusable UI components
└── main.dart
```

## Getting Started

**Prerequisites:** [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.

```bash
# 1. Clone the repository
git clone https://github.com/farhanoor123/Roshan-Pakistan.git

# 2. Go to the project folder
cd Roshan-Pakistan

# 3. Install dependencies
flutter pub get

# 4. Run the app
flutter run
```

To run in the browser: `flutter run -d chrome`

## Current Status

This is an early version. Reports and locations currently use local sample data in `lib/data`.

## Roadmap

- [ ] Real-time backend for live community reports
- [ ] Push notifications
- [ ] Urdu language support
- [ ] More cities and areas

## Author

**Farha Noor**, Flutter developer from Karachi, Pakistan.

GitHub: [@farhanoor123](https://github.com/farhanoor123)

---

<p align="center">Made with Flutter, for Pakistan.</p>
