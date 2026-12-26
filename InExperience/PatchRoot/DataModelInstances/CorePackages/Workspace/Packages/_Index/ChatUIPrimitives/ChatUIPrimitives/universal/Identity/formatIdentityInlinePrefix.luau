-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local FoundationModule = require(ChatUIPrimitives.Parent.Foundation)
local EscapeRichTextModule = require(ChatUIPrimitives.Utils.escapeRichText)
local FormatInlineIconModule = require(ChatUIPrimitives.Utils.formatInlineIcon)
local _ = require(script.Parent.Parent.Types)
local CircleI = FoundationModule.Enums.IconName.CircleI

local function avatarSpacer(p1): string --[[ Line: 21 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FormatInlineIconModule (copy), CircleI (copy)
	return FormatInlineIconModule(CircleI, { transparency = "1", size = tostring(p1) }) .. " "
end

local function colorAttribute(Color): string --[[ Line: 25 | Recovered 6 calls inlined by the compiler ]]
	return `#{Color:ToHex()}`
end

local function colored(p1, DisplayColor) --[[ Line: 29 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: colorAttribute (copy)
	return if DisplayColor == nil then p1 else `<font color="{colorAttribute(DisplayColor)}">{p1}</font>`
end

local function invisiblePadding(FontSize): string --[[ Line: 38 | Recovered 1 call inlined by the compiler ]]
	return `<font size="{FontSize}" transparency="1">_</font>`
end

local function roleBadge(p1, p2): string
	-- upvalues: EscapeRichTextModule (copy), invisiblePadding (copy), colorAttribute (copy)
	local InvisiblePaddingResult: string = invisiblePadding(p2.fontSize)
	local Text = `<font size="{p6.fontSize}" color="{colorAttribute(p6.getTextColor(p5.color))}">` .. `{EscapeRichTextModule(p1.displayText)}</font>`
	
	return `<mark color="{colorAttribute(p5.color)}" transparency="0">{InvisiblePaddingResult}{Text}{InvisiblePaddingResult}</mark>`
end

return function(p1, p2, p3): string
	-- upvalues: FormatInlineIconModule (copy), CircleI (copy), EscapeRichTextModule (copy), roleBadge (copy), avatarSpacer (copy), colorAttribute (copy), colored (copy)
	if p1 == nil then
		return ""
	end
	local AvatarSpacerResult: string = if p2 == nil then "" else avatarSpacer(p2)
	local EscapeRichTextModuleResult = EscapeRichTextModule(p1.displayName)
	local T = if p3 == nil or p1.roles == nil then {} else p1.roles
	
	if #T == 0 then
		local Text: string = `{EscapeRichTextModuleResult}:`
		local DisplayColor = p1.displayColor
		
		return `{AvatarSpacerResult}{colored(Text, DisplayColor)} `
	end
	local List = {}
	
	for _, Value in T do
		table.insert(List, (roleBadge(Value, p3)))
	end
	local DisplayColor = p1.displayColor
	local DisplayColor1 = p1.displayColor
	
	return `{AvatarSpacerResult}{colored(EscapeRichTextModuleResult, DisplayColor)} {table.concat(List, " ")}{if DisplayColor1 == nil then ":" else `<font color="{colorAttribute(DisplayColor1)}">:</font>`} `
end