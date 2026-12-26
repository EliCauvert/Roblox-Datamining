-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local LocalizationService = game:GetService("LocalizationService")
local Parent = script.Parent.Parent

return function(p1)
	-- upvalues: Parent (copy), LocalizationService (copy)
	return require(Parent.InExperienceLocales).Localization.new(LocalizationService.RobloxLocaleId):Format(p1)
end