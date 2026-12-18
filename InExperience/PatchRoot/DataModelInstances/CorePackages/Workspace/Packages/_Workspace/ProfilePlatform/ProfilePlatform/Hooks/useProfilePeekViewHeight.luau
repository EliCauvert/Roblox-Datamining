local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local UseTokensFunction = require(Parent.Foundation).Hooks.useTokens
local ConstantsModule = require(ProfilePlatform.Common.Constants)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local UseAboutSectionHeightModule = require(ProfilePlatform.Hooks.useAboutSectionHeight)
local UseProfileJsonComponentModule = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local UseDynamicSizeMarginModule = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local UseCurrentlyPlayingSectionHeightModule = require(ProfilePlatform.Hooks.useCurrentlyPlayingSectionHeight)

return function(p1, p2)
	-- upvalues: UseTokensFunction (copy), UseDynamicSizeMarginModule (copy), UseProfileJsonComponentModule (copy), EnumsModule (copy), ReactModule (copy), UseAboutSectionHeightModule (copy), UseCurrentlyPlayingSectionHeightModule (copy), ConstantsModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseDynamicSizeMarginModuleResult, _ = UseDynamicSizeMarginModule()
	local UseProfileJsonComponentModuleResult = UseProfileJsonComponentModule(EnumsModule.Components.About)
	local UseAboutSectionHeightModuleResult, _ = UseAboutSectionHeightModule(ReactModule.useMemo(function()
		-- upvalues: UseProfileJsonComponentModuleResult (copy)
		return UseProfileJsonComponentModuleResult.description
	end, {
		UseProfileJsonComponentModuleResult,
		UseProfileJsonComponentModuleResult.description
	}), p1, UseDynamicSizeMarginModuleResult)
	local UseCurrentlyPlayingSectionHeightModuleResult = nil
	UseCurrentlyPlayingSectionHeightModuleResult = UseCurrentlyPlayingSectionHeightModule((UseProfileJsonComponentModule(EnumsModule.Components.CurrentlyPlaying)))
	
	return (ReactModule.useMemo(function(): number
		-- upvalues: ConstantsModule (upval), UseTokensResult (copy), p2 (copy), UseAboutSectionHeightModuleResult (copy), UseCurrentlyPlayingSectionHeightModuleResult (ref), p1 (copy)
		return p1 * 0.75 + (ConstantsModule.AVATAR_HEADSHOT_HEIGHT / 2 + UseTokensResult.Gap.Large) + (if p2 then ConstantsModule.CONTEXTUAL_INFORMATION_HEIGHT + UseTokensResult.Gap.XXLarge else 0) + ConstantsModule.SOCIAL_ROW_HEIGHT + UseAboutSectionHeightModuleResult + ConstantsModule.CTA_BUTTON_HEIGHT + ((if UseAboutSectionHeightModuleResult == 0 then 0 else UseTokensResult.Gap.XXLarge) + 10 + (if UseCurrentlyPlayingSectionHeightModuleResult == 0 then 0 else UseTokensResult.Gap.XXLarge)) + UseCurrentlyPlayingSectionHeightModuleResult
	end, {
		p1,
		p2,
		UseAboutSectionHeightModuleResult,
		UseCurrentlyPlayingSectionHeightModuleResult or 0
	}))
end