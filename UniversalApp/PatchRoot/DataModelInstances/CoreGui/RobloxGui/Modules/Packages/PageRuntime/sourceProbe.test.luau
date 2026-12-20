local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local SourceProbeModule = require(Parent.PageRuntime.sourceProbe)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
ItFunction("SHOULD keep tracking an outer read after a child build inside it throws", function()
	-- upvalues: Callback (copy), CreateViewModelParentModule (copy), SignalsModule (copy), SourceProbeModule (copy), ExpectFunction (copy)
	Callback()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local A = SignalsModule.createSignal("a")
	local config = {
		name = "Thrower",
		viewModel = function()
			return {}
		end
	}
	local TrackResult, TrackResult2, TrackResult3 = SourceProbeModule.track(function(p1)
		-- upvalues: ViewModelParentModule (copy), config (copy), A (copy)
		pcall(ViewModelParentModule.createChild, config, function()
			error("inputs failed")
		end)
		
		return A(p1)
	end, false)
	ExpectFunction(TrackResult).toBe("a")
	ExpectFunction(TrackResult2).never.toBeNil()
	ExpectFunction(TrackResult3).toBeNil()
	ExpectFunction((SourceProbeModule.sources(function(p1)
		-- upvalues: A (copy)
		A(p1)
	end))).toBe(TrackResult2)
	ViewModelParentModule2()
end)
ItFunction("SHOULD keep tracking and handing on sources after a sources() read inside it throws", function()
	-- upvalues: Callback (copy), SignalsModule (copy), SourceProbeModule (copy), ExpectFunction (copy)
	Callback()
	local A = SignalsModule.createSignal("a")
	local List = {}
	local TrackResult, TrackResult2, TrackResult3 = SourceProbeModule.track(function(p1)
		-- upvalues: SourceProbeModule (upval), ExpectFunction (upval), A (copy)
		ExpectFunction((pcall(SourceProbeModule.sources, function()
			error("read failed")
		end, false))).toBe(false)
		
		return A(p1)
	end, function(p1)
		-- upvalues: List (copy)
		table.insert(List, p1)
		
		return nil
	end)
	ExpectFunction(TrackResult).toBe("a")
	ExpectFunction(TrackResult2).never.toBeNil()
	ExpectFunction(TrackResult3).toBeNil()
	ExpectFunction(#List).toBe(1)
	ExpectFunction(List[1]).toBe(TrackResult2)
end)