# StudyPulse (Flutter)

A native cross-platform academic revision app built with Flutter (Material 3) for **Android** and **iOS**.

## Features Included
- **Dashboard**: Due cards, daily review goal bar, mastered count, quiz accuracy, and deck progress cards.
- **Notes Studio**: Upload `.txt`, `.md`, or `.csv` files (or paste lecture notes / load sample notes) to generate **Brief / Standard / Detailed summaries**, extract **key terms & definitions**, generate **practice questions**, run **Ask Your Notes** Q&A, and convert notes straight into flashcards.
- **Flashcards**: Tap-to-flip cards with spaced-repetition scheduling (**Again / Hard / Good / Easy**), hints, and shuffle.
- **Quiz**: Auto-generated multiple-choice quizzes with instant feedback and missed-card review.
- **Library**: Create/delete decks, add/edit/delete flashcards, and search/filter cards.
- **Focus Timer**: Built-in Pomodoro timer (25m / 5m / 15m).
- **Offline Storage**: All decks, notes, progress, and theme preference persist locally on the device via `shared_preferences`.

## How to Build an Installable Android APK

### Option A: Using Your Computer (Flutter SDK)
1. Install [Flutter](https://docs.flutter.dev/get-started/install) and Android Studio (with Android SDK).
2. Unzip this folder and open a terminal inside it.
3. Generate platform folders (`android/` and `ios/`):
   ```bash
   flutter create . --project-name studypulse
   ```
4. Install packages and build the APK:
   ```bash
   flutter pub get
   flutter build apk --release
   ```
5. Copy `build/app/outputs/flutter-apk/app-release.apk` to your Android phone and tap it to install (allow "Install unknown apps" if prompted).

### Option B: Cloud Build (No Android Studio Needed)
1. Push this unzipped folder to a new GitHub repository.
2. Go to the **Actions** tab → **Build Android APK** (included in `.github/workflows/build_apk.yml`).
3. Once finished, download the `studypulse-apk` artifact zip, extract `app-release.apk`, and install it on your phone.

## Note on PDF / Word Files
Out of the box, the app parses `.txt`, `.md`, and `.csv` files completely offline without heavy native dependencies. To also parse `.pdf` files directly on-device, add `syncfusion_flutter_pdf` to `pubspec.yaml` and call `PdfTextExtractor(PdfDocument(inputBytes: bytes)).extractText()` inside `lib/services/notes_analyzer.dart`.
