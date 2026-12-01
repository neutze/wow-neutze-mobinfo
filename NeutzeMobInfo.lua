-- Neutze's MobInfo2 Fix: changes how MobInfo2's own mob tooltip (MI2_TooltipFrame) sits, without touching
-- MobInfo2's files, so it survives MobInfo2 updates.
--  * Padding: MobInfo2 puts its text 4 px from the edge; a normal tooltip has about 10 (PrettyTooltip: its padding
--    times its scale). "auto" takes PrettyTooltip's when it is installed, else the game's 10.
--  * At the mouse: the tooltip follows the cursor every frame it is shown, like a normal tooltip, whatever
--    MobInfo2's anchor settings say.
--  * Look: "classic" gives it the game's own tooltip look (16 px grey tooltip border, dark blue background) in place
--    of MobInfo2's thin border coloured by the mob's reaction. "mobinfo" leaves MobInfo2's look.
-- /nmi shows the switches.
local _, ns = ...
local L = ns.L
local PREFIX = "|cff66ccffNeutze's MobInfo2 Fix|r: "
local MI_INSET, MI_EXTRA_W = 4, 12      -- what MobInfo2 itself leaves: text 4 px in, width = text + 12

local DEFAULTS = { pad = true, padding = "auto", follow = true, offset = 16, style = "classic", reactionBorder = false }
local function DB()
  NeutzeMobInfoDB = NeutzeMobInfoDB or {}
  for k, v in pairs(DEFAULTS) do if NeutzeMobInfoDB[k] == nil then NeutzeMobInfoDB[k] = v end end
  return NeutzeMobInfoDB
end

local function Padding()
  local d = DB()
  if not d.pad then return MI_INSET end
  local p = tonumber(d.padding)
  if not p then
    p = 10
    if PrettyTooltipDB and C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded("PrettyTooltip") then
      p = (tonumber(PrettyTooltipDB.padding) or 19) * (tonumber(PrettyTooltipDB.tooltipScale) or 1)
    end
  end
  return math.floor(math.max(MI_INSET, math.min(30, p)) + 0.5)
end

local frame = MI2_TooltipFrame
if not frame or not MI2TT_MobLevel then return end

-- MobInfo2 sizes the frame itself on every update; each size it sets gets our extra padding on top.
local busy = false
local function ExtraW() return 2 * Padding() - MI_EXTRA_W end
local function ExtraH() return 2 * (Padding() - MI_INSET) end
hooksecurefunc(frame, "SetWidth", function(self, w)
  if busy or type(w) ~= "number" then return end
  local e = ExtraW()
  if e == 0 then return end
  busy = true; self:SetWidth(w + e); busy = false
end)
hooksecurefunc(frame, "SetHeight", function(self, h)
  if busy or type(h) ~= "number" then return end
  local e = ExtraH()
  if e == 0 then return end
  busy = true; self:SetHeight(h + e); busy = false
end)

-- The game's own tooltip look. MobInfo2 sets its backdrop once and the border colour on every tooltip.
local CLASSIC = {
  bgFile = "Interface/Tooltips/UI-Tooltip-Background", edgeFile = "Interface/Tooltips/UI-Tooltip-Border",
  tile = true, tileSize = 16, edgeSize = 16, insets = { left = 5, right = 5, top = 5, bottom = 5 },
}
local MOBINFO = {
  bgFile = "Interface/Tooltips/UI-Tooltip-Background", edgeFile = "Interface/Tooltips/UI-Tooltip-Border",
  tile = true, tileSize = 24, edgeSize = 12, insets = { left = 4, right = 4, top = 4, bottom = 4 },
}
local function GameColors()
  local bg, edge = TOOLTIP_DEFAULT_BACKGROUND_COLOR, TOOLTIP_DEFAULT_COLOR
  local br, bgc, bb = 0.09, 0.09, 0.19
  if bg and bg.GetRGB then br, bgc, bb = bg:GetRGB() end
  local er, eg, eb = 1, 1, 1
  if edge and edge.GetRGB then er, eg, eb = edge:GetRGB() end
  return br, bgc, bb, er, eg, eb
end
local function ApplyLook()
  if not frame.SetBackdrop then return end
  busy = true
  if DB().style == "classic" then
    local br, bg, bb, er, eg, eb = GameColors()
    frame:SetBackdrop(CLASSIC)
    frame:SetBackdropColor(br, bg, bb, 1)
    frame:SetBackdropBorderColor(er, eg, eb, 1)
  else
    frame:SetBackdrop(MOBINFO)
    frame:SetBackdropColor(0, 0, 0, 0.8)
    frame:SetBackdropBorderColor(0.5, 0, 0, 1)
  end
  busy = false
end
if frame.SetBackdropBorderColor then
  hooksecurefunc(frame, "SetBackdropBorderColor", function(self)
    local d = DB()
    if busy or d.style ~= "classic" or d.reactionBorder then return end
    local _, _, _, er, eg, eb = GameColors()
    busy = true; self:SetBackdropBorderColor(er, eg, eb, 1); busy = false
  end)
