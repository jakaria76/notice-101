# Notice 101

A small, calm notice board on a single screen. Students see notices, unread
ones stand out, and tapping a notice opens it **in place** and marks it read
straight away. A failed save rolls back kindly with a Retry snackbar.

Flutter 3.47 · Dart 3.13 · Riverpod 3 (codegen) · go_router · Dio · freezed ·
easy_localization (English + বাংলা) · light & dark theme.

---

## How to run

```bash
flutter pub get
dart run build_runner build      # only needed after editing annotated files;
                                 # generated *.g.dart / *.freezed.dart are committed
flutter run                      # Android or iOS
```

Checks:

```bash
flutter analyze                  # → No issues found
dart format .
flutter test                     # 25 tests: mock API, repository, controller,
                                 # and the 3 screens + 3 states end to end
```

### The three screens

| Notices | Notice opened (in place) | Save failed (rollback) |
|---|---|---|
| ![Notices](docs/screenshots/screen_1_notices.png) | ![Notice opened](docs/screenshots/screen_2_notice_opened.png) | ![Save failed](docs/screenshots/screen_3_save_failed.png) |

1. **Notices.** The wireframe's chips (All, Unread with a live count, Exams,
   Classes) and *Mark all read*. Unread cards: white, bold title, coloured
   icon, the word **New**. Read cards fade back. Colour is never the only cue.
2. **Notice opened.** Tap a card: it grows **in place** to show the full text
   (and an attachment chip if it has a link). There's no detail screen. It's
   marked read **in the same frame**: "New" goes and the Unread badge drops
   6 → 5 before the save even reaches the server. Tap again to close.
3. **Save failed.** If the save fails, everything goes back to how it was
   before the tap: the card closes, "New" returns, the badge goes back to 6,
   and a snackbar says **"Couldn't mark as read · RETRY"**, never a raw error.
   RETRY simply repeats the tap. To try it: tune icon → *Fail next save* (or
   turn off the internet), then open an unread notice.

Tests:
[`notices_screen_test.dart`](test/features/notices/presentation/screens/notices_screen_test.dart),
[`notice_opened_test.dart`](test/features/notices/presentation/screens/notice_opened_test.dart)
(open in place, instant read, badge count-down, close again),
[`save_failed_test.dart`](test/features/notices/presentation/screens/save_failed_test.dart)
(rollback, double tap during the save, no raw error text, RETRY succeeds).

### The three required states

| Loading | Empty | Error |
|---|---|---|
| ![Loading](docs/screenshots/state_1_loading.png) | ![Empty](docs/screenshots/state_2_empty.png) | ![Error](docs/screenshots/state_3_error.png) |

How each one is done the way the brief asks:

1. **Loading.** Skeleton placeholders shaped like the cards, gently pulsing.
   The mock API waits **5 s** on `GET /notices`, so the skeleton stays the
   whole time (Mark all read and the chips are hidden, like the wireframe).
2. **Empty.** Comment out the line marked `To see the EMPTY state` in
   [`mock_notice_adapter.dart`](lib/features/notices/data/remote/mock_notice_adapter.dart)
   and restart: "No notices yet". (Shortcut without editing code: *Empty next
   load* switch.)
3. **Error.** **Turn off Wi-Fi / mobile data** (or airplane mode) and open the
   app or pull to refresh: "Couldn't load notices" with **Retry**. Turn the
   internet back on, tap Retry: skeleton, then the notices. This is real: the
   mock API does a DNS lookup before answering
   ([`connectivity.dart`](lib/features/notices/data/remote/connectivity.dart))
   and fails exactly like a real Dio call with no network. Going offline also
   makes saves fail, so the rollback shows too.

**Verified by tests.** Each state has a widget test that runs the real screen
against the real mock API and checks it. The tests also produce the
screenshots above:
[`loading_state_test.dart`](test/features/notices/presentation/states/loading_state_test.dart)
(skeleton still there at 4.8 s, list after 5 s),
[`empty_state_test.dart`](test/features/notices/presentation/states/empty_state_test.dart),
[`error_state_test.dart`](test/features/notices/presentation/states/error_state_test.dart)
(offline → error; Retry while offline → error again; reconnect → Retry → list).
Regenerate the images with
`flutter test test/features/notices/presentation --update-goldens`, then copy them from the `goldens/` folders to `docs/screenshots/`.

