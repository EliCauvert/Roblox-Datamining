local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local FoundationModule = require(ChatUIPrimitives.Parent.Foundation)
local EscapeRichTextModule = require(ChatUIPrimitives.Utils.escapeRichText)
local FormatInlineIconModule = require(ChatUIPrimitives.Utils.formatInlineIcon)
local _ = require(script.Parent.Parent.Types)
local CircleI = FoundationModule.Enums.IconName.CircleI

local function _(p1): string
	-- upvalues: FormatInlineIconModule (copy), CircleI (copy)
	return FormatInlineIconModule(CircleI, { transparency = "1", size = tostring(p1) }) .. " "
end

local _ = function(p1): string
	return `#{p1:ToHex()}`
end

local _ = function(p1, p2)
	return if p2 == nil then p1 else `<font color="{`#{p3:ToHex()}`}">{p1}</font>`
end

local _ = function(p1): string
	return `<font size="{p4}" transparency="1">_</font>`
end

local function roleBadge(p1, p2): string
	-- upvalues: EscapeRichTextModule (copy)
	local Message: string = `<font size="{p6.fontSize}" transparency="1">_</font>`
	
	return `<mark color="{`#{p5.color:ToHex()}`}" transparency="0">{Message}{`<font size="{p6.fontSize}" color="{`#{p6.getTextColor(p5.color):ToHex()}`}">` .. `{EscapeRichTextModule(p1.displayText)}</font>`}{Message}</mark>`
end

return function(p1, p2, p3): string
	-- upvalues: FormatInlineIconModule (copy), CircleI (copy), EscapeRichTextModule (copy), roleBadge (copy)
	if p1 == nil then
		return ""
	end
	local Text: string = if p2 == nil then "" else FormatInlineIconModule(CircleI, { transparency = "1", size = tostring(p2) }) .. " "
	local EscapeRichTextModuleResult = EscapeRichTextModule(p1.displayName)
	local T = if p3 == nil or p1.roles == nil then {} else p1.roles
	
	if #T == 0 then
		local Text1: string = `{EscapeRichTextModuleResult}:`
		local DisplayColor = p1.displayColor
		
		return `{Text}{if DisplayColor == nil then Text1 else `<font color="{`#{DisplayColor:ToHex()}`}">{Text1}</font>`} `
	end
	local List = {}
	
	for _, value in T do
		table.insert(List, (roleBadge(value, p3)))
	end
	local DisplayColor = p1.displayColor
	local DisplayColor1 = p1.displayColor
	
	return `{Text}{if DisplayColor == nil then EscapeRichTextModuleResult else `<font color="{`#{DisplayColor:ToHex()}`}">{EscapeRichTextModuleResult}</font>`} {table.concat(List, " ")}{if DisplayColor1 == nil then ":" else `<font color="{`#{DisplayColor1:ToHex()}`}">:</font>`} `
end