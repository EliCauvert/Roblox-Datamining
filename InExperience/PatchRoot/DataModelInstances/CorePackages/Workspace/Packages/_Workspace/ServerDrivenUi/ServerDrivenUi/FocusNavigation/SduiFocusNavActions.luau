-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local _ = require(Parent.SduiCoreSystem)

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), GuiService (copy), ReactFocusNavigationModule (copy)
	local Keys = p1.focusNavActions.keys
	local Events = p1.focusNavActions.events
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), GuiService (upval)
		return if p1.guiObject then p1.guiObject else GuiService.SelectedCoreObject
	end, { p1.guiObject })
	local UseEventHandlerMapResult = ReactFocusNavigationModule.useEventHandlerMap(Events, (ReactFocusNavigationModule.useEventMap(Keys)))
	ReactModule.useEffect(function()
		-- upvalues: UseEventHandlerMapResult (copy), UseMemoResult (copy)
		if UseEventHandlerMapResult then
			UseEventHandlerMapResult(UseMemoResult)
		end
		return function()
			-- upvalues: UseEventHandlerMapResult (upval)
			UseEventHandlerMapResult(nil)
		end
	end, { UseEventHandlerMapResult, UseMemoResult })
	
	return nil
end)