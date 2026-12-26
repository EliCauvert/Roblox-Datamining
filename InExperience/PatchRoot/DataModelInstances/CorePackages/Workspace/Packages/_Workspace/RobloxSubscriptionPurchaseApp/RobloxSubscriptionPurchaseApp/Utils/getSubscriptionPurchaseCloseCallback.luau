-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local ReadHasRobloxSubscriptionLuaEngineFeature = game:GetEngineFeature("ReadHasRobloxSubscriptionLua")
local EnablePromptSignalRobloxSubscriptionPurchaseFinishedEngineFeature = game:GetEngineFeature("EnablePromptSignalRobloxSubscriptionPurchaseFinished")

return function()
	-- upvalues: ReadHasRobloxSubscriptionLuaEngineFeature (copy), Players (copy), EnablePromptSignalRobloxSubscriptionPurchaseFinishedEngineFeature (copy), MarketplaceService (copy)
	local Enabled = false
	
	if ReadHasRobloxSubscriptionLuaEngineFeature then
		local Success, Result = pcall(function()
			-- upvalues: Players (upval)
			return Players.LocalPlayer.HasRobloxSubscription
		end)
		
		if Success then
			Success = Result == true
		end
		Enabled = Success
	end
	return if Enabled or not EnablePromptSignalRobloxSubscriptionPurchaseFinishedEngineFeature then nil else function()
		-- upvalues: MarketplaceService (upval)
		MarketplaceService:signalPromptRobloxSubscriptionPurchaseFinished(" ", true)
	end
end