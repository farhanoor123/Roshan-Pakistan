<p align="center">
  <img src="docs/logo.png" alt="Roshan Pakistan logo" width="150">
</p>

<h1 align="center">Roshan Pakistan</h1>

<p align="center">
  <b>Aapke mohalle ki light, aapke haath mein</b><br>
  Community-powered load-shedding tracker for Pakistan
</p>

<p align="center">
  Report your area's power status in one tap and see what your neighbours report, live. Built with Flutter. Free and open source.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Status-Early%20Version-3DDC97?style=flat-square" alt="Status">
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20Web-0B2A2E?style=flat-square" alt="Platform">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/State-GetX-3DDC97?style=flat-square" alt="GetX">
  <img src="https://img.shields.io/badge/Made%20in-Pakistan-01411C?style=flat-square" alt="Made in Pakistan">
</p>

<p align="center">
  <a href="#-screenshots">Screenshots</a> ·
  <a href="#-features">Features</a> ·
  <a href="#-getting-started">Get Started</a> ·
  <a href="https://github.com/farhanoor123/Roshan-Pakistan/issues">Report a Bug</a> ·
  <a href="https://github.com/farhanoor123">Author</a>
</p>

<p align="center">
  <img src="docs/banner.png" alt="Roshan Pakistan app screens" width="100%">
</p>

---

## 💡 About

Power cuts are a daily reality in Pakistan, and most of us still ask neighbours or WhatsApp groups, "light gayi?"

**Roshan Pakistan** turns that habit into an app. People report their area's power status in one tap, and everyone nearby sees it live. Families, students, freelancers and small shops can plan their day around real reports from their own mohalla.

## 📱 Screenshots

<table align="center">
  <tr>
    <td align="center"><img src="docs/screen-1-splash.png" width="250" alt="Splash"><br><b>Splash</b></td>
    <td align="center"><img src="docs/screen-2-area.png" width="250" alt="Area chunein"><br><b>Area chunein</b></td>
    <td align="center"><img src="docs/screen-3-home.png" width="250" alt="Home"><br><b>Home</b></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screen-4-report.png" width="250" alt="Report karein"><br><b>Report karein</b></td>
    <td align="center"><img src="docs/screen-5-alerts.png" width="250" alt="Foran alerts"><br><b>Foran alerts</b></td>
    <td align="center"><img src="docs/screen-6-outages.png" width="250" alt="Hafte ka haal"><br><b>Hafte ka haal</b></td>
  </tr>
</table>

## ✨ Features

- 📍 **Area selection:** choose your province, city and area (Karachi, Hyderabad, Lahore, Faisalabad, Peshawar, Quetta and more).
- ⚡ **Live status:** see at a glance whether your area has power, plus an estimate of how long it may stay off.
- 👆 **One-tap reports:** report "Light chali gayi" or "Light aa gayi", choose when it happened, and add an optional note.
- 🏘️ **Mohalle ki reports:** browse the latest reports from neighbours in one place.
- 🔔 **Foran alerts:** notifications when power goes or returns in your area.
- 📊 **Weekly outages:** a day-by-day chart of how often the light went in the last 7 days.
- ⏱️ **Average outage time:** how long your light usually stays off in a single outage.
- 👥 **Reporters:** see who is reporting in your area.

## 🛠️ Tech Stack

| | |
| --- | --- |
| **Framework** | Flutter and Dart |
| **State management and routing** | GetX |
| **Assets** | flutter_svg |
| **Architecture** | MVVM-style structure with a custom dark theme |

## 📂 Project Structure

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

## 🚀 Getting Started

**Prerequisite:** [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.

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

## 📌 Current Status

This is an early version. Reports and locations currently use local sample data in `lib/data`.

## 🗺️ Roadmap

- [ ] Real-time backend for live community reports
- [ ] Push notifications
- [ ] Urdu language support
- [ ] More cities and areas

## 👩‍💻 Author

**Farha Noor**, Flutter developer from Karachi, Pakistan.

GitHub: [@farhanoor123](https://github.com/farhanoor123)

If you like this project, please give it a ⭐ on GitHub!

---

<p align="center">Made with Flutter, for Pakistan 🇵🇰</p>
