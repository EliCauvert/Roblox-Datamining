-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("AdPlayer").Parent
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Text = FoundationModule.Text
local Config = {
	eligibleDisclaimer = "CoreScripts.Ads.Label.RewardedVideoEligibleDisclaimer",
	ineligibleDisclaimer = "CoreScripts.Ads.Label.RewardedVideoIneligibleDisclaimer"
}

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), UseTokensFunction (copy), ReactModule (copy), Text (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	
	return ReactModule.createElement(Text, {
		tag = "bg-over-media-0 padding-medium radius-medium auto-xy text-body-large anchor-top-center",
		Position = UDim2.new(0.5, 0, 0, UseTokensFunction().Gap.XLarge),
		Text = if p1.isEligible then UseLocalizationResult.eligibleDisclaimer else UseLocalizationResult.ineligibleDisclaimer
	})
end