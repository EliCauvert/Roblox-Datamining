-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local SurfaceNameModule = require(RobloxSubscriptionPurchaseApp.Enums.SurfaceName)
local RobloxSubscriptionStoreModule = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local _ = require(RobloxSubscriptionPurchaseApp.types)
local _ = require(RobloxSubscriptionPurchaseApp.Enums.ErrorReason)
local FFlagEnablePlusReferralTelemetryModule = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnablePlusReferralTelemetry)
local FFlagEnablePlusReferralEntrypointTelemetry = require(Parent.SharedFlags).FFlagEnablePlusReferralEntrypointTelemetry

function logRobloxSubscriptionUpsellCounter(p1)
	-- upvalues: RobloxSubscriptionStoreModule (copy), SurfaceNameModule (copy), FFlagEnablePlusReferralTelemetryModule (copy), FFlagEnablePlusReferralEntrypointTelemetry (copy), LoggingProtocolModule (copy)
	local GetResult = RobloxSubscriptionStoreModule.get()
	local EntryContext = GetResult.getEntryContext()
	local ErrorReason = GetResult.getErrorReason()
	local SurfaceName = if EntryContext then EntryContext.surfaceName else SurfaceNameModule.Unspecified
	local ReferrerId = if FFlagEnablePlusReferralTelemetryModule then GetResult.getReferrerId() else nil
	local ReferrerId1 = if ReferrerId and ReferrerId > 0 then ReferrerId else nil
	LoggingProtocolModule.default:logRobloxTelemetryCounter(p1, 1, {
		surface = SurfaceName,
		errorReason = ErrorReason and tostring(ErrorReason) or nil,
		isReferral = if ReferrerId1 then "true" else nil,
		entrypoint = if FFlagEnablePlusReferralEntrypointTelemetry and EntryContext then EntryContext.entrypoint else nil
	})
end

return logRobloxSubscriptionUpsellCounter