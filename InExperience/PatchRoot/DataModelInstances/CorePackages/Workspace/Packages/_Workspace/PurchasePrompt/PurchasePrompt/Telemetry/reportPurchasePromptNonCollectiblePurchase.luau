-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("PurchasePrompt").Parent.LoggingProtocol)
local Data = {
	eventName = "PurchasePromptNonCollectiblePurchase",
	description = "Counts confirmed asset and bundle purchases sent to MarketplaceService:PerformPurchase without a collectible item id, so the engine buys them through the legacy economy endpoint.",
	links = "https://roblox.atlassian.net/browse/CLI-220689",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 2026, 10, 1 }
}
local T = {}

for _, EnumItem in Enum.AvatarAssetType:GetEnumItems() do
	T[EnumItem.Value] = true
end
return function(InfoType, p1)
	-- upvalues: T (copy), LoggingProtocolModule (copy), Data (copy)
	if InfoType == Enum.InfoType.Asset then
		if T[p1.assetTypeId] then
			LoggingProtocolModule.default:logRobloxTelemetryCounter(Data, 1, {
				infoType = "Asset",
				assetTypeId = tostring(p1.assetTypeId),
				productType = p1.productType or ""
			})
			
			return
		end
	elseif InfoType == Enum.InfoType.Bundle then
		LoggingProtocolModule.default:logRobloxTelemetryCounter(Data, 1, { infoType = "Bundle" })
	end
end