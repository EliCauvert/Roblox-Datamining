-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local ScreensModule = require(AvatarWorkshop.Navigation.Screens)
local TelemetryModule = require(AvatarWorkshop.Constants.Telemetry)
local GetAvatarStateStoreModule = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local SendCounterModule = require(AvatarWorkshop.Telemetry.sendCounter)

return function(Current)
	-- upvalues: UseSignalStateFunction (copy), GetAvatarStateStoreModule (copy), ReactModule (copy), SendCounterModule (copy), TelemetryModule (copy), ScreensModule (copy)
	local UseSignalStateResult = UseSignalStateFunction(GetAvatarStateStoreModule)
	local UseRefResult = ReactModule.useRef(Current)
	local UseRefResult1 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: SendCounterModule (upval), TelemetryModule (upval), UseRefResult (copy), ScreensModule (upval), UseSignalStateResult (copy)
		SendCounterModule(TelemetryModule.Counters.Opened)
		
		return function()
			-- upvalues: SendCounterModule (upval), TelemetryModule (upval), UseRefResult (upval), ScreensModule (upval), UseSignalStateResult (upval)
			SendCounterModule(TelemetryModule.Counters.Closed, {
				view = if UseRefResult.current == ScreensModule.Workshop.Customize then TelemetryModule.Views.Customize else TelemetryModule.Views.YourAvatars,
				hasUnsavedChanges = tostring(UseSignalStateResult.getHasChanges(false))
			})
		end
	end, { UseSignalStateResult })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), Current (copy), ScreensModule (upval), UseRefResult1 (copy), SendCounterModule (upval), TelemetryModule (upval)
		UseRefResult.current = Current
		
		if Current == ScreensModule.Workshop.Customize and not UseRefResult1.current then
			UseRefResult1.current = true
			SendCounterModule(TelemetryModule.Counters.ReachedCustomize)
		end
	end, { Current })
end