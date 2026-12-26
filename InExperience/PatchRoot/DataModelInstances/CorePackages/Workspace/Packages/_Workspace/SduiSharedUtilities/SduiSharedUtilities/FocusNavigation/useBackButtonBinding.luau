-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local UseOnNavigateBackFunction = require(script.Parent.NavigateBackBindings).useOnNavigateBack
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local Map = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

return function(p1)
	-- upvalues: ReactModule (copy), ReactFocusNavigationModule (copy), Map (copy), UseOnNavigateBackFunction (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseOnNavigateBackResult = UseOnNavigateBackFunction(p1, (ReactFocusNavigationModule.useEventMap(Map)))
	ReactModule.useEffect(function()
		-- upvalues: UseOnNavigateBackResult (copy), UseStateResult (copy)
		if UseOnNavigateBackResult then
			UseOnNavigateBackResult(UseStateResult)
		end
	end, { UseOnNavigateBackResult, UseStateResult })
	
	return UseStateResult2
end