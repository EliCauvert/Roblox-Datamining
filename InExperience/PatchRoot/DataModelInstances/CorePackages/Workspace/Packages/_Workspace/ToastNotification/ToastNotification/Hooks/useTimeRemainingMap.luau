-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent
local DependenciesModule = require(Parent.dependencies)
local Utils = Parent.utils
local _ = require(Parent.type)
local ToastNotificationHelperModule = require(Utils.toastNotificationHelper)
local GetNearestWholeNumberFunction = ToastNotificationHelperModule.getNearestWholeNumber
local CalculateTimeRemainingFunction = ToastNotificationHelperModule.calculateTimeRemaining
local LuauPolyfill = DependenciesModule.LuauPolyfill
local React = DependenciesModule.React
local ClearIntervalFunction = LuauPolyfill.clearInterval
local SetIntervalFunction = LuauPolyfill.setInterval

return function(List, p1)
	-- upvalues: React (copy), GetNearestWholeNumberFunction (copy), CalculateTimeRemainingFunction (copy), SetIntervalFunction (copy), ClearIntervalFunction (copy)
	local _, UseStateResult2 = React.useState(0)
	local Largests = {}
	local Flag = true
	
	for i, Value in pairs(List) do
		local NearestWholeNumber: number = GetNearestWholeNumberFunction(CalculateTimeRemainingFunction(Value, p1.notificationReceivedTimestampMs, p1.displayTimestampMs) / 1000)
		
		if NearestWholeNumber > 0 then
			Flag = false
		end
		Largests[i] = math.max(0, NearestWholeNumber)
	end
	React.useEffect(function()
		-- upvalues: Flag (ref), SetIntervalFunction (upval), UseStateResult2 (copy), ClearIntervalFunction (upval)
		local SetIntervalResult = if Flag then nil else SetIntervalFunction(function()
			-- upvalues: UseStateResult2 (upval)
			UseStateResult2(os.clock())
		end, 100)
		
		return function()
			-- upvalues: SetIntervalResult (ref), ClearIntervalFunction (upval)
			if SetIntervalResult then
				ClearIntervalFunction(SetIntervalResult)
			end
		end
	end, { Flag, UseStateResult2 })
	
	return Largests
end