local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateScopeModule = require(Parent.PageRuntime.createScope)
local SignalsModule = require(Parent.Signals)
local ProgressiveItemCapOnScrollModule = require(script.Parent.progressiveItemCapOnScroll)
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

local function createFake(Tbl)
	local t = {}
	local Copy = table.clone(Tbl)
	
	function Copy:GetPropertyChangedSignal(p1)
		-- upvalues: t (copy)
		return {
			Connect = function(_, Value)
				-- upvalues: t (upval), p1 (copy)
				t[p1] = t[p1] or {}
				table.insert(t[p1], Value)
				
				return {
					Disconnect = function()
						-- upvalues: t (upval), p1 (upval), Value (copy)
						table.remove(t[p1], table.find(t[p1], Value))
					end
				}
			end
		}
	end
	
	return Copy, function(Key, p1)
		-- upvalues: Copy (copy), t (copy)
		Copy[Key] = p1
		local CloneFunction = table.clone
		local Entry = t[Key] or {}
		for _, value in CloneFunction(Entry) do
			value()
		end
	end
end

local list = {
	1, 1, 1, 1, 1, 1
}

local function renderHook(p1, Current, p2)
	-- upvalues: Callback (copy), ProgressiveItemCapOnScrollModule (copy), CreateScopeModule (copy), List (copy), SignalsModule (copy)
	local CallbackResult = Callback()
	local List1 = {}
	local ProgressiveItemCapOnScrollModuleResult = ProgressiveItemCapOnScrollModule({
		initialRowCount = 2,
		loadRowCount = 2,
		preloadDistance = 100,
		underfillDebounceMs = 0,
		whileAttached = function(Callback: (any) -> ())
			-- upvalues: CreateScopeModule (upval), List (upval)
			local ScopeModule, ScopeModule2 = CreateScopeModule()
			table.insert(List, ScopeModule2)
			Callback(ScopeModule)
		end,
		getMounted = SignalsModule.createSignal(true),
		getEnabled = SignalsModule.createSignal(true),
		getItemRowCounts = SignalsModule.createSignal(p1),
		getScrollingFrameRef = SignalsModule.createSignal({ current = Current }),
		getListLayout = SignalsModule.createSignal(p2)
	})
	table.insert(List, (SignalsModule.createEffect(function(p3)
		-- upvalues: List1 (copy), ProgressiveItemCapOnScrollModuleResult (copy)
		table.insert(List1, ProgressiveItemCapOnScrollModuleResult.getVisibleCount(p3))
	end)))
	
	return function()
		-- upvalues: List1 (copy)
		return List1[#List1]
	end, CallbackResult
end

DescribeFunction("progressiveItemCapOnScroll", function()
	-- upvalues: ItFunction (copy), createFake (copy), renderHook (copy), list (copy), ExpectFunction (copy)
	ItFunction("SHOULD mount the initial rows and reveal one batch when the user scrolls near the end", function()
		-- upvalues: createFake (upval), renderHook (upval), list (upval), ExpectFunction (upval)
		local Fake, Fake2 = createFake({
			CanvasPosition = Vector2.zero,
			AbsoluteCanvasSize = Vector2.new(0, 2000),
			AbsoluteWindowSize = Vector2.new(0, 800)
		})
		local RenderHookResult = renderHook(list, Fake, (createFake({ AbsoluteContentSize = Vector2.new(0, 2000) })))
		ExpectFunction(RenderHookResult()).toBe(2)
		Fake2("CanvasPosition", Vector2.new(0, 1000))
		ExpectFunction(RenderHookResult()).toBe(2)
		Fake2("CanvasPosition", Vector2.new(0, 1150))
		ExpectFunction(RenderHookResult()).toBe(4)
	end)
	ItFunction("SHOULD reveal while the canvas end, where the back-to-top button sits, is still outside the window", function()
		-- upvalues: createFake (upval), renderHook (upval), list (upval), ExpectFunction (upval)
		local Fake, Fake2 = createFake({
			CanvasPosition = Vector2.zero,
			AbsoluteCanvasSize = Vector2.new(0, 3000),
			AbsoluteWindowSize = Vector2.new(0, 800)
		})
		local RenderHookResult = renderHook(list, Fake, (createFake({ AbsoluteContentSize = Vector2.new(0, 3000) })))
		local v1: number? = nil
		
		for i = 10, 2200, 10 do
			Fake2("CanvasPosition", Vector2.new(0, i))
			
			if RenderHookResult() <= 2 then
				continue
			end
			v1 = i
			break
		end
		ExpectFunction(v1).never.toBeNil()
		local v2 = 2200 - v1
		ExpectFunction(v2 <= 100).toBe(true)
		ExpectFunction(v2 > 70).toBe(true)
	end)
	ItFunction("SHOULD reveal batches while the content is shorter than the viewport", function()
		-- upvalues: createFake (upval), renderHook (upval), list (upval), ExpectFunction (upval)
		local Fake = createFake({
			CanvasPosition = Vector2.zero,
			AbsoluteCanvasSize = Vector2.new(0, 300),
			AbsoluteWindowSize = Vector2.new(0, 800)
		})
		local Fake1, Fake2 = createFake({ AbsoluteContentSize = Vector2.new(0, 300) })
		local RenderHookResult, RenderHookResult2 = renderHook(list, Fake, Fake1)
		RenderHookResult2.advance(0)
		ExpectFunction(RenderHookResult()).toBe(4)
		Fake2("AbsoluteContentSize", Vector2.new(0, 500))
		RenderHookResult2.advance(0)
		ExpectFunction(RenderHookResult()).toBe(6)
	end)
end)