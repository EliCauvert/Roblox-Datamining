-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("Ads").Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local IconWithTooltip = require(Parent.AppBlox).IconWithTooltip

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), ReactModule (copy), IconWithTooltip (copy), CryoModule (copy)
	return ReactModule.createElement(IconWithTooltip, CryoModule.Dictionary.join(p1, {
		triggerPointName = "SponsoredTooltip",
		hoverText = UseLocalizationFunction({
			SponsoredDisclosure = "CoreScripts.Ads.Label.SponsoredAdsDisclosureStatic"
		}).SponsoredDisclosure
	}))
end