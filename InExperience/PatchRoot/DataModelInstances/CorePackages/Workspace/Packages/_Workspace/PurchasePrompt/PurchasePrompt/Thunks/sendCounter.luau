-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent
local CounterModule = require(Parent.Enums.Counter)
local PurchaseFlowModule = require(Parent.Enums.PurchaseFlow)
local PaymentPlatformModule = require(Parent.Enums.PaymentPlatform)
local AnalyticsModule = require(Parent.Services.Analytics)
local ExternalSettingsModule = require(Parent.Services.ExternalSettings)
local GetPaymentPlatformModule = require(Parent.Utils.getPaymentPlatform)
local GetCounterCombinationsModule = require(Parent.Utils.getCounterCombinations)
local SelectedRobuxPackageModule = require(Parent.Utils.SelectedRobuxPackage)
local ThunkModule = require(Parent.Thunk)
local List = { AnalyticsModule, ExternalSettingsModule }

return function(p1)
	-- upvalues: ThunkModule (copy), List (copy), AnalyticsModule (copy), ExternalSettingsModule (copy), CounterModule (copy), PurchaseFlowModule (copy), SelectedRobuxPackageModule (copy), GetPaymentPlatformModule (copy), PaymentPlatformModule (copy), GetCounterCombinationsModule (copy)
	return ThunkModule.new(script.Name, List, function(p2, p3)
		-- upvalues: AnalyticsModule (upval), ExternalSettingsModule (upval), CounterModule (upval), p1 (copy), PurchaseFlowModule (upval), SelectedRobuxPackageModule (upval), GetPaymentPlatformModule (upval), PaymentPlatformModule (upval), GetCounterCombinationsModule (upval)
		local v1 = p3[AnalyticsModule]
		local v2 = p3[ExternalSettingsModule]
		local RawValue = CounterModule.toRawValue(p1)
		local State = p2:getState()
		local PurchaseFlow = State.purchaseFlow
		
		for _, Value in GetCounterCombinationsModule("PurchasePrompt", RawValue, PaymentPlatformModule.toRawValue((GetPaymentPlatformModule((v2.getPlatform())))), if PurchaseFlow == nil then nil else PurchaseFlowModule.toRawValue(PurchaseFlow), (SelectedRobuxPackageModule.getRobuxPurchaseAmount(State))) do
			v1.sendCounter(Value)
		end
	end)
end