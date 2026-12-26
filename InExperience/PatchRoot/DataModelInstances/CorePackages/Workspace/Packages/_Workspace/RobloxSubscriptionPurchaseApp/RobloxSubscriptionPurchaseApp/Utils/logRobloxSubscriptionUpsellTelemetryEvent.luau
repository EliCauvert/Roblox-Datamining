-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local LoggingProtocolModule = require(RobloxSubscriptionPurchaseApp.Parent.LoggingProtocol)
local SurfaceNameModule = require(RobloxSubscriptionPurchaseApp.Enums.SurfaceName)
local RobloxSubscriptionStoreModule = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local _ = require(RobloxSubscriptionPurchaseApp.types)

function logRobloxSubscriptionUpsellTelemetryEvent(p1, List)
	-- upvalues: RobloxSubscriptionStoreModule (copy), SurfaceNameModule (copy), LoggingProtocolModule (copy)
	local EntryContext = RobloxSubscriptionStoreModule.get().getEntryContext()
	local Data = {
		surface = if EntryContext then EntryContext.surfaceName else SurfaceNameModule.Unspecified
	}
	
	if List then
		for i, Value in List do
			Data[i] = Value
		end
	end
	LoggingProtocolModule.default:logRobloxTelemetryEvent(p1, {}, Data)
end

return logRobloxSubscriptionUpsellTelemetryEvent