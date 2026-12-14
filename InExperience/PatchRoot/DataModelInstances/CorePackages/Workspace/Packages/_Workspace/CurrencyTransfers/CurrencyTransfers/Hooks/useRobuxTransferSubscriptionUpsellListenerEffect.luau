local MarketplaceService = game:GetService("MarketplaceService")
local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local ReactModule = require(Parent.React)
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local SharedFlagsModule = require(Parent.SharedFlags)
local CurrencyTransferTelemetryModule = require(CurrencyTransfers.Events.CurrencyTransferTelemetry)
local FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule = require(CurrencyTransfers.Flags.FFlagEnableRobuxTransferSubscriptionUpsellV2Listener)
local TransferOriginationModule = require(CurrencyTransfers.Enums.TransferOrigination)

return function(Callback)
	-- upvalues: ReactModule (copy), SharedFlagsModule (copy), MarketplaceService (copy), LoggingProtocolModule (copy), CurrencyTransferTelemetryModule (copy), TransferOriginationModule (copy), FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule (copy)
	ReactModule.useEffect(function()
		-- upvalues: SharedFlagsModule (upval), MarketplaceService (upval), LoggingProtocolModule (upval), CurrencyTransferTelemetryModule (upval), TransferOriginationModule (upval), Callback (copy), FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule (upval)
		local PromptRobuxTransferSubscriptionUpsellRequestedConnection = if SharedFlagsModule.GetEngineFeatureEnablePromptRobuxTransferDedicatedUpsellEvent() then MarketplaceService.PromptRobuxTransferSubscriptionUpsellRequested:Connect(function()
			-- upvalues: LoggingProtocolModule (upval), CurrencyTransferTelemetryModule (upval), TransferOriginationModule (upval), Callback (upval)
			LoggingProtocolModule.default:logRobloxTelemetryCounter(CurrencyTransferTelemetryModule.CurrencyTransferEngineUpsellSignalReceivedCounter, 1, {
				transferOrigination = tostring(TransferOriginationModule.InExperience)
			})
			Callback(nil)
		end) else nil
		local Connection = nil
		
		if FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule then
			local Success, Result = pcall(function()
				-- upvalues: MarketplaceService (upval), LoggingProtocolModule (upval), CurrencyTransferTelemetryModule (upval), TransferOriginationModule (upval), Callback (upval)
				return MarketplaceService.PromptRobuxTransferSubscriptionUpsellRequestedV2:Connect(function(p1)
					-- upvalues: LoggingProtocolModule (upval), CurrencyTransferTelemetryModule (upval), TransferOriginationModule (upval), Callback (upval)
					LoggingProtocolModule.default:logRobloxTelemetryCounter(CurrencyTransferTelemetryModule.CurrencyTransferEngineUpsellSignalReceivedCounter, 1, {
						transferOrigination = tostring(TransferOriginationModule.InExperience)
					})
					Callback(p1)
				end)
			end)
			
			if Success then
				Connection = Result
			end
		end
		return function()
			-- upvalues: PromptRobuxTransferSubscriptionUpsellRequestedConnection (ref), FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule (upval), Connection (ref)
			if PromptRobuxTransferSubscriptionUpsellRequestedConnection then
				PromptRobuxTransferSubscriptionUpsellRequestedConnection:Disconnect()
				PromptRobuxTransferSubscriptionUpsellRequestedConnection = nil
			end
			if FFlagEnableRobuxTransferSubscriptionUpsellV2ListenerModule and Connection then
				Connection:Disconnect()
				Connection = nil
			end
		end
	end, { Callback })
end