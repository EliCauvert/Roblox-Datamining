local Parent = script:FindFirstAncestor("Components").Parent
local Parent1 = Parent.Parent
local NavigationAnalyticsModule = require(Parent1.AppShell.NavigationAnalytics)
local GetRuntimeHostFunction = require(Parent1.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent1.Signals)
local AutocompleteFieldModule = require(Parent.AutocompleteField)
local SearchHeaderWidgetExperimentsModule = require(Parent.Generated.SearchHeaderWidgetExperiments)
local SearchAnalyticsModule = require(Parent.SearchAnalytics)

local function _(InitialSearchText)
	-- upvalues: GetRuntimeHostFunction (copy)
	GetRuntimeHostFunction().navigation.navigate("SearchLandingPage", {
		searchType = "Games",
		initialSearchText = InitialSearchText
	})
end

return function(p1)
	-- upvalues: SignalsModule (copy), GetRuntimeHostFunction (copy), AutocompleteFieldModule (copy), SearchAnalyticsModule (copy), SearchHeaderWidgetExperimentsModule (copy), NavigationAnalyticsModule (copy)
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: p1 (copy)
		return p1.inputs(p2).form(p2) == "inline"
	end)
	local SearchLandingPage = GetRuntimeHostFunction().navigation.isOnScreen("SearchLandingPage")
	local Signal, Signal2 = SignalsModule.createSignal("")
	p1.whileAttached(function(p2)
		-- upvalues: SearchLandingPage (copy), Signal2 (copy)
		p2.effect(function(p3)
			-- upvalues: SearchLandingPage (upval), Signal2 (upval)
			if not SearchLandingPage(p3) then
				Signal2("")
			end
		end)
	end)
	local Computed1 = SignalsModule.createComputed(function(p2)
		-- upvalues: SearchLandingPage (copy), Signal (copy)
		return if SearchLandingPage(p2) then Signal(p2) else ""
	end)
	local Games = AutocompleteFieldModule(SearchLandingPage, p1.scope.effect, "Games")
	
	return {
		isWide = Computed,
		text = Computed1,
		onTextChanged = function(p2)
			-- upvalues: Computed1 (copy), Signal2 (copy), Games (copy), SearchAnalyticsModule (upval)
			local ComputedResult = Computed1(false)
			Signal2(p2)
			Games.onTextChanged(ComputedResult, p2)
			
			if ComputedResult ~= "" and p2 == "" then
				SearchAnalyticsModule.logSearchClear(ComputedResult, "Games")
			end
		end,
		onFocused = function()
			-- upvalues: SearchAnalyticsModule (upval), SearchHeaderWidgetExperimentsModule (upval), Games (copy)
			SearchAnalyticsModule.logSearch("open")
			SearchHeaderWidgetExperimentsModule.SearchLandingPage.logExposure()
			SearchHeaderWidgetExperimentsModule.NewSlpEndpoint.logExposure()
			Games.onFocused()
		end,
		onActivated = function()
			-- upvalues: GetRuntimeHostFunction (upval), NavigationAnalyticsModule (upval), Computed1 (copy), Signal2 (copy)
			NavigationAnalyticsModule.logButtonClick(GetRuntimeHostFunction().navigation.currentRoute(false) or "", "search")
			GetRuntimeHostFunction().navigation.navigate("SearchLandingPage", {
				searchType = "Games",
				initialSearchText = Computed1(false)
			})
			Signal2("")
		end,
		onFocusGained = function()
			-- upvalues: Computed1 (copy), GetRuntimeHostFunction (upval), Signal2 (copy)
			GetRuntimeHostFunction().navigation.navigate("SearchLandingPage", {
				searchType = "Games",
				initialSearchText = Computed1(false)
			})
			Signal2("")
		end
	}
end