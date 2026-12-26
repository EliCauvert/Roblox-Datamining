-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local NumberLocalization = require(CorePackages.Workspace.Packages.Localization).NumberLocalization
local RoundingBehaviour = require(CorePackages.Workspace.Packages.Localization).RoundingBehaviour

return function(p1)
	-- upvalues: NumberLocalization (copy), LocalizationService (copy), RoundingBehaviour (copy)
	if p1 == nil then
		return "-"
	elseif type(p1) ~= "number" then
		return (tostring(p1))
	elseif tostring(p1):len() >= 7 then
		return NumberLocalization.abbreviate(p1, LocalizationService.RobloxLocaleId, RoundingBehaviour.Truncate)
	else
		return NumberLocalization.localize(p1, LocalizationService.RobloxLocaleId)
	end
end