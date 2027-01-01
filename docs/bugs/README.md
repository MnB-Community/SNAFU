# Bugs fixed by SNAFU

21 bugs of Mud and Blood 1.0b, by topic. Each one links to its entry: the file, line and function, the game's code, the code it should have, and why it is a bug. Press Ctrl+F to search this page.

Option is the switch the fix has in the game, listed with what it does in [Options](../OPTIONS.md). Without one the fix is always on. 

| Topic | Bugs | Page |
|---|---|---|
| [Loot](#loot) | 21 | [06-loot.md](06-loot.md) |

## Loot

| Bug | File | Option |
|---|---|---|
| [Intel turns into an alarm kit when an AI soldier picks it up](06-loot.md#intel-turns-into-an-alarm-kit-when-an-ai-soldier-picks-it-up) | `urb_engine.lua` | AI Soldiers Keep Intel |
| [AI soldiers can't fire a Leuchtpistole they pick up](06-loot.md#ai-soldiers-cant-fire-a-leuchtpistole-they-pick-up) | `urb_engine.lua` | Looted Leuchtpistole Works |
| [A crate next to other loot stays shut, comes out empty or takes another crate with it](06-loot.md#a-crate-next-to-other-loot-stays-shut-comes-out-empty-or-takes-another-crate-with-it) | `urb_engine.lua` |  |
| [German crates vanish after 16 minutes](06-loot.md#german-crates-vanish-after-16-minutes) | `urb_engine.lua` | German Crates Stay |
| [Supply drops can land outside the map](06-loot.md#supply-drops-can-land-outside-the-map) | `urb_engine.lua` | Supply Drops Land on the Map |
| [Crates shown by an informant, a prisoner or intel are missing from the debrief](06-loot.md#crates-shown-by-an-informant-a-prisoner-or-intel-are-missing-from-the-debrief) | `urb_engine.lua` |  |
| [The crate from Captured Weapons can land outside the map](06-loot.md#the-crate-from-captured-weapons-can-land-outside-the-map) | `directives.lua` |  |
| [A looted Fliegerfaust or contact frag is gone when its owner dies](06-loot.md#a-looted-fliegerfaust-or-contact-frag-is-gone-when-its-owner-dies) | `urb_engine.lua` | Dead Men Drop All They Carry |
| [AI soldiers swap two items on the ground back and forth without a pause](06-loot.md#ai-soldiers-swap-two-items-on-the-ground-back-and-forth-without-a-pause) | `ai.lua` | AI Soldiers Swap Loot Once |
| [Dead and downed soldiers can open crates and take guns](06-loot.md#dead-and-downed-soldiers-can-open-crates-and-take-guns) | `urb_engine.lua` |  |
| [A med kit or toolbox still works after it was put down](06-loot.md#a-med-kit-or-toolbox-still-works-after-it-was-put-down) | `urb_engine.lua`, `main.lua` | Kits Must Be in Hand |
| [A soldier can drop a grenade and throw it at the same time](06-loot.md#a-soldier-can-drop-a-grenade-and-throw-it-at-the-same-time) | `ai.lua` | No Pickup During a Throw |
| [Intel about hidden supply crates always says 0](06-loot.md#intel-about-hidden-supply-crates-always-says-0) | `urb_engine.lua` |  |
| [Some Boys rifles are empty when you find them](06-loot.md#some-boys-rifles-are-empty-when-you-find-them) | `urb_engine.lua` | Boys Rifles Come Loaded |
| [A click on a gun on the ground does nothing or takes another gun](06-loot.md#a-click-on-a-gun-on-the-ground-does-nothing-or-takes-another-gun) | `urb_engine.lua` |  |
| [Launchers and anti-tank rifles from Loot Enthusiast come without rounds](06-loot.md#launchers-and-anti-tank-rifles-from-loot-enthusiast-come-without-rounds) | `urb_engine.lua`, `ai.lua` | Perk Loot Comes Loaded |
| [A Panzerschreck loses its rocket when an AI soldier picks it up](06-loot.md#a-panzerschreck-loses-its-rocket-when-an-ai-soldier-picks-it-up) | `urb_engine.lua` | AI Panzerschrecks Stay Loaded |
| [The Johnson LMG can never be found](06-loot.md#the-johnson-lmg-can-never-be-found) | `urb_engine.lua` | Johnson LMG in the Loot |
| [Germans at a supply depot only ever take the first five items of the list](06-loot.md#germans-at-a-supply-depot-only-ever-take-the-first-five-items-of-the-list) | `urb_engine.lua` | Germans Use the Whole Depot |
| [A German who takes an alarm kit from a depot gets a Blendkorper](06-loot.md#a-german-who-takes-an-alarm-kit-from-a-depot-gets-a-blendkorper) | `urb_engine.lua` | Alarm Kits From the Depot |
| [A soldier sent somewhere else still picks up whatever lies there](06-loot.md#a-soldier-sent-somewhere-else-still-picks-up-whatever-lies-there) | `main.lua`, `urb_engine.lua` | New Orders Cancel a Pickup |