end

-- All of MobInfo2's lines hang from the level text, so moving it moves them all.
local function ApplyInset()
  frame:EnableMouse(not DB().follow)   -- under the cursor it must not catch the mouse, or the mouseover would end
  if DB().follow and frame.SetClampedToScreen then frame:SetClampedToScreen(true) end   -- stays whole at the screen's edge
  local p = Padding()
  MI2TT_MobLevel:ClearAllPoints()
  MI2TT_MobLevel:SetPoint("TOPLEFT", frame, "TOPLEFT", p, -p)
end

-- Runs after MobInfo2's own OnUpdate, so the last word on the position each frame is ours.
local function FollowCursor(self)
  local d = DB()
  if not d.follow then return end
  local scale = UIParent:GetEffectiveScale()
  local x, y = GetCursorPosition()
  if not (scale and scale > 0 and x and y) then return end
  local o = tonumber(d.offset) or 16
  self:ClearAllPoints()
  self:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", x / scale + o, y / scale + o)
end
frame:HookScript("OnUpdate", FollowCursor)
frame:HookScript("OnShow", FollowCursor)

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:SetScript("OnEvent", function() DB(); ApplyInset(); ApplyLook() end)

local function OnOff(v) return v and L["on"] or L["off"] end
local function Status()
  local d = DB()
  print(PREFIX .. L["/nmi pad (padding %s, %s px), /nmi padding <px>|auto (now %s), /nmi follow (at the mouse %s), /nmi offset <px> (now %s), /nmi style classic|mobinfo (now %s), /nmi border (mob reaction colour on the border %s)."]:format(
    OnOff(d.pad), Padding(), tostring(d.padding), OnOff(d.follow), tostring(d.offset), tostring(d.style), OnOff(d.reactionBorder)))
end

-- A page below "Neutze's" in the options when Neutze's Core is installed.
local OpenPanel
if NeutzePantry and NeutzePantry.AddSubPage then
  local panel = CreateFrame("Frame")
  panel.name = "Neutze's MobInfo2 Fix"
  panel:SetScript("OnShow", function(self)
    if self.made then return end
    self.made = true
    local t = self:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    t:SetPoint("TOPLEFT", 16, -16); t:SetText("Neutze's MobInfo2 Fix")
    local s = self:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    s:SetPoint("TOPLEFT", t, "BOTTOMLEFT", 0, -8); s:SetWidth(560); s:SetJustifyH("LEFT")
    s:SetText(L["Changes MobInfo2's own mob tooltip. Padding size and cursor distance: /nmi padding <px>|auto, /nmi offset <px>."])
    local anchor = s
    local function Check(key, text)
      local cb = CreateFrame("CheckButton", nil, self, "UICheckButtonTemplate")
      cb:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", anchor == s and -2 or 0, -8)
      local label = cb.Text or cb.text
      if label and label.SetText then label:SetText(text) end
      cb:SetChecked(key == "classic" and DB().style == "classic" or DB()[key])
      cb:SetScript("OnClick", function(b)
        if key == "classic" then DB().style = b:GetChecked() and "classic" or "mobinfo"
        else DB()[key] = b:GetChecked() and true or false end
        ApplyInset(); ApplyLook()
      end)
      anchor = cb
    end
    Check("pad", L["Pad the tooltip like a normal tooltip"])
    Check("follow", L["Keep the tooltip at the mouse cursor"])
    Check("classic", L["Classic game tooltip look (grey border, dark blue background)"])
    Check("reactionBorder", L["Colour the border by the mob's reaction (red, yellow, green)"])
  end)
  OpenPanel = NeutzePantry.AddSubPage(panel)
end

SLASH_NEUTZEMOBINFO1 = "/nmi"
SlashCmdList.NEUTZEMOBINFO = function(msg)
  msg = (msg or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
  local d = DB()
  local cmd, arg = msg:match("^(%S*)%s*(.-)$")
  if cmd == "pad" or cmd == "follow" or cmd == "border" then
    local key = cmd == "border" and "reactionBorder" or cmd
    d[key] = not d[key]
    ApplyInset(); ApplyLook()
    print(PREFIX .. L["%s %s."]:format(cmd, OnOff(d[key])))
  elseif cmd == "style" and (arg == "classic" or arg == "mobinfo") then
    d.style = arg
    ApplyLook()
    print(PREFIX .. L["look %s."]:format(arg))
  elseif cmd == "padding" and (arg == "auto" or tonumber(arg)) then
    d.padding = tonumber(arg) or "auto"
    ApplyInset()
    print(PREFIX .. L["padding %s px (from next tooltip)."]:format(Padding()))
  elseif cmd == "offset" and tonumber(arg) then
    d.offset = math.max(0, math.min(60, tonumber(arg)))
    print(PREFIX .. L["tooltip %s px from the cursor."]:format(d.offset))
  elseif cmd == "options" and OpenPanel then
    OpenPanel()
  else
    Status()
  end
end
