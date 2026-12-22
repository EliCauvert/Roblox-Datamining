local Parent = script:FindFirstAncestor("AppShell").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local ActFunction = ReactTestingLibraryModule.act
local RenderFunction = ReactTestingLibraryModule.render
local Tbl = {}
Jest.mock(Parent.TimeToInteractiveTracker.Utilities.sendTTIStat, function()
	-- upvalues: Tbl (copy)
	return function(p1)
		-- upvalues: Tbl (upval)
		local Milestones = {}
		local Milestones1 = p1.milestones or {}
		for _, value in Milestones1 do
			table.insert(Milestones, value.name)
		end
		table.insert(Tbl, { statName = p1.statName, milestones = Milestones })
	end
end)
local Tbl1 = {}
Jest.mock(Parent.TimeToInteractiveTracker.Utilities.frameSignal, function()
	-- upvalues: Tbl1 (copy)
	return {
		once = function(p1)
			-- upvalues: Tbl1 (upval)
			table.insert(Tbl1, p1)
			
			return { Disconnect = function() end }
		end
	}
end)
local GetTimeToInteractiveStoreModule = require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)
local StampHostNavigationCommitModule = require(Parent.TimeToInteractiveTracker.stampHostNavigationCommit)
local NavigationTtiEntryModule = require(script.Parent.NavigationTtiEntry)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), Tbl (copy), Tbl1 (copy)
	ReactTestingLibraryModule.cleanup()
	table.clear(Tbl)
	table.clear(Tbl1)
end)

local function fireFrames()
	-- upvalues: Tbl1 (copy)
	local Copy = table.clone(Tbl1)
	table.clear(Tbl1)
	
	for _, value in Copy do
		value()
	end
end

local function _(Text)
	-- upvalues: GetTimeToInteractiveStoreModule (copy), StampHostNavigationCommitModule (copy)
	GetTimeToInteractiveStoreModule().trackStart("NavigateTo_" .. Text, true)
	StampHostNavigationCommitModule(nil, Text)
end

ItFunction("sends NavigateTo_<view> at the next frame after the entry mounts, and again when active with a new event", function()
	-- upvalues: Callback (copy), SignalsModule (copy), GetTimeToInteractiveStoreModule (copy), StampHostNavigationCommitModule (copy), RenderFunction (copy), TypedReactModule (copy), NavigationTtiEntryModule (copy), ActFunction (copy), fireFrames (copy), ExpectFunction (copy), Tbl (copy)
	Callback()
	local Signal, Signal2 = SignalsModule.createSignal(true)
	GetTimeToInteractiveStoreModule().trackStart("NavigateTo_Games", true)
	StampHostNavigationCommitModule(nil, "Games")
	RenderFunction(TypedReactModule.createElement(NavigationTtiEntryModule, { route = "Games", isActive = Signal }))
	ActFunction(fireFrames)
	ExpectFunction(Tbl).toEqual({
		{
			statName = "NavigateTo_Games",
			milestones = { "NavigationCommitted", "RenderStarted", "SurfaceMounted" }
		}
	})
	table.clear(Tbl)
	ActFunction(function()
		-- upvalues: Signal2 (copy)
		Signal2(false)
	end)
	GetTimeToInteractiveStoreModule().trackStart("NavigateTo_Games", true)
	StampHostNavigationCommitModule(nil, "Games")
	ActFunction(function()
		-- upvalues: Signal2 (copy)
		Signal2(true)
	end)
	ActFunction(fireFrames)
	ExpectFunction(Tbl).toEqual({
		{
			statName = "NavigateTo_Games",
			milestones = { "NavigationCommitted", "RenderStarted", "SurfaceMounted" }
		}
	})
end)