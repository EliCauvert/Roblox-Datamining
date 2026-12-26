-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("IdentityVerification").Parent
local Localization = require(Parent.RobloxAppLocales).Localization
local _ = require(Parent.UniversalFeatureRestrictions)

return function()
	-- upvalues: Localization (copy), LocalizationService (copy)
	local NewLocalization = Localization.new(LocalizationService.RobloxLocaleId)
	
	return {
		titleOverride = NewLocalization:Format("Feature.UniversalFeatureRestrictions.AbuseVector.AgeVerification.DialogTitle.Suspended"),
		bodyOverride = NewLocalization:Format("Feature.UniversalFeatureRestrictions.AbuseVector.AgeVerification.DialogBody.Suspended")
	}
end