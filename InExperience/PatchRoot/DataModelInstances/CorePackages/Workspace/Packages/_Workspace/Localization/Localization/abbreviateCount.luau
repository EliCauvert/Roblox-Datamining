-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local NumberLocalizationModule = require(script.Parent.NumberLocalization)

return function(p1, p2)
	-- upvalues: NumberLocalizationModule (copy)
	return NumberLocalizationModule.abbreviate(p1, p2)
end