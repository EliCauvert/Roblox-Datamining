-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("AppBlox").Parent
local InputHandlersModule = require(Parent.InputHandlers)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local ReactModule = require(Parent.React)
local Map = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

return function(p1, Callback)
	-- upvalues: ReactModule (copy), InputHandlersModule (copy), ReactFocusNavigationModule (copy), Map (copy), FocusNavigationEventNameEnum (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: InputHandlersModule (upval), Callback (copy)
		return InputHandlersModule.onRelease(function(p2)
			-- upvalues: Callback (upval)
			if Callback then
				Callback()
				p2:cancel()
			end
		end)
	end, { Callback })
	
	return (ReactFocusNavigationModule.useEventHandler(FocusNavigationEventNameEnum.NavigateBack, UseMemoResult, nil, (ReactFocusNavigationModule.useEventMap(Map, p1))))
end