### Demoing every state

Open the **tune icon** (top right) → *Debug switches*. Each switch fires **once**
and then turns itself off. Nothing fails randomly. **Reload from scratch**
drops the list and loads again with the skeleton.

| State | How to see it |
|---|---|
| **Loading** (skeleton) | Launch the app, or tap *Reload from scratch*. The mock API answers after **5 s**, so the skeleton stays visible. |
| **Empty** | Turn on *Empty next load*, then *Reload from scratch* (or pull to refresh). Or, as the brief says, comment out the line marked `To see the EMPTY state` in [`mock_notice_adapter.dart`](lib/features/notices/data/remote/mock_notice_adapter.dart) and restart. |
| **Error** | Turn on *Fail next load*, then *Reload from scratch*. You get the skeleton, then the full-screen error. **Retry** loads normally. If you arm it and pull to refresh while the list is showing, you get a soft snackbar instead and the list stays. |
| **Rollback** | Turn on *Fail next save*, then open an unread notice (or tap *Mark all read*, or swipe). The notice turns unread again and the snackbar "Couldn't mark as read · RETRY" appears. |
| **All caught up** | Select the *Unread* chip and read everything (or *Mark all read*). |
| **Restart survives** | Read a notice, kill the app, start it again. It is still read. |

The debug switches are a shortcut for demoing on a desk. Turning off the
internet works too and goes through the same path
(`DioException` → `NoticeException` → error UI or rollback).

---

## Structure

```
lib/
  main.dart                    composition root: wires data → domain, ProviderScope
  app.dart                     MaterialApp.router, theme, locale
  core/
    debug/debug_switches.dart  one-shot "fail next load / save / empty" switches
    l10n/                      supported locales, Bangla digits, relative time
    router/app_router.dart     go_router (single route, by design)
    theme/                     palette, light/dark ThemeData, spacing + colour tokens
  features/notices/
    domain/                    Notice entity, NoticeRepository contract + provider
    data/
      dto/                     freezed + json_serializable wire models
      remote/                  NoticeApi (Dio) + MockNoticeAdapter (the fake server)
      local/                   ReadStateStore (shared_preferences)
      notice_repository_impl.dart
      notice_data_providers.dart
    presentation/
      controllers/             NoticesController (optimistic saves), filters, derived state
      notice_actions.dart      user intents + snackbars (Retry / Undo)
      screens/notices_screen.dart
      widgets/                 card, filter chips, skeleton, status view, settings sheet
assets/
  mock/notices.json            12 fictional notices, EN + BN
  translations/{en,bn}.json
test/                          mock API + repository tests, controller tests
```

**Screens never import the data layer.** `noticeRepositoryProvider` is declared
in `domain/` and throws until `main.dart` overrides it with the Dio-backed
implementation from `data/`. Presentation only knows the interface.

---

## Key decisions

**Mock API as a Dio `HttpClientAdapter`.** The repository and `NoticeApi` are
the same code they would be against a real server: real `Dio`, real JSON, real
status codes. Only the transport is fake. Swapping to a real backend means
deleting one line (`httpClientAdapter = ...`). The adapter implements the brief's
table (`GET /notices`, `?filter=unread`, `POST /notices/{id}/read`,
`POST /notices/read-all`) and keeps read flags in memory, so a successful save
shows up on the next GET.

**Delays.** The brief says 5 s in one place and "about half a second" in
another. Loads use **5 s** (the brief repeats this, and it's what makes the
skeleton visible). Saves use **0.7 s**. They are optimistic, so the delay only
decides how long before a rollback lands.

**Timestamps.** The brief's sample data has only a time of day. I used full ISO
timestamps plus a `generated_at` anchor. The mock shifts every date by
`now − generated_at`, so the demo always shows "2 h ago", "Yesterday", "Mon"
like the wireframe, whatever day it runs.

**Optimistic read, kind rollback.** `NoticesController` flips the flag first,
saves second, and on failure flips back **only the notices that action
touched**. *Mark all read* restores only the ones that were unread before. It
never turns an already-read notice unread. The UI shows a snackbar with Retry
and never the raw error. `NoticeException.debugMessage` exists for logs only.
When opening a notice fails, the card also closes again (as in the wireframe),
so the screen looks exactly as it did before the tap, and RETRY repeats the
tap (open + mark read) rather than only re-sending the save.

