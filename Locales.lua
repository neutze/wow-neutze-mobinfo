-- Translations. Every text the player sees is looked up here by its English wording; a language without an entry
-- shows the English text. To add a language, copy the deDE block, change the locale code and translate the right side.
local _, ns = ...
local L = setmetatable({}, { __index = function(_, k) return k end })
ns.L = L

local locale = GetLocale()
if locale == "deDE" then
  L["on"] = "an"
  L["off"] = "aus"
  L["/nmi pad (padding %s, %s px), /nmi padding <px>|auto (now %s), /nmi follow (at the mouse %s), /nmi offset <px> (now %s), /nmi style classic|mobinfo (now %s), /nmi border (mob reaction colour on the border %s)."] =
    "/nmi pad (Innenabstand %s, %s px), /nmi padding <px>|auto (jetzt %s), /nmi follow (am Mauszeiger %s), /nmi offset <px> (jetzt %s), /nmi style classic|mobinfo (jetzt %s), /nmi border (Rahmen in der Farbe der Gesinnung %s)."
  L["Changes MobInfo2's own mob tooltip. Padding size and cursor distance: /nmi padding <px>|auto, /nmi offset <px>."] =
    "Ändert den eigenen Gegner-Tooltip von MobInfo2. Innenabstand und Abstand zum Mauszeiger: /nmi padding <px>|auto, /nmi offset <px>."
  L["Pad the tooltip like a normal tooltip"] = "Tooltip mit Innenabstand wie ein normaler Tooltip"
  L["Keep the tooltip at the mouse cursor"] = "Tooltip am Mauszeiger halten"
  L["Classic game tooltip look (grey border, dark blue background)"] = "Klassisches Tooltip-Aussehen des Spiels (grauer Rahmen, dunkelblauer Hintergrund)"
  L["Colour the border by the mob's reaction (red, yellow, green)"] = "Rahmen nach der Gesinnung des Gegners färben (rot, gelb, grün)"
  L["%s %s."] = "%s %s."
  L["look %s."] = "Aussehen %s."
  L["padding %s px (from next tooltip)."] = "Innenabstand %s px (ab dem nächsten Tooltip)."
  L["tooltip %s px from the cursor."] = "Tooltip %s px vom Mauszeiger entfernt."
end
