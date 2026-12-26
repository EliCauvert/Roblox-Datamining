-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local LocalizationService = game:GetService("LocalizationService")
local LocalizationModule = require(script:FindFirstAncestor("Reactions").Parent.Localization)

return function(p1)
	-- upvalues: LocalizationModule (copy), LocalizationService (copy)
	return LocalizationModule.abbreviateCount(p1, LocalizationService.RobloxLocaleId)
end