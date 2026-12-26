-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local Default = require(Parent.LoggingProtocol).default
local BulkPurchaseMissingPurchaseOptionsCounter = require(Parent.AvatarExperienceAnalytics).Events.BulkPurchaseMissingPurchaseOptionsCounter

local function reportMissingPurchaseOptions(List)
	-- upvalues: Default (copy), BulkPurchaseMissingPurchaseOptionsCounter (copy)
	for _, Value in List do
		local PurchaseOptions = Value.purchaseOptions
		
		if PurchaseOptions == nil or #PurchaseOptions == 0 then
			Default:logRobloxTelemetryCounter(BulkPurchaseMissingPurchaseOptionsCounter, 1, {})
			break
		end
	end
end

return function(p1)
	-- upvalues: reportMissingPurchaseOptions (copy)
	if p1 ~= nil then
		reportMissingPurchaseOptions(p1)
	end
end