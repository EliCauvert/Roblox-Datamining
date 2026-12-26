-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent
local _ = game:GetService("Players")
local _ = require(Parent.Actions.ErrorOccurred)
local _ = require(Parent.Actions.SetPromptState)
local UpsellFlowModule = require(Parent.Enums.UpsellFlow)
local _ = require(Parent.Enums.PromptState)
local _ = require(Parent.Enums.PurchaseError)
local HideWindowModule = require(Parent.Thunks.hideWindow)
local GetUpsellFlowModule = require(Parent.NativeUpsell.getUpsellFlow)
local AnalyticsModule = require(Parent.Services.Analytics)
local ExternalSettingsModule = require(Parent.Services.ExternalSettings)
local NetworkModule = require(Parent.Services.Network)
local PlatformInterfaceModule = require(Parent.Services.PlatformInterface)
local ThunkModule = require(Parent.Thunk)
local _ = require(Parent.Promise)
local List = {
	AnalyticsModule,
	ExternalSettingsModule,
	NetworkModule,
	PlatformInterfaceModule
}

return function(p1)
	-- upvalues: ThunkModule (copy), List (copy), AnalyticsModule (copy), ExternalSettingsModule (copy), PlatformInterfaceModule (copy), GetUpsellFlowModule (copy), UpsellFlowModule (copy), HideWindowModule (copy)
	return ThunkModule.new(script.Name, List, function(p2, p3)
		-- upvalues: AnalyticsModule (upval), ExternalSettingsModule (upval), PlatformInterfaceModule (upval), GetUpsellFlowModule (upval), UpsellFlowModule (upval), p1 (copy), HideWindowModule (upval)
		local v1 = p3[AnalyticsModule]
		local v2 = p3[ExternalSettingsModule]
		local v3 = p3[PlatformInterfaceModule]
		local State = p2:getState()
		
		if GetUpsellFlowModule(v2.getPlatform()) == UpsellFlowModule.Web then
			v1.signalTwoSVSettingsErrorConfirmed(State.productInfo.productId, State.requestType)
			
			if p1 then
				v3.openSecuritySettings(p1)
			else
				v3.openSecuritySettings()
			end
		end
		p2:dispatch(HideWindowModule())
	end)
end