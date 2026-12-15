local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local LocalizationModule = require(AvatarWorkshop.Parent.Localization)
local AvatarCompatibilityStateModule = require(AvatarWorkshop.Enums.AvatarCompatibilityState)
local UseAvatarCompatibilityModule = require(AvatarWorkshop.Hooks.useAvatarCompatibility)
local UseViewCompatibilityDetailsModule = require(AvatarWorkshop.Hooks.useViewCompatibilityDetails)
local _ = require(script.Parent.CompatibilityHelperTextView)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization

return function(p1)
	-- upvalues: UseAvatarCompatibilityModule (copy), UseViewCompatibilityDetailsModule (copy), UseLocalizationFunction (copy), AvatarCompatibilityStateModule (copy)
	local UseAvatarCompatibilityModuleResult = UseAvatarCompatibilityModule(p1)
	local UseViewCompatibilityDetailsModuleResult = UseViewCompatibilityDetailsModule()
	local UseLocalizationResult = UseLocalizationFunction({
		cannotShowParts = "Feature.AvatarWorkshop.Message.CannotShowAvatarParts",
		mayLookDifferent = "Feature.AvatarWorkshop.Message.AvatarMayLookDifferent"
	})
	local State = UseAvatarCompatibilityModuleResult.state
	local CannotShowParts = if State == AvatarCompatibilityStateModule.Modified then UseLocalizationResult.cannotShowParts elseif State == AvatarCompatibilityStateModule.Unpredictable then UseLocalizationResult.mayLookDifferent else nil
	
	return if CannotShowParts == nil then nil else {
		message = CannotShowParts,
		onViewDetails = UseViewCompatibilityDetailsModuleResult
	}
end