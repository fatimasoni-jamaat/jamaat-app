# Jamaat App

Mobile app for Anjuman-e-Saifee Chicago. The repo currently holds a low-fi clickable prototype and starter components for walking people through the user journeys. There is no app code yet.

## Open the prototype

Live: https://fatimasoni-jamaat.github.io/jamaat-app/ (public, updates a minute or two after each push to `main`)

Open `prototype/index.html` in any browser. There is no build step. It uses the styles in `design/`, so keep the two folders together. It works offline. It is black and white on purpose, so reviews stay on the flow; colour options are on the starter components page. The steps for switching to the designed look are in a comment at the top of its styles.

- **Click through**: pick a journey and tap the outlined control, or explore freely. Notes beside the phone list the requirements, open questions and assumptions for each screen.
- **Flow map**: every journey, screen by screen. Add `#map` to the address to open it directly.
- **Questions**: every open question for the team, by phase, with who can answer and the screens it affects. Add `#questions` to the address to open it directly. The list lives in `Q` in `prototype/index.html`, so add new ones there.
- **Phase one / two / three**: shows the app as it would look at that phase.

Call, Message, Email and Directions are real links with made-up details, so on a phone they open the matching app. If a newer version is published while the prototype is open, a Refresh button appears.

To demo login problems, use ITS number `00000000` (no access) code `000000` (wrong code) or code `111111` (expired code).

Icons are from [Phosphor](https://phosphoricons.com) (MIT licence), built into the file.

## Visual directions

`prototype/directions.html` shows three looks (Familiar, Festive, Clear) on the same Home, Calendar and RSVP screens, for the team to react to. The rounded shapes and placement of Festive are the preferred base, and its colours were rejected. `prototype/colours.html` tries six new palettes on that base. It loads typefaces from Google Fonts, so open it online to see the intended type.

## Tokens and starter components

`design/index.html` ([live](https://fatimasoni-jamaat.github.io/jamaat-app/design/)) shows the main starter components with controls for trying other scales, colours and typefaces. Navy is a working choice, not a final one.

- `design/tokens.css`: master settings at the top (spacing step, body text, text scale, corners, typeface), then the scales worked out from them, then role names such as `--color-action`. Palettes are at the bottom.
- `design/components.css`: the components. They use token names only, never a raw size or colour.

To change the whole system, pick settings on the page, press **Copy settings** and paste the `--set-` lines over the ones in `tokens.css`. Set the palette with `data-palette` on the page's `<html>` element. `--set-font-shift` belongs to the typeface, so change the two together.

After changing either file, run `sh design/stamp.sh` before committing. It updates the `?v=` on the style links so browsers fetch the new styles straight away.

The clickable prototype uses these files, so all 43 screens follow them. It replaces the typeface, corners, lace and palette with plain low-fi ones. `directions.html` and `colours.html` are earlier explorations and keep their own styles.

## Source

"Anjuman-E-Saifee Chicago Mobile Application: Phased requirements", 22 December 2026. Requirement IDs in the prototype match that document.

All names, events, menus, businesses and numbers are invented. Nothing connects to ITS, Rock or any other system.

## Assumptions to confirm

- Login codes go out by WhatsApp, text and email, as on the ITS site. Requirement 1.1 mentions only the phone number.
- One RSVP per household, with a headcount set on the event page. It starts on the current answer, then last time's number, then the household size.
- Household details are view-only in phase one and editable in phase two. The document's summary and requirement 2.4 disagree on the phase.
- The header shows the member's ITS photo and first name. The document does not mention photos, so the team needs to confirm that the app can show them and where they come from.
- Key contacts sit under the member's profile from phase one, marked as optional. The team still needs to decide when they come in: the document mentions them only as the minimum if the phase two directory is delayed (2.3), and asks whether to move them up.
- The calendar opens on the week, as requirement 1.12 describes. A Month option, with event names inside each day, is added as a question for the team, because the document does not mention one.
- Two events show a sample schedule with invented times. The document mentions menus on events but not schedules, so this is a question for the team.
- Phase two adds two tabs after the first three: FMB for meals, and Services for everything else phases two and three add. The document does not describe the tabs.
- Address changes are approved in Rock before they are saved.
- Tiffin size names, business categories, help contacts, code expiry and attempt limits are placeholders.
