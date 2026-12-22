local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local v1 = 50
JestGlobalsModule.jest.mock(Parent.LayoutCore.textWidth, function()
	-- upvalues: v1 (ref)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local CreateFoundationChromeMetricsModule = require(script.Parent.createFoundationChromeMetrics)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)
ItFunction("re-measures the header title when the text size offset changes", function()
	-- upvalues: Callback (copy), CreateFoundationChromeMetricsModule (copy), SignalsModule (copy), ExpectFunction (copy), v1 (ref)
	local _, CallbackResult2 = Callback()
	CallbackResult2.setTextSizeOffset(0)
	local FoundationChromeMetricsModule = CreateFoundationChromeMetricsModule(CallbackResult2)
	local Computed = SignalsModule.createComputed(function(p1)
		-- upvalues: FoundationChromeMetricsModule (copy)
		return FoundationChromeMetricsModule.headerRow.titleWidth("Debug", false, p1)
	end)
	ExpectFunction(Computed(false)).toBe(50)
	v1 = 70
	CallbackResult2.setTextSizeOffset(6)
	ExpectFunction(Computed(false)).toBe(70)
end)