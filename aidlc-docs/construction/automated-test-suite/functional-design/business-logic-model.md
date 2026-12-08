# Unit 14 Tier A, desktop - Flow Catalogue

Each flow is driven through the screens. "Outcome" is what the test asserts.

## Launch and navigation

| ID | Flow | Outcome |
|---|---|---|
| NAV-1 | Launch, wide window | Home shows; rail present; Start enabled with the default input |
| NAV-2 | Visit each rail destination and Settings | The matching screen shows |
| NAV-3 | Narrow window: navigate with the drawer | Same destinations; title follows the screen |

## Captioning

| ID | Flow | Outcome |
|---|---|---|
| CAP-1 | Home, Start broadcast, Start; emit results | Engine started once; scripted entries appear on screen; wake lock acquired |
| CAP-2 | Pause, emit, Resume, emit | Paused card shows; nothing added while paused; entries resume after |
| CAP-3 | Stop with transcripts on | Engine stopped; wake lock released; History placeholder shows; one session with segments |
| CAP-4 | Stop with transcripts off | Home shows; Start enabled again; no session |
| CAP-5 | Engine fails to initialise or start | Start error message; screen stays idle |
| CAP-6 | Two inputs, one fails | Session runs on the other |

## Go Live

| ID | Flow | Outcome |
|---|---|---|
| LIVE-1 | Signed out | Overlay shows; Go Live disabled |
| LIVE-2 | Signed in, enter a name, Go Live | Live dashboard; transport started; status published live |
| LIVE-3 | Auto-start captioning on | Engine started; no "captions not running" banner |
| LIVE-4 | Viewer joins and leaves (scripted) | Viewer count and list follow |
| LIVE-5 | Start, pause, resume captioning from the dashboard | Controls and banner follow the state |
| LIVE-6 | Sign out while live | Refused with a message; still live |
| LIVE-7 | End broadcast | Ended message and broadcast-ended sent; transport stopped; setup view returns; a second Go Live works |
| LIVE-8 | Failure at identity, relay, transport or signaling | Failure card; setup view; transport stopped if it had started |
| LIVE-9 | Invalid session name | Field error; Go Live disabled |

## Settings and audio inputs

Persistence is checked by disposing the app and launching it again over the same in-memory store.

| ID | Flow | Outcome |
|---|---|---|
| SET-1 | Change text size, font, scroll direction, theme | Applied; kept after relaunch |
| SET-2 | Change transcript capture and wake-lock switches | Kept after relaunch |
| SET-3 | Edit OBS host, port, password | Kept after relaunch |
| AUD-1 | Add an input, set label and colour | Listed on Home; kept after relaunch |
| AUD-2 | Remove all inputs | Empty message; Start disabled |

## Outputs

| ID | Flow | Outcome |
|---|---|---|
| BRS-1 | Turn the browser source on, connect, caption | Page served; client receives at least one event per emitted result |
| BRS-2 | Stop captioning, then turn it off | Client receives the stopped event; port no longer accepts connections |
| BRS-3 | Port already taken | Failure message |
| OBS-1 | Test connection succeeds, then enable | Toggle becomes available; status shows connected |
| OBS-2 | Test connection fails | Error shown; OBS stays off |
| OBS-3 | Connected, emit interim and final results | Only finals are sent (count) |
| EXT-1 | Choose a display and switch it on, then off | Window created and shown, then closed |
| EXT-2 | Change caption position and target display | Setting kept; window reopened on the new display |
| EXT-3 | Window fails to open, or is closed from outside | Switch returns to off |
| POP-1 | Pop out while captioning, then return | Banner replaces captions, then captions return |
| POP-2 | Stop while popped out | Pop-out closes |
