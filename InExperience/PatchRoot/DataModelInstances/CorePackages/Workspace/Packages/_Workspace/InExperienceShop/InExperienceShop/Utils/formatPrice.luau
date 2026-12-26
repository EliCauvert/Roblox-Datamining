-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local LocalizationService = game:GetService("LocalizationService")
local NumberLocalization = require(script:FindFirstAncestor("InExperienceShop").Parent.Localization).NumberLocalization

return function(p1)
	-- upvalues: NumberLocalization (copy), LocalizationService (copy)
	return NumberLocalization.localize(string.format("%.0f", p1 or 0), LocalizationService.RobloxLocaleId)
end