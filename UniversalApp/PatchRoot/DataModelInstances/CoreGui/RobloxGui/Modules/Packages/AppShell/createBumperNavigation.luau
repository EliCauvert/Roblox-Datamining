local SignalsModule = require(script:FindFirstAncestor("AppShell").Parent.Signals)
local NavigationAnalyticsModule = require(script.Parent.NavigationAnalytics)
local config = {
	next = "GamepadBumperNavBindingTabForward",
	previous = "GamepadBumperNavBindingTabBackward"
}

return function(p1)
	-- upvalues: SignalsModule (copy), NavigationAnalyticsModule (copy), config (copy)
	local Shell = p1.shell
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: p1 (copy)
		return p1.navBarVisible(p2) and (p1.navBarIsRail(p2) and (p1.inputMode(p2) == "Focus" and (not p1.textBoxFocused(p2) and not p1.usesSpatialLayout(p2))))
	end)
	
	local function _()
		-- upvalues: Shell (copy)
		local Screen = Shell.active(false).screen
		
		return if Screen then Screen.name else nil
	end
	
	local function neighbour(p2)
		-- upvalues: Shell (copy), p1 (copy)
		local Screen = Shell.active(false).screen
		local Name = if Screen then Screen.name else nil
		local VisibleTabsResult = p1.visibleTabs(false)
		
		for i, value in VisibleTabsResult do
			if value.route == Name then
				local NewI = (i - 1 + (if p2 == "next" then 1 else -1)) % #VisibleTabsResult + 1
				
				return VisibleTabsResult[NewI].route, NewI, #VisibleTabsResult
			end
		end
		return nil, nil, #VisibleTabsResult
	end
	
	local _ = function(p3, p4, p5)
		-- upvalues: NavigationAnalyticsModule (upval), config (upval)
		NavigationAnalyticsModule.logButtonClick(config[p3], p4, p5)
	end
	
	return {
		isEnabled = Computed,
		target = function(p3)
			-- upvalues: neighbour (copy)
			return (neighbour(p3))
		end,
		press = function(p3): boolean
			-- upvalues: Computed (copy), Shell (copy), neighbour (copy), p1 (copy), NavigationAnalyticsModule (upval), config (upval)
			if not Computed(false) then
				return false
			end
			local Screen = Shell.active(false).screen
			local Name = if Screen then Screen.name else nil
			local NeighbourResult, NeighbourResult2, NeighbourResult3 = neighbour(p3)
			
			if NeighbourResult == nil or Name == nil then
				return false
			end
			local SidePanel = p1.sidePanel
			local IsEnabled = SidePanel ~= nil and SidePanel.isEnabled()
			
			if SidePanel and IsEnabled and p3 == "previous" and NeighbourResult2 == NeighbourResult3 then
				SidePanel.open()
				NavigationAnalyticsModule.logButtonClick(config[p3], SidePanel.buttonName, Name)
				
				return true
			end
			Shell.commands.navigate(NeighbourResult)
			NavigationAnalyticsModule.logButtonClick(config[p3], NeighbourResult, Name)
			
			if SidePanel and IsEnabled and p3 == "next" and NeighbourResult2 == 1 then
				SidePanel.open()
			end
			return true
		end
	}
end