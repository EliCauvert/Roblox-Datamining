-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local CampaignLocalizationsModule = require(RobloxSubscriptionPurchaseApp.Store.CampaignLocalizations)
local FFlagSubscriptionSheetCampaignLocalizations = require(Parent.SharedFlags).FFlagSubscriptionSheetCampaignLocalizations
local Map = {
	["Feature.RobloxSubscription.Heading.TTGrant"] = "Lorem ipsum dolor sit amet",
	["Feature.RobloxSubscription.Description.TTGrant"] = "Consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore.",
	["Feature.RobloxSubscription.Action.TTClaim"] = "Lorem ipsum",
	["Feature.RobloxSubscription.Label.TTBenefitCustomize"] = "Lorem ipsum dolor",
	["Feature.RobloxSubscription.Label.TTBenefitDiscount"] = "Sit amet consectetur",
	["Feature.RobloxSubscription.Label.TTBenefitPrivateServer"] = "Adipiscing elit sed",
	["Feature.RobloxSubscription.Label.TTBenefitRobux"] = "Eiusmod tempor incididunt"
}
local T = {}

return function(p1)
	-- upvalues: FFlagSubscriptionSheetCampaignLocalizations (copy), SignalsReactModule (copy), CampaignLocalizationsModule (copy), T (copy), ReactModule (copy), Map (copy)
	local UseSignalStateResult = if FFlagSubscriptionSheetCampaignLocalizations then SignalsReactModule.useSignalState(CampaignLocalizationsModule.getCampaignLocalizations) else T
	
	return ReactModule.useMemo(function()
		-- upvalues: p1 (copy), UseSignalStateResult (copy), FFlagSubscriptionSheetCampaignLocalizations (upval), Map (upval)
		local T = {}
		
		for i, Value in p1 do
			local UseSignalStateResultEntry = UseSignalStateResult[Value]
			
			if FFlagSubscriptionSheetCampaignLocalizations and UseSignalStateResultEntry then
				T[i] = UseSignalStateResultEntry
			else
				T[i] = Map[Value] or Value
			end
		end
		return T
	end, { p1, UseSignalStateResult })
end