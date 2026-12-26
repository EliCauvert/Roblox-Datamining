-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UseAbbreviatedNumberLocalizationFunction = require(script:FindFirstAncestor("GameTile").Parent.Localization).Hooks.useAbbreviatedNumberLocalization

return function(p1)
	-- upvalues: UseAbbreviatedNumberLocalizationFunction (copy)
	local UseAbbreviatedNumberLocalizationResult = UseAbbreviatedNumberLocalizationFunction(p1)
	
	return if UseAbbreviatedNumberLocalizationResult == nil or p1 == -1 then "--" else UseAbbreviatedNumberLocalizationResult
end