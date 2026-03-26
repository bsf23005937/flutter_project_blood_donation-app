<<<<<<< HEAD
# 🩸 BloodConnect — Flutter App

A beautiful blood donation community app built in Flutter, matching the provided UI design.

## 📁 Project Structure

```
lib/
├── main.dart                  ← App entry, theme, bottom nav shell
└── pages/
    ├── onboarding_page.dart   ← Landing / splash screen
    ├── register_page.dart     ← Sign up form
    ├── home_page.dart         ← Dashboard (donations, urgent requests, map)
    ├── find_donors_page.dart  ← Donor search with filters & map view
    ├── history_page.dart      ← Donation history & badges
    └── profile_page.dart      ← User profile, health info & settings
```

## 🚀 Getting Started

### 1. Create a new Flutter project
```bash
flutter create blood_donor_app
cd blood_donor_app
```

### 2. Replace the files
Copy all the provided `.dart` files into `lib/` and its `pages/` subdirectory.
Replace `pubspec.yaml` with the provided one.

### 3. (Optional) Add Poppins font
Download Poppins from [Google Fonts](https://fonts.google.com/specimen/Poppins),
place the `.ttf` files in `fonts/`, then uncomment the font section in `pubspec.yaml`.

### 4. Run
```bash
flutter pub get
flutter run
```

## 🎨 Pages & Features

| Page | Route | Description |
|------|-------|-------------|
| Onboarding | `/onboarding` | Landing with features, Google sign-in |
| Register | `/register` | Name, blood group, city, DOB form |
| Home | `/home` | Countdown timer, urgent requests, blood bank map |
| Find Donors | Bottom nav #2 | Filter chips, list/map toggle, donor cards with request sheet |
| History | Bottom nav #3 | Summary stats, badges, donation timeline |
| Profile | Bottom nav #4 | Personal info, health data, settings toggles |

## 🎨 Theme Colors

| Token | Hex | Use |
|-------|-----|-----|
| Primary | `#D62839` | Buttons, accents, blood type |
| Primary Light | `#FFE4E8` | Chip backgrounds, highlights |
| Background | `#F5F0EB` | App scaffold |
| Text Dark | `#1A1A2E` | Headings |
| Green | `#27AE60` | Available status, lives saved |
| Amber | `#F39C12` | Health checkup, badges |
=======
# flutter_project_blood_donation-app
>>>>>>> ad0c2eec66e5977c82f631103d5401da7c3827a1
