# Neutze's MobInfo2 Fix

For World of Warcraft: Forever, with [MobInfo2](https://www.curseforge.com/wow/addons/mobinfo2) installed and its own mob tooltip switched on.

MobInfo2 draws its mob tooltip with its text 4 pixels from the edge and leaves it wherever its anchor setting puts it. This add-on changes how that tooltip sits, without touching MobInfo2's files, so it keeps working when MobInfo2 updates:

- **Padding** like a normal tooltip: 10 pixels, or PrettyTooltip's padding if you run PrettyTooltip.
- **At the mouse**: the tooltip follows the cursor like a normal tooltip.
- **Look**: the game's normal tooltip border and background (`/nmi border` colours that border by the mob's reaction), or MobInfo2's own look.

Type `/nmi` to see and change the switches, or `/nmi options` for its options page when Neutze's Core is installed. Each one can be turned off; `/nmi padding <pixels>` and `/nmi offset <pixels>` fine-tune the padding and the distance from the cursor.

It needs MobInfo2 and nothing else. It does not need any other Neutze add-on.

## Install
On CurseForge: search for **Neutze's MobInfo2 Fix** and install it for World of Warcraft: Forever. By hand: download `NeutzeMobInfo-vX.Y.Z.zip` from [Releases](https://github.com/neutze/wow-neutze-mobinfo/releases) into `World of Warcraft/_forever_/Interface/AddOns/`.

## Feedback and wishes

Feedback and wishes are welcome. Leave a comment on its CurseForge page or open an issue on GitHub. I read every one, and they decide what goes into the next version.
