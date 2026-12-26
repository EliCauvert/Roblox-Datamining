-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("GameCollections").Parent
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local InputHandlersModule = require(Parent.InputHandlers)
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local Map = {
	[Enum.KeyCode.ButtonX] = FocusNavigationEventNameEnum.SeeAll,
	[Enum.KeyCode.ButtonA] = FocusNavigationEventNameEnum.HoldToPlay
}

local function useControllerBarFocusNavigationBindings(OnSeeAll, Handler)
	-- upvalues: ReactModule (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), ReactFocusNavigationModule (copy), Map (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FocusNavigationEventNameEnum (upval), OnSeeAll (copy), InputHandlersModule (upval), Handler (copy)
		return {
			[FocusNavigationEventNameEnum.SeeAll] = if OnSeeAll then { handler = InputHandlersModule.onRelease(OnSeeAll) } else nil,
			[FocusNavigationEventNameEnum.HoldToPlay] = if Handler then { handler = Handler } else nil
		}
	end, { OnSeeAll, Handler })
	
	return ReactFocusNavigationModule.useEventHandlerMap(UseMemoResult, (ReactFocusNavigationModule.useEventMap(Map)))
end

return {
	useControllerBarFocusNavigationBindings = useControllerBarFocusNavigationBindings,
	OnSeeAllControllerBarNavigateWrapper = function(p1)
		-- upvalues: useControllerBarFocusNavigationBindings (copy), ReactModule (copy)
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			ref = useControllerBarFocusNavigationBindings(p1.onSeeAll),
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}, p1.children)
	end
}