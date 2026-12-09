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
flutter test                     # 14 unit tests (mock API, repository, controller)
```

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

> The brief also says "turn off the internet" for the error state. The API is
> fully local, so turning off Wi-Fi changes nothing. The debug switch stands in
> for it and produces the same failure path a real network error would
> (a `DioException` → `NoticeException` → error UI).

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

**Unread is obvious without colour.** Unread cards have a "New" label, a bold
title and full opacity, and screen readers hear "Unread". Read cards fade to
~55 % and use regular weight. An opened card is always full opacity.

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

- Category filter chips (Exams, Classes, General).
- Swipe a card either way to mark read/unread, with **Undo** (also exposed as a
  screen-reader custom action). This adds `POST /notices/{id}/unread` to the
  mock API.
- Attachment chip when a notice has a `link`. It opens in the browser.

## What I cut

- **Widget/golden tests.** Tests cover the mock API, repository and controller
  logic (optimistic update, rollback, double tap, mark-all rollback, filter
  stickiness). Not the widget tree.
- **Real connectivity detection.** The error state is triggered by the debug
  switch, not by watching the network.
- **Persisted theme choice.** Language is persisted (easy_localization does it).
  Theme resets to System on restart.
- **Web/desktop targets.** The project is Android + iOS only.

## With more time

- Widget tests for each state (skeleton, empty, error, caught-up, rollback
  snackbar) and golden tests in light/dark × EN/BN.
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

Add phone screenshots of each screen (Notices, Notice opened, Save failed,
Loading, Empty, Error) to `docs/screenshots/`, and a 30-second recording.
