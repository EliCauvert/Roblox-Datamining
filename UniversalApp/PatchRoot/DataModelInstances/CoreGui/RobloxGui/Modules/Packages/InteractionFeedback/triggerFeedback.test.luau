local InteractionFeedback = script:FindFirstAncestor("InteractionFeedback")
local Parent = InteractionFeedback.Parent
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local FnResult = Jest.fn()
local config = {
	playSound = FnResult,
	stopSound = function() end,
	destroy = function() end
}
local FnResult1 = Jest.fn()
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: FnResult1 (copy)
	return FnResult1
end)
local List = {}
Jest.mock(InteractionFeedback.hapticEffect, function()
	-- upvalues: Jest (copy), List (copy)
	return {
		create = function(Type)
			-- upvalues: Jest (upval), List (upval)
			local config = { Type = Type, Play = Jest.fn(), Destroy = Jest.fn() }
			table.insert(List, config)
			
			return config
		end
	}
end)
local CreateInteractionFeedbackModule = require(InteractionFeedback.createInteractionFeedback)
local InteractionFeedbackTelemetryModule = require(script.Parent.Generated.InteractionFeedbackTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
ItFunction("plays the configured sound and haptic for the last input and sends hapticTriggerAttempt", function()
	-- upvalues: Callback (copy), List (copy), CreateFakeInputStoreModule (copy), FnResult1 (copy), CreateInteractionFeedbackModule (copy), config (copy), ExpectFunction (copy), FnResult (copy), InteractionFeedbackTelemetryModule (copy)
	local CallbackResult = Callback()
	table.clear(List)
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setLastInput("Touch")
	FnResult1.mockReturnValue(FakeInputStoreModule)
	local InteractionFeedbackModule = CreateInteractionFeedbackModule({
		spatial = {},
		touch = {
			TileLongPress = {
				Press = {
					Sound = "AppSelect",
					Haptic = Enum.HapticEffectType.UIClick
				}
			}
		},
		directional = {},
		pointer = {}
	}, config)
	InteractionFeedbackModule.triggerFeedback("TileLongPress", "Release", "Home")
	ExpectFunction(#List).toBe(0)
	ExpectFunction(FnResult).never.toHaveBeenCalled()
	InteractionFeedbackModule.triggerFeedback("TileLongPress", "Press", "Home", { universeId = "1" })
	ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	ExpectFunction(FnResult).toHaveBeenCalledWith("AppSelect")
	ExpectFunction(#List).toBe(1)
	ExpectFunction(List[1].Type).toBe(Enum.HapticEffectType.UIClick)
	ExpectFunction(List[1].Radius).toBe(100)
	ExpectFunction(List[1].Play).toHaveBeenCalledTimes(1)
	local HapticStrength: number = UserSettings():GetService("UserGameSettings").HapticStrength
	local List1 = {}
	
	for _, call in CallbackResult.calls do
		if call.hostInterface == "analytics" and call.method == "logEvent" then
			table.insert(List1, call.arguments)
		end
	end
	ExpectFunction(#List1).toBe(1)
	ExpectFunction(List1[1][1].eventName).toBe(InteractionFeedbackTelemetryModule.eventNames.hapticTriggerAttempt)
	ExpectFunction(List1[1][2].eventContext).toBe("Home")
	ExpectFunction(List1[1][2].customFields).toEqual({
		hapticType = "UIClick",
		contextKey = "TileLongPress",
		interactionType = "Press",
		universeId = "1",
		hapticEnabledByUser = HapticStrength > 0,
		hapticStrength = HapticStrength
	})
	InteractionFeedbackModule.destroy()
	ExpectFunction(List[1].Destroy).toHaveBeenCalledTimes(1)
end)