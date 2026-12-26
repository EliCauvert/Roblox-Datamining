-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local _ = require(script:FindFirstAncestor("Utils").Parent.Types)
local UtilityModule = require(script.Utility)
local ThemeModule = require(script.Theme)
local DefaultTokenColorsModule = require(script.Theme.defaultTokenColors)
local Module = { defaultLexer = require(script.Lexer) }

function Module.highlight(p1, p2): string
	-- upvalues: ThemeModule (copy), DefaultTokenColorsModule (copy), UtilityModule (copy), Module (copy)
	if p2 then
		ThemeModule.setColors(p2)
	else
		ThemeModule.setColors(DefaultTokenColorsModule)
	end
	local ConvertTabsToSpacesResult = UtilityModule.convertTabsToSpaces(UtilityModule.removeControlChars(p1))
	local DefaultLexer = Module.defaultLexer
	local IdenColor = ThemeModule.getColor("iden")
	local Text = ""
	
	for i, Value in DefaultLexer.scan(ConvertTabsToSpacesResult) do
		Text ..= ThemeModule.getColoredRichText(ThemeModule.getColor(i) or IdenColor, UtilityModule.sanitizeRichText(Value))
	end
	return Text
end

function Module.getTokenColor(p3)
	-- upvalues: ThemeModule (copy)
	return ThemeModule.getColor(p3)
end

return Module