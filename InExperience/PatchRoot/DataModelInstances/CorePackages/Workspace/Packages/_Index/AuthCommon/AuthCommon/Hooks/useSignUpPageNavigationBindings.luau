-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local InputHandlersModule = require(Parent.InputHandlers)
local FFlagEnableConfirmSignifierOnSignUpPage = require(Parent.SharedFlags).FFlagEnableConfirmSignifierOnSignUpPage
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local Map = {
	[Enum.KeyCode.ButtonA] = FocusNavigationEventNameEnum.Confirm,
	[Enum.KeyCode.Return] = FocusNavigationEventNameEnum.Confirm,
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

return function(Callback)
	-- upvalues: ReactModule (copy), FFlagEnableConfirmSignifierOnSignUpPage (copy), ReactFocusNavigationModule (copy), Map (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy)
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: Callback (copy)
		p1:cancel()
		
		if p1.eventData and p1.eventData.KeyCode == Enum.KeyCode.None then return end
		if Callback then
			Callback()
		end
	end, if Callback then { Callback } else {})
	
	if FFlagEnableConfirmSignifierOnSignUpPage then
		local UseEventMapResult = ReactFocusNavigationModule.useEventMap(Map)
		
		return ReactFocusNavigationModule.useEventHandlerMap(ReactModule.useMemo(function()
			-- upvalues: FocusNavigationEventNameEnum (upval), UseResult (copy), InputHandlersModule (upval)
			return {
				[FocusNavigationEventNameEnum.NavigateBack] = { handler = UseResult },
				[FocusNavigationEventNameEnum.Confirm] = {
					handler = InputHandlersModule.onRelease(function() end)
				}
			}
		end, {}), UseEventMapResult)
	else
		return (ReactFocusNavigationModule.useEventHandler(FocusNavigationEventNameEnum.NavigateBack, UseResult))
	end
end