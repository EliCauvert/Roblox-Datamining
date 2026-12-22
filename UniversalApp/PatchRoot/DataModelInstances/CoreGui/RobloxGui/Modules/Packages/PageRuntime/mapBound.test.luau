local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local MapBoundModule = require(script.Parent.mapBound)
local SignalsModule = require(Parent.Signals)
local ExpectFunction = JestGlobalsModule.expect
JestGlobalsModule.it("SHOULD keep the derived getter until the source getter changes", function()
	-- upvalues: SignalsModule (copy), MapBoundModule (copy), ExpectFunction (copy)
	local Signal, Signal2 = SignalsModule.createSignal(5)
	local Signal1 = SignalsModule.createSignal(9)
	local Signal3, Signal2_1 = SignalsModule.createSignal(function()
		-- upvalues: Signal (copy)
		return Signal
	end)
	local MapBoundModuleResult = MapBoundModule(Signal3, function(p1): string
		return `{p1}!`
	end)
	local Callback = MapBoundModuleResult(false)
	ExpectFunction(Callback(false)).toBe("5!")
	Signal2(6)
	ExpectFunction(MapBoundModuleResult(false)).toBe(Callback)
	ExpectFunction(Callback(false)).toBe("6!")
	Signal2_1(function()
		-- upvalues: Signal1 (copy)
		return Signal1
	end)
	local Callback1 = MapBoundModuleResult(false)
	ExpectFunction(Callback1).never.toBe(Callback)
	ExpectFunction(Callback1(false)).toBe("9!")
	Signal2_1(function()
		return nil
	end)
	ExpectFunction(MapBoundModuleResult(false)).toBeNil()
end)