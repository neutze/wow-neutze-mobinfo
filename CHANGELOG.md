# Changelog

## v0.2.0 — 2026-12-04
Version 0.2.0 was prepared on 2026-12-01 but never uploaded, so this download carries both rounds of changes.

- New: its own icon (a tooltip with a red health bar under a magnifier) in the AddOns list and next to its options page, in the same gold frame as the Neutze's Pantry add-ons. Why: it showed the game's spyglass, which many add-ons use, so it was hard to find in the list.
- New: menus, buttons and chat messages in German on a German client; every other language shows English. Why: it was English only. The texts sit in `Locales.lua`, so another language is one more block there.
- Fixed: at the right or top edge of the screen the tooltip at the cursor stays fully on screen. Why: it followed the cursor past the edge, so part of it was cut off.
- Fixed: chat lines and the options page used the old name "Neutze's MobInfo Tooltip"; they now say Neutze's MobInfo2 Fix.
- Fixed: code comments cleaned up; nothing changes in the game.

## v0.1.0 — 2026-12-01
- New: first release. MobInfo2's own mob tooltip gets the padding of a normal tooltip, follows the mouse cursor, and can take the game's normal tooltip look. `/nmi` shows the switches.
