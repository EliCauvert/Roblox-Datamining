local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local SettleModule = require(Parent.Dev.HostDev.settle)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateScopeModule = require(Parent.PageRuntime.createScope)
local SignalsModule = require(Parent.Signals)
local ProgressiveRowCapModule = require(script.Parent.progressiveRowCap)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local List = {}

local function _()
	-- upvalues: CreateScopeModule (copy), List (copy)
	local ScopeModule, ScopeModule2 = CreateScopeModule()
	table.insert(List, ScopeModule2)
	
	return ScopeModule
end

AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function renderCap(p1, p2, p3, p4)
	-- upvalues: ProgressiveRowCapModule (copy), CreateScopeModule (copy), List (copy), SignalsModule (copy)
	local List1 = {}
	local IsFilling = false
	local ProgressiveRowCapModuleResult = ProgressiveRowCapModule({
		whileAttached = function(Callback: (any) -> ())
			-- upvalues: CreateScopeModule (upval), List (upval)
			local ScopeModule, ScopeModule2 = CreateScopeModule()
			table.insert(List, ScopeModule2)
			Callback(ScopeModule)
		end,
		getMounted = SignalsModule.createSignal(true),
		getTotal = SignalsModule.createSignal(p1),
		getInitialRowCount = SignalsModule.createSignal(p2),
		getProgressiveFillRate = SignalsModule.createSignal(p3),
		getProgressiveFillIntervalMs = SignalsModule.createSignal(p4)
	})
	table.insert(List, (SignalsModule.createEffect(function(p5)
		-- upvalues: List1 (copy), ProgressiveRowCapModuleResult (copy), IsFilling (ref)
		table.insert(List1, ProgressiveRowCapModuleResult.getVisibleCount(p5))
		IsFilling = ProgressiveRowCapModuleResult.getIsFilling(p5)
	end)))
	
	return List1, function()
		-- upvalues: IsFilling (ref)
		return IsFilling
	end
end

DescribeFunction("progressiveRowCap", function()
	-- upvalues: ItFunction (copy), renderCap (copy), ExpectFunction (copy), SettleModule (copy), Callback (copy)
	ItFunction("SHOULD start at the initial count and fill by the rate, capped at the total", function()
		-- upvalues: renderCap (upval), ExpectFunction (upval), SettleModule (upval)
		local RenderCapResult, RenderCapResult2 = renderCap(3, 1, 2)
		ExpectFunction(RenderCapResult[1]).toBe(1)
		ExpectFunction(RenderCapResult2()).toBe(true)
		SettleModule(function()
			-- upvalues: ExpectFunction (upval), RenderCapResult (copy)
			ExpectFunction(RenderCapResult[#RenderCapResult]).toBe(3)
		end)
		ExpectFunction(RenderCapResult2()).toBe(false)
		ExpectFunction(RenderCapResult).toEqual({ 1, 3 })
	end)
	ItFunction("SHOULD add one rate per interval on the host clock", function()
		-- upvalues: Callback (upval), renderCap (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local RenderCapResult = renderCap(5, 1, 2, 100)
		ExpectFunction(RenderCapResult).toEqual({ 1 })
		CallbackResult.advance(0.1)
		ExpectFunction(RenderCapResult).toEqual({ 1, 3 })
		CallbackResult.advance(0.1)
		ExpectFunction(RenderCapResult).toEqual({ 1, 3, 5 })
	end)
	ItFunction("SHOULD return the total and never fill without an initial count", function()
		-- upvalues: renderCap (upval), ExpectFunction (upval)
		local RenderCapResult, RenderCapResult2 = renderCap(4, nil, nil)
		ExpectFunction(RenderCapResult).toEqual({ 4 })
		ExpectFunction(RenderCapResult2()).toBe(false)
	end)
end)