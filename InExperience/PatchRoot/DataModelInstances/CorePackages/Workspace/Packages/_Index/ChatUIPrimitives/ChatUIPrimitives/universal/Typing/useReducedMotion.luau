local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SignalsReactModule = require(Parent.SignalsReact)
local UseEventConnectionFunction = require(Parent.ReactUtils).useEventConnection
local DebugModule = require(script.Parent.Debug)

return function()
	-- upvalues: SignalsReactModule (copy), DebugModule (copy), FoundationModule (copy), ReactModule (copy), UserGameSettings (copy), UseEventConnectionFunction (copy)
	local ReducedMotion = SignalsReactModule.useSignalState(DebugModule.getSettings).reducedMotion
	local ReducedMotion1 = FoundationModule.Hooks.usePreferences().reducedMotion
	local UseStateResult, UseStateResult2 = ReactModule.useState(UserGameSettings.ReducedMotion)
	UseEventConnectionFunction(UserGameSettings:GetPropertyChangedSignal("ReducedMotion"), function()
		-- upvalues: UseStateResult2 (copy), UserGameSettings (upval)
		UseStateResult2(UserGameSettings.ReducedMotion)
	end, {})
	
	return if ReducedMotion == nil then ReducedMotion1 or UseStateResult else ReducedMotion
end