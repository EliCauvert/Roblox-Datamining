-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("Utils").Parent
local DefaultTokenColorsModule = require(script.defaultTokenColors)
local _ = require(Parent.Types)
local Module = {
	tokenColors = {},
	defaultColors = DefaultTokenColorsModule
}

function Module.setColors(DefaultTokenColorsModule)
	-- upvalues: Module (copy)
	assert(type(DefaultTokenColorsModule) == "table", "Theme.updateColors expects a table")
	
	for i, Value in DefaultTokenColorsModule do
		Module.tokenColors[i] = Value
	end
end

function Module.getColoredRichText(p1, Text): string
	return "<font color=\"#" .. p1:ToHex() .. "\">" .. Text .. "</font>"
end

function Module.getColor(p1)
	-- upvalues: Module (copy)
	return Module.tokenColors[p1]
end

Module.setColors(DefaultTokenColorsModule)

return Module