# Maktabty · مكتبتي

A library app for readers and librarians, built with Flutter and GetX.

Readers browse the libraries of their city, find a book on the map (and the
cheapest library that has it), buy or borrow it, write reviews and read
e-books in the app. Librarians follow their sales and borrowings, answer
requests and add new books.

## Run

```bash
flutter pub get
flutter run
```

Requires Flutter 3.50 or newer (Dart 3.10+).

The original server (`librarymq.herokuapp.com`) is offline, so the app ships
with a demo backend that answers every request with the same routes and JSON
the original server used. It is on by default and needs no network.

| Role | Email | Password |
| --- | --- | --- |
| Reader | demo@maktabty.app | 12345678 |
| Librarian | librarian@maktabty.app | 12345678 |

The sign-in screen has buttons that fill these in.

### Using a real server

`backend/` contains a standalone Dart server with the same API and data
(see `backend/README.md`). To point the app at it, or at any server with the
original API:

```bash
flutter run --dart-define=USE_MOCK_API=false \
  --dart-define=API_BASE_URL=http://<server-ip>:8080/api
```

With a real server, covers and PDFs added by librarians are uploaded to
Firebase Storage, as before.

## Design

- **Identity**: "reading room". Warm paper and ink in the day, a lamp-lit
  room at night; a deep library green with a brass accent; the Amiri book
  serif for titles and Almarai for text.
- **Motion** (`lib/util/motion/`): calm and unhurried. iOS-style page
  pushes with the edge swipe back, shared cover flights between screens,
  staggered soft entrances, springs for selections, skeletons instead of
  spinners.
- **Covers**: the demo books use `cover://palette-motif` addresses that the
  app paints as illustrated covers, so everything works offline. Normal
  image URLs still work.

## Project layout

```
lib/
  control/   GetX controllers
  model/     data models (same JSON as the original server)
  util/      api (Dio client + demo backend), theme, motion, helpers
  view/      screens and widgets
backend/     standalone server
assets/      fonts, translations (ar, en, de), icons, sample e-books
```

## Tests

```bash
flutter test
```
