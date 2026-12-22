local GetFocusManagerFunction = require(script:FindFirstAncestor("InExperienceRoot").Parent.AppFocus.createFocusManager).getFocusManager

return function(p1)
	-- upvalues: GetFocusManagerFunction (copy)
	local OpenRoseSheetFunction = p1.openRoseSheet
	
	return {
		hasBumpers = false,
		createRegistry = p1.createRegistry,
		createNavigationStructure = p1.createNavigationStructure,
		shell = { startup = nil, shouldOpenPagesInWindows = true },
		chrome = { hasNavBar = false },
		onBackUnconsumed = function()
			-- upvalues: OpenRoseSheetFunction (copy)
			return OpenRoseSheetFunction("Back")
		end,
		startServices = function()
			-- upvalues: GetFocusManagerFunction (upval), OpenRoseSheetFunction (copy)
			return GetFocusManagerFunction().shortcuts.register({
				id = "rose.open",
				label = "CoreScripts.TopBar.Menu",
				action = "OpenMenu",
				activate = function()
					-- upvalues: OpenRoseSheetFunction (upval)
					return OpenRoseSheetFunction("GamepadR2")
				end
			})
		end
	}
end