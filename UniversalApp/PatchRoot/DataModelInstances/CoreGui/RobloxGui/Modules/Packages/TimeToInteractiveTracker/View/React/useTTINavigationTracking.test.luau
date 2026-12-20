local Parent = script:FindFirstAncestor("TimeToInteractiveTracker").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local ActFunction = ReactTestingLibraryModule.act
local RenderFunction = ReactTestingLibraryModule.render
local Flags = require(Parent.Dev.HostDev.defaultHostFlags)()
Flags.FIntTimeToInteractiveTrackerSampleRate = 1000
Flags.FIntTTIPointsEventSampleRate = 1000
local Tbl = {}
Jest.mock(Parent.TimeToInteractiveTracker.Utilities.frameSignal, function()
	-- upvalues: Tbl (copy)
	return {
		once = function(p1)
			-- upvalues: Tbl (upval)
			table.insert(Tbl, p1)
			
			return { Disconnect = function() end }
		end
	}
end)
local GetTimeToInteractiveStoreModule = require(Parent.TimeToInteractiveTracker.getTimeToInteractiveStore)
local UseTTINavigationTrackingModule = require(script.Parent.useTTINavigationTracking)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local v1 = nil

local function _()
	-- upvalues: v1 (ref), Callback (copy), Flags (copy)
	v1 = Callback({ flags = Flags })
	
	return v1
end

BeforeEachFunction(function()
	-- upvalues: Tbl (copy)
	table.clear(Tbl)
end)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function fireFrames()
	-- upvalues: Tbl (copy)
	local Copy = table.clone(Tbl)
	table.clear(Tbl)
	
	for _, value in Copy do
		value()
	end
end

local function statNames()
	-- upvalues: v1 (ref)
	local List = {}
	
	for _, value in v1.recorded.telemetry do
		if value.method == "LogStat" and not string.find(value.config.eventName, "MB$") then
			table.insert(List, value.config.eventName)
		end
	end
	table.sort(List)
	
	return List
end

local function Page(p1)
	-- upvalues: UseTTINavigationTrackingModule (copy)
	UseTTINavigationTrackingModule("NavigateTo_Home", p1.isActive)
	
	return nil
end

ItFunction("ends a cold mount at the next frame, with RenderStarted and SurfaceMounted", function()
	-- upvalues: v1 (ref), Callback (copy), Flags (copy), GetTimeToInteractiveStoreModule (copy), SignalsModule (copy), RenderFunction (copy), TypedReactModule (copy), Page (copy), ActFunction (copy), fireFrames (copy), ExpectFunction (copy), statNames (copy)
	v1 = Callback({ flags = Flags })
	GetTimeToInteractiveStoreModule().trackStart("NavigateTo_Home")
	RenderFunction(TypedReactModule.createElement(Page, { isActive = SignalsModule.createSignal(true) }))
	ActFunction(fireFrames)
	ExpectFunction((statNames())).toEqual({
		"NavigateTo_Home",
		"NavigateTo_Home_RenderStarted",
		"NavigateTo_Home_SurfaceMounted"
	})
end)
ItFunction("records both milestones and ends when the page comes back on screen after mount", function()
	-- upvalues: v1 (ref), Callback (copy), Flags (copy), GetTimeToInteractiveStoreModule (copy), SignalsModule (copy), RenderFunction (copy), TypedReactModule (copy), Page (copy), ActFunction (copy), fireFrames (copy), ExpectFunction (copy), statNames (copy)
	v1 = Callback({ flags = Flags })
	local TimeToInteractiveStoreModule = GetTimeToInteractiveStoreModule()
	TimeToInteractiveStoreModule.trackStart("NavigateTo_Home")
	local Signal, Signal2 = SignalsModule.createSignal(true)
	RenderFunction(TypedReactModule.createElement(Page, { isActive = Signal }))
	ActFunction(fireFrames)
	table.clear(v1.recorded.telemetry)
	ActFunction(function()
		-- upvalues: Signal2 (copy)
		Signal2(false)
	end)
	TimeToInteractiveStoreModule.trackStart("NavigateTo_Home")
	ActFunction(function()
		-- upvalues: Signal2 (copy)
		Signal2(true)
	end)
	ActFunction(fireFrames)
	ExpectFunction((statNames())).toEqual({
		"NavigateTo_Home",
		"NavigateTo_Home_RenderStarted",
		"NavigateTo_Home_SurfaceMounted"
	})
end)