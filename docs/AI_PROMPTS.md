# AI usage log

Every prompt given to the AI assistant (Claude Code, model Claude Opus 5.5)
during this project, in order. Add new prompts at the bottom as you go.

---

### 1

> hello

### 2

> *(Pasted the full "Notice 101" brief as four screenshots: scope and goal,
> design direction and palette, wireframes for Notices / Notice opened /
> Save failed, the Loading / Empty / Error states, UI/UX requirements,
> must-haves, bonus, data, stack and rules, deliverables, the Mock API table,
> and the read-state rules with sample JSON. No other text.)*

The assistant scaffolded the Flutter project, then wrote the theme, domain,
data (Dio mock adapter, repository, local storage), presentation (controller,
widgets, screen), translations, mock data, tests, this log and the README.
It ran `flutter analyze`, `flutter test` and a debug APK build to check the
result.

### 3

> *(Pasted the brief's "States" section: Loading / Empty / Error wireframes
> and the verification steps.)* ei 3 ta properly develop koro
> *("develop these 3 properly")*

The assistant made the error state react to a real loss of internet (DNS
check in the mock API), made the skeleton stronger, and added a widget test
per state that runs the real screen and renders the screenshots in
`docs/screenshots/`.

### 4

> *(Pasted the brief's "Screens" wireframes: Notices / Notice opened (in
> place) / Save failed (rollback).)* ei gula properly develop kore daw
> *("develop these properly")*

The assistant matched the wireframe (four compact chips, plain "New" label,
wireframe icons, full-width body, open card styled as active, card closes
again on a failed save, amber RETRY, flat snackbar) and added a widget test
with a screenshot for each of the three screens.