**Double taps.** An in-flight map (`id → value being saved`) makes repeat taps
or swipes on the same notice no-ops, and blocks *Mark all read* while saves are
in flight. A pull-to-refresh that lands mid-save re-applies the in-flight value,
so the refresh can't flicker the optimistic state away.

**Read state survives restart.** Local storage keeps *overrides* (`id → isRead`)
for notices the user changed, written only after the server confirms. On fetch
the repository merges them over the server's answer. It stores overrides, not
"read ids", because swipe-to-unread also needs to survive a restart. A failed
local write doesn't undo a successful server save, because the server is the
source of truth.

**Unread filter is a client-side view.** The list is fetched once and every
chip filters it locally, so chips switch instantly and optimistic changes show
up everywhere at once. `?filter=unread` is still implemented and tested in the
mock API. One UX detail: opening a notice under *Unread* marks it read, but it
**stays on screen** until you change the filter or refresh. Otherwise the text
you are reading would vanish under your finger.

**Unread is obvious without colour.** Unread cards have the word "New", a bold
title and full opacity, and screen readers hear "Unread". Read cards fade to
~55 % and use regular weight. An open card always looks fully "on" (white, bold,
coloured icon) because you are reading it, but it has no "New".

**Matching the wireframe.** Chips are drawn compact like the wireframe, but
keep a 48 dp touch area. The RETRY action is amber, as in the wireframe; it's
the one warm colour in a calm cyan UI, so the only action you can take stands
out. The snackbar and cards are flat (no shadows).

**Theme tokens.** Palette from the brief (`#0891B2`, `#E6F6FA`, `#0F2530`,
`#E5484D`) lives only in `app_palette.dart`. Widgets read `ColorScheme` plus two
`ThemeExtension`s (`AppSpacing`, `NoticeColors`), so spacing and colours are
never hard-coded and dark mode is a second token set.

**Localization.** All UI text comes from `assets/translations`. Notice content
has `title_en/title_bn/body_en/body_bn` and follows the app language.
easy_localization translates words, not numerals, so counts and times go through
`localizeDigits` (২ ঘণ্টা আগে). Weekday and month names come from the
translation files instead of `intl`, which keeps the formatting in one place.

**Riverpod 3 auto-retry is turned off** (`ProviderScope(retry: ...)`).
Otherwise a failed load silently retries and the error state could never be
shown or tested.

**Single route.** go_router is set up as the brief asks, but there is only `/`.
Notices open in place, so a detail route would contradict the design.

## Bonus features done

- Category filter chips (Exams, Classes), as in the wireframe. General
  notices appear under All. A General chip is one enum value away.
- Swipe a card either way to mark read/unread, with **Undo** (also exposed as a
  screen-reader custom action). This adds `POST /notices/{id}/unread` to the
  mock API.
- Attachment chip when a notice has a `link`. It opens in the browser.

## What I cut

- **Widget tests for swipe and Mark all read.** These are covered by
  controller tests; the widget tests cover the 3 screens and 3 states.
- **Live connectivity listening.** The app checks for internet when it makes a
  request. It doesn't watch the network and auto-reload on reconnect; the user
  taps Retry, as the brief describes.
- **Persisted theme choice.** Language is persisted (easy_localization does it).
  Theme resets to System on restart.
- **Web/desktop targets.** The project is Android + iOS only.

## With more time

- Widget tests for caught-up, swipe and Mark all read, and screenshots in
  light/dark × EN/BN.
- Keep the 5-second load only for the first launch and show cached notices
  instantly on later launches (stale-while-revalidate).
- A queue for saves made offline, retried in the background.
- Pagination, plus "new notices" pull-down when `server_time` moves.
- Respect text scaling up to 200 % with a layout check on small phones.

---

## AI usage

AI was used for this project. Every prompt is logged in order in
[docs/AI_PROMPTS.md](docs/AI_PROMPTS.md).

## Screenshots & recording

All six screens are in [docs/screenshots/](docs/screenshots/). The tests
render them from the real app at phone size (390 × 844). Still to add: phone
screenshots from a device and a 30-second screen recording.
