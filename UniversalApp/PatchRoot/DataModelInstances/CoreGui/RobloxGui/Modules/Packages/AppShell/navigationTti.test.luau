local Parent = script:FindFirstAncestor("AppShell").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local List = {}
Jest.mock(Parent.TimeToInteractiveTracker.Utilities.sendTTIStat, function()
	-- upvalues: List (copy)
	return function(p1)
		-- upvalues: List (upval)
		local Milestones = {}
		local Milestones1 = p1.milestones or {}
		for _, value in Milestones1 do
			table.insert(Milestones, value.name)
		end
		table.insert(List, { statName = p1.statName, milestones = Milestones })
	end
end)
local List1 = {}
Jest.mock(Parent.TimeToInteractiveTracker.Utilities.frameSignal, function()
	-- upvalues: List1 (copy)
	return {
		once = function(p1)
			-- upvalues: List1 (upval)
			table.insert(List1, p1)
			
			return { Disconnect = function() end }
		end
	}
end)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local SignalsModule = require(Parent.Signals)
local GetTimeToInteractiveStoreModule = require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)

local function setup(AnalyticsNameOf)
	-- upvalues: Callback (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), GetTimeToInteractiveStoreModule (copy)
	local CallbackResult, CallbackResult2 = Callback(nil)
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Feed", "Other" },
		containers = { Feed = { views = { "Home", "Games", "Campaign" } } },
		pages = { AppLayoutsModule.page("Detail", {}) }
	})
	
	return CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2,
		analyticsNameOf = AnalyticsNameOf
	}), GetTimeToInteractiveStoreModule(CallbackResult)
end

local function milestoneNames(NavigateToCampaignEvent)
	local List = {}
	local Milestones = NavigateToCampaignEvent.milestones or {}
	for _, milestone in Milestones do
		table.insert(List, milestone.name)
	end
	return List
end

DescribeFunction("view navigation TTI", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), milestoneNames (copy), List (copy), SignalsModule (copy), GetTimeToInteractiveStoreModule (copy), List1 (copy)
	ItFunction("starts NavigateTo_<view> on a view press and stamps NavigationCommitted once", function()
		-- upvalues: setup (upval), ExpectFunction (upval), milestoneNames (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.pressSubtab("Games")
		local NavigateToGamesEvent = SetupResult2.getEvent("NavigateTo_Games")
		ExpectFunction(NavigateToGamesEvent and NavigateToGamesEvent.startTime).never.toBeNil()
		ExpectFunction((milestoneNames(NavigateToGamesEvent))).toEqual({ "NavigationCommitted" })
		ExpectFunction(NavigateToGamesEvent and NavigateToGamesEvent.metadata.route).toBe("Games")
	end)
	ItFunction("starts one for every navigation call that changes the ActivePage: a page, a view switch, a tab press", function()
		-- upvalues: setup (upval), ExpectFunction (upval), milestoneNames (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.navigate("Detail")
		ExpectFunction((milestoneNames(SetupResult2.getEvent("NavigateTo_Detail")))).toEqual({ "NavigationCommitted" })
		SetupResult.commands.navigate("Campaign")
		ExpectFunction((milestoneNames(SetupResult2.getEvent("NavigateTo_Campaign")))).toEqual({ "NavigationCommitted" })
		SetupResult.commands.pressTab("Other")
		ExpectFunction((milestoneNames(SetupResult2.getEvent("NavigateTo_Other")))).toEqual({ "NavigationCommitted" })
	end)
	ItFunction("names the event by the analyticsNameOf option, from the route's parameters", function()
		-- upvalues: setup (upval), ExpectFunction (upval), milestoneNames (upval)
		local SetupResult, SetupResult2 = setup(function(p1, p2)
			return if p1 == "Detail" and p2 and p2.source == "link" then "DeeplinkDetail" else p1
		end)
		SetupResult.commands.navigate("Detail", { source = "link" })
		local NavigateToDeeplinkDetailEvent = SetupResult2.getEvent("NavigateTo_DeeplinkDetail")
		ExpectFunction((milestoneNames(NavigateToDeeplinkDetailEvent))).toEqual({ "NavigationCommitted" })
		ExpectFunction(NavigateToDeeplinkDetailEvent and NavigateToDeeplinkDetailEvent.metadata.route).toBe("DeeplinkDetail")
		ExpectFunction(SetupResult2.getEvent("NavigateTo_Detail")).toBeNil()
		ExpectFunction(SetupResult.analyticsNameOf("Detail", { source = "link" })).toBe("DeeplinkDetail")
		ExpectFunction(SetupResult.analyticsNameOf("Other")).toBe("Other")
	end)
	ItFunction("starts none for Back or a re-press of the active view", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.commands.pressSubtab("Home")
		ExpectFunction(SetupResult2.getEvent("NavigateTo_Home")).toBeNil()
		SetupResult.commands.navigate("Detail")
		SetupResult.commands.goBack()
		ExpectFunction(SetupResult2.getEvent("NavigateTo_Home")).toBeNil()
	end)
	ItFunction("stamps NavigationCommitted before a warm switch's effects end the event", function()
		-- upvalues: setup (upval), List (upval), SignalsModule (upval), GetTimeToInteractiveStoreModule (upval), List1 (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.commands.pressSubtab("Games")
		SetupResult.commands.pressSubtab("Home")
		table.clear(List)
		local Flag = true
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: SetupResult (copy), Flag (ref), GetTimeToInteractiveStoreModule (upval)
			local Subtab = SetupResult.active(p1).subtab
			local IsGames: boolean = Subtab ~= nil and Subtab.name == "Games"
			
			if IsGames and not Flag then
				GetTimeToInteractiveStoreModule().trackEndAtNextFrame("NavigateTo_Games")
			end
			Flag = IsGames
		end)
		Flag = false
		SetupResult.commands.pressSubtab("Games")
		
		for _, value in List1 do
			value()
		end
		Effect()
		local List2 = {}
		
		for _, value1 in List do
			if value1.statName == "NavigateTo_Games" then
				table.insert(List2, value1.milestones)
			end
		end
		ExpectFunction(List2).toEqual({ { "NavigationCommitted" } })
	end)
end)