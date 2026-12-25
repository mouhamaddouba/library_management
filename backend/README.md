# Library server

The original API (`librarymq.herokuapp.com`) is offline, so this is a
replacement that serves the same routes with the same JSON shapes:

| Method | Path | Notes |
| --- | --- | --- |
| POST | `/api/auth/login` | `{email, password}` → `{data: {accessToken, user}}` |
| POST | `/api/auth/register` | `{firstName, lastName, age, email, password, passwordConfirm}` |
| GET | `/api/authors`, `/api/authors/:id`, `/api/authors/:id/books` | |
| GET / POST | `/api/books` | POST is for librarians |
| GET | `/api/books/:id`, `/api/books/:id/reviews` | |
| POST | `/api/reviews` | `{book, comment, rating}` |
| GET | `/api/libraries`, `/api/libraries/:id` | each library lists its books and prices |
| GET / POST | `/api/bookings` | reader: own books; librarian: the library's sales |

All routes except `/auth` need `Authorization: Bearer <accessToken>`.

The data lives in `lib/util/api/mock/` and is shared with the app, which
uses the same database in demo mode (`USE_MOCK_API`, on by default).
Changes are saved to `server_state.json`.

## Run

```bash
cd backend
dart run bin/server.dart          # http://0.0.0.0:8080/api
```

Point the app at it:

```bash
flutter run --dart-define=USE_MOCK_API=false \
  --dart-define=API_BASE_URL=http://<your-computer-ip>:8080/api
```

## Demo accounts

| Role | Email | Password |
| --- | --- | --- |
| Reader | demo@maktabty.app | 12345678 |
| Librarian | librarian@maktabty.app | 12345678 |
