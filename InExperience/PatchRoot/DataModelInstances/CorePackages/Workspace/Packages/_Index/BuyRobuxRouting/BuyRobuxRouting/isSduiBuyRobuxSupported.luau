-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local BuyRobuxRouting = script:FindFirstAncestor("BuyRobuxRouting")
local SharedFlagsModule = require(BuyRobuxRouting.Parent.SharedFlags)
local EngineFeaturesModule = require(BuyRobuxRouting.EngineFeatures)

return function()
	-- upvalues: SharedFlagsModule (copy), EngineFeaturesModule (copy)
	return SharedFlagsModule.FFlagSduiBuyRobuxHydration and (EngineFeaturesModule.isRobloxSubscriptionReadSupported() and EngineFeaturesModule.isFirstTimePurchaseConsentStorageSupported())
end