local Parent = script:FindFirstAncestor("AppChrome").Parent
local NavigationAnalyticsModule = require(Parent.AppShell.NavigationAnalytics)
local SignalsModule = require(Parent.Signals)
local GetNavLabelModule = require(script.Parent.getNavLabel)

local function _(p1)
	return if p1 == nil or type(p1.value) ~= "number" then nil else p1.value
end

return function(p1)
	-- upvalues: Parent (copy), SignalsModule (copy), GetNavLabelModule (copy), NavigationAnalyticsModule (copy)
	local Chrome = p1.chrome
	local FocusFrames = p1.focusFrames
	local NavTelemetry = Chrome.navTelemetry
	local PressTabFunction = p1.shell.commands.pressTab
	local LocalizationStore = require(Parent.Localization.createLocalizationStore).getLocalizationStore()
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: LocalizationStore (copy), Chrome (copy), GetNavLabelModule (upval)
		LocalizationStore.getLocaleId(p2)
		local Items = {}
		local Route = nil
		
		for _, value in Chrome.navItems(p2) do
			local Badge = value.badge
			table.insert(Items, {
				id = value.route,
				text = GetNavLabelModule(value.labelKey, p2),
				icon = value.icon or "",
				badgeCount = if Badge == nil or type(Badge.value) ~= "number" then nil else Badge.value,
				isSecondary = value.isSecondary
			})
			
			if value.isSelected then
				Route = value.route
			end
		end
		return { items = Items, active = Route }
	end)
	local Computed1 = SignalsModule.createComputed(function(p3)
		-- upvalues: Computed (copy)
		return Computed(p3).items
	end)
	local Computed2 = SignalsModule.createComputed(function(p3)
		-- upvalues: Computed (copy)
		return Computed(p3).active
	end)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	p1.whileAttached(function(p3)
		-- upvalues: NavTelemetry (copy), Chrome (copy), FocusFrames (copy), Signal (copy)
		p3.effect(function(p4)
			-- upvalues: NavTelemetry (upval), Chrome (upval)
			NavTelemetry.placement(Chrome.navPlacement(p4))
		end)
		
		if FocusFrames ~= nil then
			local SetNavigationBarResult: (() -> ())? = nil
			
			local function release()
				-- upvalues: SetNavigationBarResult (ref)
				if SetNavigationBarResult ~= nil then
					SetNavigationBarResult()
					SetNavigationBarResult = nil
				end
			end
			
			p3.effect(function(p4)
				-- upvalues: SetNavigationBarResult (ref), Signal (upval), FocusFrames (copy)
				if SetNavigationBarResult ~= nil then
					SetNavigationBarResult()
					SetNavigationBarResult = nil
				end
				local SignalResult = Signal(p4)
				
				if SignalResult ~= nil then
					SetNavigationBarResult = FocusFrames.setNavigationBar(SignalResult)
				end
			end)
			p3.onDispose(release)
			
			return
		end
	end)
	
	return {
		items = Computed1,
		activeItemId = Computed2,
		visibilityChange = Chrome.navVisibilityChange,
		onActivated = function(p3)
			-- upvalues: Chrome (copy), PressTabFunction (copy), NavTelemetry (copy), NavigationAnalyticsModule (upval)
			local Text = tostring(p3)
			local Route = nil
			
			for _, value in Chrome.navItems(false) do
				if value.isSelected then
					Route = value.route
				end
			end
			PressTabFunction(Text)
			
			if Route ~= nil and Text ~= Route then
				NavTelemetry.switchTabStart(Route, Text)
			end
			if Route ~= nil then
				NavigationAnalyticsModule.logButtonClick("BottomBarButton", Text, Route)
			end
		end,
		onFrameRef = function(p4)
			-- upvalues: Signal2 (copy)
			Signal2(p4)
		end,
		onSelectionDrawn = function()
			-- upvalues: Computed2 (copy), NavTelemetry (copy)
			local ComputedResult = Computed2(false)
			
			if ComputedResult ~= nil then
				NavTelemetry.switchTabEnd(ComputedResult)
			end
		end,
		onVisibilityDrawn = function()
			-- upvalues: Chrome (copy), NavTelemetry (copy)
			local NavVisibilityChangeResult = Chrome.navVisibilityChange(false)
			
			if NavVisibilityChangeResult ~= nil then
				NavTelemetry.visibilityEnd(NavVisibilityChangeResult.visible)
			end
		end
	}
end