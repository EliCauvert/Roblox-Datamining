-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Localization = require(script.Parent.Parent.InExperienceLocales).Localization
local NewLocalization = Localization.new(game:GetService("LocalizationService").RobloxLocaleId)

return {
	FormatByKey = function(_, p1, p2)
		-- upvalues: NewLocalization (copy)
		return NewLocalization:Format(p1, p2)
	end,
	FormatByKeyForLocale = function(_, p1, p2, p3)
		-- upvalues: Localization (copy)
		return Localization.new(p2):Format(p1, p3)
	end
}