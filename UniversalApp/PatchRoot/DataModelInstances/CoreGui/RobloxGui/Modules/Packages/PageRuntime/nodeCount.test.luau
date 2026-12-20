local Parent = script:FindFirstAncestor("PageRuntime").Parent
local GcProbeModule = require(Parent.Dev.HostDev.TestHelpers.gcProbe)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local StableInputsOptionsResult = require(Parent.PageRuntime.viewModelParent).stableInputsOptions()
local Definition = {
	name = "Probe",
	viewModel = function(Context)
		local Count = 0
		Context.scope.effect(function(p1)
			-- upvalues: Count (ref), Context (copy)
			Count += 1
			Context.inputs(p1)
		end)
		
		return {
			context = Context,
			titleRuns = function()
				-- upvalues: Count (ref)
				return Count
			end
		}
	end
}
local Definition1 = {
	name = "Bare",
	viewModel = function(Context)
		return {
			context = Context,
			titleRuns = function(): number
				return 0
			end
		}
	end
}
DescribeFunction("reactive nodes per instance", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateViewModelParentModule (copy), Definition (copy), CountNodesModule (copy), ExpectFunction (copy), SignalsModule (copy), Definition1 (copy)
	ItFunction("an input read creates no node", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), Definition (upval), CountNodesModule (upval), ExpectFunction (upval)
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local v1 = ViewModelParentModule.createChild(Definition, function()
			return { title = "A" }
		end)(false)
		ExpectFunction((CountNodesModule(function()
			-- upvalues: v1 (copy)
			v1.context.inputs(false)
			v1.context.peekInputs()
		end))).toEqual({ computeds = 0, signals = 0, effects = 0 })
		ViewModelParentModule2()
	end)
	ItFunction("a gated-off optional child with static inputs creates no node and no effect", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), Definition (upval), ExpectFunction (upval)
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local v1 = nil
		ExpectFunction((CountNodesModule(function()
			-- upvalues: v1 (ref), ViewModelParentModule (copy), Definition (upval)
			v1 = ViewModelParentModule.createOptionalChild(Definition, function()
				return nil
			end)(false)
		end))).toEqual({ computeds = 0, signals = 0, effects = 0 })
		ExpectFunction(v1).toBeNil()
		ViewModelParentModule2()
	end)
	
	for _, value in { 1, 10 } do
		ItFunction(`a list of {value} children costs one computed and one effect, plus one computed per child`, function()
			-- upvalues: Callback (upval), value (copy), SignalsModule (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), Definition (upval), ExpectFunction (upval)
			Callback()
			local ItemNames = {}
			
			for i = 1, value do
				ItemNames[i] = `item{i}`
			end
			local Signal = SignalsModule.createSignal(ItemNames)
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: ViewModelParentModule (copy), Signal (copy), Definition (upval)
				ViewModelParentModule.createChildren(Signal, {
					identity = function(p1)
						return p1
					end,
					definition = Definition,
					inputs = function(Title)
						return { title = Title }
					end
				})(false)
			end)
			ExpectFunction(CountNodesModuleResult).toEqual({ signals = 0, computeds = 1 + value, effects = 1 + value })
			ExpectFunction(CountNodesModuleResult.computeds).toBeLessThanOrEqual(2 * value)
			local Signal1, Signal2 = SignalsModule.createSignal(ItemNames)
			local v1 = ViewModelParentModule.createChildren(Signal1, {
				identity = function(_, p1): string
					return `slot{p1}`
				end,
				definition = Definition,
				inputs = function(Title)
					return { title = Title }
				end
			})(false)
			local Copy = table.clone(ItemNames)
			Copy[1] = "changed"
			Signal2(Copy)
			ExpectFunction(v1[1].viewModel.titleRuns()).toBe(2)
			
			if value > 1 then
				ExpectFunction(v1[2].viewModel.titleRuns()).toBe(1)
			end
			ViewModelParentModule2()
		end)
	end
	ItFunction("a single child whose inputs read a source costs one inputs computed and no other node", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), Definition1 (upval), ExpectFunction (upval)
		Callback()
		local A = SignalsModule.createSignal("A")
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		ExpectFunction((CountNodesModule(function()
			-- upvalues: ViewModelParentModule (copy), Definition1 (upval), A (copy)
			ViewModelParentModule.createChild(Definition1, function(p1)
				-- upvalues: A (upval)
				return { title = A(p1) }
			end)(false)
		end))).toEqual({ computeds = 1, signals = 0, effects = 0 })
		ViewModelParentModule2()
	end)
	
	for _, value1 in { 1, 10 } do
		ItFunction(`framework nodes of a list of {value1} children: {value1} inputs computeds, one reconcile computed, one effect`, function()
			-- upvalues: Callback (upval), value1 (copy), SignalsModule (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), Definition1 (upval), ExpectFunction (upval)
			Callback()
			local ItemNames = {}
			
			for i = 1, value1 do
				ItemNames[i] = `item{i}`
			end
			local Signal = SignalsModule.createSignal(ItemNames)
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: ViewModelParentModule (copy), Signal (copy), Definition1 (upval)
				ViewModelParentModule.createChildren(Signal, {
					identity = function(p1)
						return p1
					end,
					definition = Definition1,
					inputs = function(Title)
						return { title = Title }
					end
				})(false)
			end)
			ExpectFunction(CountNodesModuleResult).toEqual({ signals = 0, effects = 1, computeds = 1 + value1 })
			ExpectFunction(CountNodesModuleResult.computeds).toBeLessThanOrEqual(2 * value1)
			ViewModelParentModule2()
		end)
	end
	ItFunction("a gated list of 10 costs one more computed, and a gate change derives no slot and creates no node", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), Definition (upval), ExpectFunction (upval)
		Callback()
		local ItemNames = {}
		local t = {}
		
		for i = 1, 10 do
			ItemNames[i] = `item{i}`
			t[`item{i}`] = i
		end
		local Signal = SignalsModule.createSignal(ItemNames)
		local Signal1, Signal2 = SignalsModule.createSignal(10)
		local Count = 0
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local Callback1 = nil
		ExpectFunction((CountNodesModule(function()
			-- upvalues: ViewModelParentModule (copy), Signal (copy), Definition (upval), Count (ref), t (copy), Signal1 (copy), Callback1 (ref)
			local Children: (any) -> () = ViewModelParentModule.createChildren(Signal, {
				lazy = "onAttach",
				identity = function(p1)
					return p1
				end,
				definition = Definition,
				inputs = function(Title)
					-- upvalues: Count (upval)
					Count += 1
					
					return { title = Title }
				end,
				attached = function(p1, p2): boolean
					-- upvalues: t (upval), Signal1 (upval)
					return t[p1] <= Signal1(p2)
				end
			})
			Children(false)
			
			Callback1 = function(): number
				-- upvalues: Children (copy)
				return #Children(false)
			end
		end))).toEqual({ computeds = 22, signals = 0, effects = 11 })
		ExpectFunction(Count).toBe(10)
		ExpectFunction((CountNodesModule(function()
			-- upvalues: Signal2 (copy), ExpectFunction (upval), Callback1 (ref)
			Signal2(9)
			ExpectFunction(Callback1()).toBe(10)
		end))).toEqual({ computeds = 0, signals = 0, effects = 0 })
		ExpectFunction(Count).toBe(10)
		ViewModelParentModule2()
	end)
	ItFunction("a single child's inputs keep a shallow-equal table", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), Definition (upval), ExpectFunction (upval)
		Callback()
		local A, A2 = SignalsModule.createSignal({ title = "A" })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local v1 = ViewModelParentModule.createChild(Definition, A)(false)
		A2({ title = "A" })
		ExpectFunction(v1.titleRuns()).toBe(1)
		A2({ title = "B" })
		ExpectFunction(v1.titleRuns()).toBe(2)
		ViewModelParentModule2()
	end)
end)
local config = {
	name = "Focused",
	viewModel = function(Context)
		Context.defaultFocus({ self = true })
		
		return {
			context = Context,
			titleRuns = function(): number
				return 0
			end
		}
	end
}
DescribeFunction("optional child inputs reads", function()
	-- upvalues: ItFunction (copy), Callback (copy), SignalsModule (copy), CreateViewModelParentModule (copy), Definition (copy), ExpectFunction (copy)
	ItFunction("an optional child evaluates its inputs getter once per change while open and while closed", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), Definition (upval), ExpectFunction (upval)
		Callback()
		local A, A2 = SignalsModule.createSignal("A")
		local Count = 0
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local OptionalChild = ViewModelParentModule.createOptionalChild(Definition, function(p1)
			-- upvalues: Count (ref), A (copy)
			Count += 1
			local AResult = A(p1)
			
			return if AResult == nil then nil else { title = AResult }
		end)
		local OptionalChildResult = OptionalChild(false)
		ExpectFunction(OptionalChildResult).never.toBeNil()
		Count = 0
		A2("B")
		ExpectFunction(Count).toBe(1)
		ExpectFunction(OptionalChildResult.context.inputs(false).title).toBe("B")
		Count = 0
		A2("C")
		ExpectFunction(Count).toBe(1)
		ExpectFunction(OptionalChildResult.context.inputs(false).title).toBe("C")
		Count = 0
		A2(nil)
		ExpectFunction(OptionalChild(false)).toBeNil()
		ExpectFunction(Count).toBe(1)
		Count = 0
		A2("D")
		ExpectFunction(Count).toBe(3)
		ExpectFunction(OptionalChild(false).context.inputs(false).title).toBe("D")
		ViewModelParentModule2()
	end)
end)
DescribeFunction("optional slots per parent", function()
	-- upvalues: ItFunction (copy), Callback (copy), SignalsModule (copy), CreateViewModelParentModule (copy), CountNodesModule (copy), ExpectFunction (copy)
	local function _(List, p1)
		return {
			name = "Logged",
			viewModel = function(Context)
				-- upvalues: List (copy), p1 (copy)
				local Title = Context.inputs(false).title
				table.insert(List, `build {Title}`)
				Context.scope.onDispose(function()
					-- upvalues: List (upval), Title (copy)
					table.insert(List, `dispose {Title}`)
				end)
				
				if p1 then
					p1(Context.inputs(false))
				end
				return { name = Title, context = Context }
			end
		}
	end
	
	local _ = function(p1, Title)
		return function(p2)
			-- upvalues: p1 (copy), Title (copy)
			return if p1(p2 or false) then { title = Title } else nil
		end
	end
	
	ItFunction("closed slots past a parent's first cost no node; each opens and closes alone, at once", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), ExpectFunction (upval)
		Callback()
		local List = {}
		local v1 = nil
		local config = {
			name = "Logged",
			viewModel = function(Context)
				-- upvalues: List (copy), v1 (copy)
				local Title = Context.inputs(false).title
				table.insert(List, `build {Title}`)
				Context.scope.onDispose(function()
					-- upvalues: List (upval), Title (copy)
					table.insert(List, `dispose {Title}`)
				end)
				
				if v1 then
					v1(Context.inputs(false))
				end
				return { name = Title, context = Context }
			end
		}
		local Signal, Signal2 = SignalsModule.createSignal(false)
		local Signal1, Signal2_1 = SignalsModule.createSignal(false)
		local Signal3, Signal2_2 = SignalsModule.createSignal(false)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local OptionalChild = nil
		local OptionalChild1 = nil
		local OptionalChild2 = nil
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: OptionalChild (ref), ViewModelParentModule (copy), config (copy), Signal (copy)
			local Title = "A"
			OptionalChild = ViewModelParentModule.createOptionalChild(config, function(p1)
				-- upvalues: Signal (copy), Title (copy)
				return if Signal(p1 or false) then { title = Title } else nil
			end)
		end)
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: OptionalChild1 (ref), ViewModelParentModule (copy), config (copy), Signal1 (copy), OptionalChild2 (ref), Signal3 (copy)
			local Title = "B"
			OptionalChild1 = ViewModelParentModule.createOptionalChild(config, function(p1)
				-- upvalues: Signal1 (copy), Title (copy)
				return if Signal1(p1 or false) then { title = Title } else nil
			end)
			local Title1 = "C"
			OptionalChild2 = ViewModelParentModule.createOptionalChild(config, function(p1)
				-- upvalues: Signal3 (copy), Title1 (copy)
				return if Signal3(p1 or false) then { title = Title1 } else nil
			end)
		end)
		ExpectFunction(CountNodesModuleResult).toEqual({ computeds = 0, signals = 1, effects = 1 })
		ExpectFunction(CountNodesModuleResult1).toEqual({ computeds = 0, signals = 0, effects = 0 })
		local List1 = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: OptionalChild1 (ref), List1 (copy)
			local OptionalChildResult = OptionalChild1(p1)
			table.insert(List1, if OptionalChildResult then OptionalChildResult.name else "none")
		end)
		ExpectFunction((CountNodesModule(function()
			-- upvalues: Signal2_1 (copy)
			Signal2_1(true)
		end))).toEqual({ computeds = 1, signals = 0, effects = 0 })
		local OptionalChildResult = OptionalChild1(false)
		ExpectFunction(OptionalChildResult.name).toBe("B")
		Signal2(true)
		local OptionalChildResult1 = OptionalChild(false)
		ExpectFunction(OptionalChild1(false)).toBe(OptionalChildResult)
		Signal2_1(false)
		ExpectFunction(OptionalChild1(false)).toBeNil()
		ExpectFunction(OptionalChild(false)).toBe(OptionalChildResult1)
		ExpectFunction(OptionalChild2(false)).toBeNil()
		Signal2_2(true)
		ExpectFunction(OptionalChild2(false).name).toBe("C")
		ExpectFunction(List1).toEqual({
			"none",
			"B",
			"B",
			"none",
			"none"
		})
		Effect()
		ExpectFunction(List).toEqual({ "build B", "build A", "dispose B", "build C" })
		ViewModelParentModule2()
		local List2 = { List[5], List[6] }
		table.sort(List2)
		ExpectFunction(List2).toEqual({ "dispose A", "dispose C" })
	end)
	ItFunction("closed slots over changing inputs create no node, and each check reads its inputs once per change", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), ExpectFunction (upval)
		Callback()
		local List = {}
		local v1 = nil
		local config = {
			name = "Logged",
			viewModel = function(Context)
				-- upvalues: List (copy), v1 (copy)
				local Title = Context.inputs(false).title
				table.insert(List, `build {Title}`)
				Context.scope.onDispose(function()
					-- upvalues: List (upval), Title (copy)
					table.insert(List, `dispose {Title}`)
				end)
				
				if v1 then
					v1(Context.inputs(false))
				end
				return { name = Title, context = Context }
			end
		}
		local Signal, Signal2 = SignalsModule.createSignal({ showA = false, showB = false, revision = 0 })
		local Signal1, Signal2_1 = SignalsModule.createSignal(false)
		local config1 = { checksA = 0, checksB = 0 }
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local OptionalChild = ViewModelParentModule.createOptionalChild(config, function(p1)
			-- upvalues: config1 (ref), Signal (copy)
			local config = config1
			config.checksA += 1
			
			return if Signal(p1).showA then { title = "A" } else nil
		end)
		local OptionalChild1 = ViewModelParentModule.createOptionalChild(config, function(p1)
			-- upvalues: config1 (ref), Signal1 (copy), Signal (copy)
			local config = config1
			config.checksB += 1
			local SignalResult = Signal1(p1)
			
			return if Signal(p1).showB and SignalResult then { title = "B" } else nil
		end)
		config1 = { checksA = 0, checksB = 0 }
		ExpectFunction((CountNodesModule(function()
			-- upvalues: Signal2 (copy)
			for i = 1, 3 do
				Signal2({ showA = false, showB = false, revision = i })
			end
		end))).toEqual({ computeds = 0, signals = 0, effects = 0 })
		ExpectFunction(config1).toEqual({ checksA = 3, checksB = 3 })
		ExpectFunction(OptionalChild(false)).toBeNil()
		ExpectFunction(OptionalChild1(false)).toBeNil()
		config1 = { checksA = 0, checksB = 0 }
		Signal2_1(true)
		ExpectFunction(config1).toEqual({ checksA = 1, checksB = 1 })
		ExpectFunction(List).toEqual({})
		ViewModelParentModule2()
	end)
	ItFunction("a slot made open is built when createOptionalChild returns, also past the parent's first", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), SignalsModule (upval), ExpectFunction (upval)
		Callback()
		local List = {}
		local v2 = nil
		local config = {
			name = "Logged",
			viewModel = function(Context)
				-- upvalues: List (copy), v2 (copy)
				local Title = Context.inputs(false).title
				table.insert(List, `build {Title}`)
				Context.scope.onDispose(function()
					-- upvalues: List (upval), Title (copy)
					table.insert(List, `dispose {Title}`)
				end)
				
				if v2 then
					v2(Context.inputs(false))
				end
				return { name = Title, context = Context }
			end
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local Signal = SignalsModule.createSignal(true)
		local Title = "A"
		ExpectFunction(ViewModelParentModule.createOptionalChild(config, function(p1)
			-- upvalues: Signal (copy), Title (copy)
			return if Signal(p1 or false) then { title = Title } else nil
		end)(false).name).toBe("A")
		local Title1 = "B"
		ExpectFunction(ViewModelParentModule.createOptionalChild(config, function(p1)
			-- upvalues: Signal (copy), Title1 (copy)
			return if Signal(p1 or false) then { title = Title1 } else nil
		end)(false).name).toBe("B")
		ViewModelParentModule2()
	end)
	ItFunction("a child's build that opens an earlier slot opens it in the same flush", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), ExpectFunction (upval)
		Callback()
		local List = {}
		local Signal, Signal2 = SignalsModule.createSignal(false)
		local Signal1, Signal2_1 = SignalsModule.createSignal(false)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local v2 = nil
		local config = {
			name = "Logged",
			viewModel = function(Context)
				-- upvalues: List (copy), v2 (copy)
				local Title = Context.inputs(false).title
				table.insert(List, `build {Title}`)
				Context.scope.onDispose(function()
					-- upvalues: List (upval), Title (copy)
					table.insert(List, `dispose {Title}`)
				end)
				
				if v2 then
					v2(Context.inputs(false))
				end
				return { name = Title, context = Context }
			end
		}
		local Title = "A"
		local OptionalChild = ViewModelParentModule.createOptionalChild(config, function(p1)
			-- upvalues: Signal (copy), Title (copy)
			return if Signal(p1 or false) then { title = Title } else nil
		end)
		
		local function v118()
			-- upvalues: Signal2 (copy)
			Signal2(true)
		end
		
		local Title1 = "B"
		ViewModelParentModule.createOptionalChild({
			name = "Logged",
			viewModel = function(Context)
				-- upvalues: List (copy), v118 (copy)
				local Title = Context.inputs(false).title
				table.insert(List, `build {Title}`)
				Context.scope.onDispose(function()
					-- upvalues: List (upval), Title (copy)
					table.insert(List, `dispose {Title}`)
				end)
				
				if v118 then
					v118(Context.inputs(false))
				end
				return { name = Title, context = Context }
			end
		}, function(p1)
			-- upvalues: Signal1 (copy), Title1 (copy)
			return if Signal1(p1 or false) then { title = Title1 } else nil
		end)
		Signal2_1(true)
		ExpectFunction(OptionalChild(false).name).toBe("A")
		ExpectFunction(List).toEqual({ "build B", "build A" })
		ViewModelParentModule2()
	end)
end)
DescribeFunction("default-focus rule per instance (F1)", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateViewModelParentModule (copy), CountNodesModule (copy), config (copy), Definition1 (copy), ExpectFunction (copy), SignalsModule (copy), GcProbeModule (copy)
	ItFunction("a child creates no rule signal (with or without a rule from its build); a rule set later still moves the focus target", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), config (upval), Definition1 (upval), ExpectFunction (upval), SignalsModule (upval)
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local Child = nil
		ExpectFunction((CountNodesModule(function()
			-- upvalues: Child (ref), ViewModelParentModule (copy), config (upval), Definition1 (upval)
			Child = ViewModelParentModule.createChild(config, function()
				return { title = "A" }
			end)
			ViewModelParentModule.createChild(Definition1, function()
				return { title = "B" }
			end)
		end))).toEqual({ computeds = 0, signals = 0, effects = 0 })
		local ChildResult = Child(false)
		ViewModelParentModule.defaultFocus({ target = Child })
		local DefaultFocusTargetResults = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: DefaultFocusTargetResults (copy), ViewModelParentModule (copy)
			table.insert(DefaultFocusTargetResults, ViewModelParentModule.defaultFocusTarget(p1) or "none")
		end)
		ChildResult.context.defaultFocus({
			target = function(_)
				return nil
			end
		})
		ExpectFunction(DefaultFocusTargetResults).toEqual({ ChildResult, "none" })
		Effect()
		ViewModelParentModule2()
	end)
	ItFunction("a disposed child with a rule is collected while the host lives", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), GcProbeModule (upval), config (upval), ExpectFunction (upval)
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local WatchResult = GcProbeModule.watch(ViewModelParentModule.createChild(config, function()
			return { title = "A" }
		end)(false))
		ViewModelParentModule2()
		WatchResult.waitUntilCollected()
		ExpectFunction(WatchResult.isAlive()).toBe(false)
	end)
end)
DescribeFunction("a grandchild over a static child's inputs", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateViewModelParentModule (copy), Definition1 (copy), CountNodesModule (copy), ExpectFunction (copy)
	ItFunction("builds no node more than a grandchild with fixed inputs", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), Definition1 (upval), CountNodesModule (upval), ExpectFunction (upval)
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		
		local function Derived(Context)
			-- upvalues: Definition1 (upval)
			Context.createChild(Definition1, function(p1)
				-- upvalues: Context (copy)
				return { title = Context.inputs(p1).title }
			end)
			
			return {
				context = Context,
				titleRuns = function(): number
					return 0
				end
			}
		end
		
		local function Fixed(Context)
			-- upvalues: Definition1 (upval)
			Context.createChild(Definition1, function()
				return { title = "A" }
			end)
			
			return {
				context = Context,
				titleRuns = function(): number
					return 0
				end
			}
		end
		
		ExpectFunction((CountNodesModule(function()
			-- upvalues: ViewModelParentModule (copy), Derived (copy)
			ViewModelParentModule.createChild({ name = "Derived", viewModel = Derived }, function()
				return { title = "A" }
			end)
		end))).toEqual((CountNodesModule(function()
			-- upvalues: ViewModelParentModule (copy), Fixed (copy)
			ViewModelParentModule.createChild({ name = "Fixed", viewModel = Fixed }, function()
				return { title = "A" }
			end)
		end)))
		ViewModelParentModule2()
	end)
end)
DescribeFunction("a child over a static sibling's getter", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateViewModelParentModule (copy), Definition1 (copy), CountNodesModule (copy), ExpectFunction (copy)
	ItFunction("builds no node", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), Definition1 (upval), CountNodesModule (upval), ExpectFunction (upval)
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local Child = ViewModelParentModule.createChild(Definition1, function()
			return { title = "A" }
		end)
		ExpectFunction((CountNodesModule(function()
			-- upvalues: ViewModelParentModule (copy), Definition1 (upval), Child (copy)
			ViewModelParentModule.createChild(Definition1, function(p1)
				-- upvalues: Child (upval)
				return { title = Child(p1).context.peekInputs().title }
			end)
		end))).toEqual({ computeds = 0, signals = 0, effects = 0 })
		ViewModelParentModule2()
	end)
end)
DescribeFunction("unkeyed single child (F2)", function()
	-- upvalues: ItFunction (copy), Callback (copy), SignalsModule (copy), CreateViewModelParentModule (copy), CountNodesModule (copy), Definition1 (copy), ExpectFunction (copy)
	ItFunction("an unkeyed createChild over changing inputs watches nothing; its inputs still follow", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), Definition1 (upval), ExpectFunction (upval)
		Callback()
		local A, A2 = SignalsModule.createSignal({ title = "A" })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local Child = nil
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: Child (ref), ViewModelParentModule (copy), Definition1 (upval), A (copy)
			Child = ViewModelParentModule.createChild(Definition1, A)
		end)
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: ViewModelParentModule (copy), Definition1 (upval)
			ViewModelParentModule.createChild(Definition1, function()
				return { title = "A" }
			end)
		end)
		ExpectFunction(CountNodesModuleResult).toEqual({
			computeds = CountNodesModuleResult1.computeds + 1,
			signals = CountNodesModuleResult1.signals,
			effects = CountNodesModuleResult1.effects
		})
		local ChildResult = Child(false)
		A2({ title = "B" })
		ExpectFunction(Child(false)).toBe(ChildResult)
		ExpectFunction(ChildResult.context.inputs(false).title).toBe("B")
		ViewModelParentModule2()
	end)
end)
DescribeFunction("attached blocks per instance (F3)", function()
	-- upvalues: ItFunction (copy), Callback (copy), SignalsModule (copy), CreateViewModelParentModule (copy), Definition1 (copy), CountNodesModule (copy), ExpectFunction (copy)
	ItFunction("a ViewModel's whileAttached blocks share one effect; each starts, stops and restarts with attach", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), Definition1 (upval), CountNodesModule (upval), ExpectFunction (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = Signal })
		local v1 = ViewModelParentModule.createChild(Definition1, function()
			return { title = "A" }
		end)(false)
		local List = {}
		
		local function _(p1)
			-- upvalues: List (copy)
			return function(_)
				-- upvalues: List (upval), p1 (copy)
				table.insert(List, `start {p1}`)
				
				return function()
					-- upvalues: List (upval), p1 (upval)
					table.insert(List, `stop {p1}`)
				end
			end
		end
		
		ExpectFunction((CountNodesModule(function()
			-- upvalues: v1 (copy), List (copy)
			local v2 = "a"
			v1.context.whileAttached(function(_)
				-- upvalues: List (upval), v2 (copy)
				table.insert(List, `start {v2}`)
				
				return function()
					-- upvalues: List (upval), v2 (upval)
					table.insert(List, `stop {v2}`)
				end
			end)
			local v3 = "b"
			v1.context.whileAttached(function(_)
				-- upvalues: List (upval), v3 (copy)
				table.insert(List, `start {v3}`)
				
				return function()
					-- upvalues: List (upval), v3 (upval)
					table.insert(List, `stop {v3}`)
				end
			end)
			local v4 = "c"
			v1.context.whileAttached(function(_)
				-- upvalues: List (upval), v4 (copy)
				table.insert(List, `start {v4}`)
				
				return function()
					-- upvalues: List (upval), v4 (upval)
					table.insert(List, `stop {v4}`)
				end
			end)
		end))).toEqual({ computeds = 0, signals = 0, effects = 1 })
		Signal2(false)
		local v2 = "d"
		v1.context.whileAttached(function(_)
			-- upvalues: List (copy), v2 (copy)
			table.insert(List, `start {v2}`)
			
			return function()
				-- upvalues: List (upval), v2 (upval)
				table.insert(List, `stop {v2}`)
			end
		end)
		Signal2(true)
		local v3 = "e"
		v1.context.whileAttached(function(_)
			-- upvalues: List (copy), v3 (copy)
			table.insert(List, `start {v3}`)
			
			return function()
				-- upvalues: List (upval), v3 (upval)
				table.insert(List, `stop {v3}`)
			end
		end)
		ViewModelParentModule2()
		ExpectFunction(List).toEqual({
			"start a", "start b", "start c", "stop c", "stop b", "stop a", "start a",
			"start b", "start c", "start d", "start e", "stop e", "stop d", "stop c",
			"stop b", "stop a"
		})
	end)
end)
DescribeFunction("context closures per instance (F4)", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateViewModelParentModule (copy), Definition1 (copy), ExpectFunction (copy)
	ItFunction("a context makes each closure field on its first read and keeps it", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), Definition1 (upval), ExpectFunction (upval)
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local Context = ViewModelParentModule.createChild(Definition1, function()
			return { title = "A" }
		end)(false).context
		
		local function _(): number
			-- upvalues: Context (copy)
			local Count = 0
			
			for _, value in Context do
				if type(value) == "function" then
					Count += 1
				end
			end
			return Count
		end
		
		local Flag = 0
		
		for _, value in Context do
			if type(value) == "function" then
				Flag += 1
			end
		end
		ExpectFunction(Flag).toBe(4)
		ExpectFunction(Context.defer).toBe(Context.defer)
		local Callback1 = ExpectFunction
		local Count = 0
		
		for _, value1 in Context do
			if type(value1) == "function" then
				Count += 1
			end
		end
		Callback1(Count).toBe(5)
		Flag = false
		Context.whileAttached(function()
			-- upvalues: Flag (ref)
			Flag = true
			
			return nil
		end)
		ExpectFunction(Flag).toBe(true)
		local Count1 = 0
		
		for _, value2 in Context do
			if type(value2) == "function" then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(6)
		ExpectFunction(Context.navPlacement(false)).toBeNil()
		ExpectFunction(Context.notAField).toBeNil()
		local Count2 = 0
		
		for _, value3 in Context do
			if type(value3) == "function" then
				Count2 += 1
			end
		end
		ExpectFunction(Count2).toBe(6)
		
		for _, value4 in {
			"createChild",
			"createOptionalChild",
			"createChildren",
			"defaultFocus",
			"defaultFocusRef"
		} do
			ExpectFunction((type(Context[value4]))).toBe("function")
		end
		local Count3 = 0
		
		for _, value5 in Context do
			if type(value5) == "function" then
				Count3 += 1
			end
		end
		ExpectFunction(Count3).toBe(11)
		ViewModelParentModule2()
	end)
end)
DescribeFunction("a slot checked by the watcher that built its parent", function()
	-- upvalues: StableInputsOptionsResult (copy), ItFunction (copy), Callback (copy), CreateViewModelParentModule (copy), SignalsModule (copy), CountNodesModule (copy), ExpectFunction (copy)
	local function definitions(List)
		-- upvalues: StableInputsOptionsResult (upval)
		local config = {
			name = "Inner",
			key = function(p1)
				return p1.id
			end,
			viewModel = function(p1)
				-- upvalues: List (copy)
				local InputsResult = p1.inputs(false)
				table.insert(List, `build {InputsResult.id}`)
				p1.scope.onDispose(function()
					-- upvalues: List (upval), InputsResult (copy)
					table.insert(List, `dispose {InputsResult.id}`)
				end)
				
				return { title = InputsResult.title }
			end
		}
		
		return {
			name = "Outer",
			key = function(p1)
				return p1.id
			end,
			viewModel = function(p1)
				-- upvalues: List (copy), config (copy), StableInputsOptionsResult (upval)
				local Id = p1.inputs(false).id
				table.insert(List, `build {Id}`)
				p1.scope.onDispose(function()
					-- upvalues: List (upval), Id (copy)
					table.insert(List, `dispose {Id}`)
				end)
				
				return {
					title = Id,
					inner = p1.createOptionalChild(config, function(p2)
						-- upvalues: p1 (copy)
						return p1.inputs(p2).inner
					end, StableInputsOptionsResult)
				}
			end
		}
	end
	
	ItFunction("joins that watcher (no signal or effect of its own), rebuilds on a key change and drops out with its parent", function()
		-- upvalues: Callback (upval), definitions (copy), CreateViewModelParentModule (upval), SignalsModule (upval), StableInputsOptionsResult (upval), CountNodesModule (upval), ExpectFunction (upval)
		Callback()
		local t = {}
		local DefinitionsResult = definitions(t)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		ViewModelParentModule.createOptionalChild(definitions({}), SignalsModule.createSignal(nil), StableInputsOptionsResult)
		local Signal, Signal2 = SignalsModule.createSignal({ id = "a", inner = { id = "x", title = "X" } })
		local OptionalChild = nil
		ExpectFunction((CountNodesModule(function()
			-- upvalues: OptionalChild (ref), ViewModelParentModule (copy), DefinitionsResult (copy), Signal (copy), StableInputsOptionsResult (upval)
			OptionalChild = ViewModelParentModule.createOptionalChild(DefinitionsResult, Signal, StableInputsOptionsResult)
		end))).toEqual({ computeds = 0, signals = 0, effects = 0 })
		local OptionalChildResult = OptionalChild(false)
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: OptionalChildResult (copy), List (copy)
			local InnerResult = OptionalChildResult.inner(p1)
			local Title = if InnerResult then InnerResult.title else "none"
			
			if List[#List] ~= Title then
				table.insert(List, Title)
			end
		end)
		Signal2({ id = "a", inner = { id = "y", title = "Y" } })
		ExpectFunction(OptionalChild(false)).toBe(OptionalChildResult)
		ExpectFunction(OptionalChildResult.inner(false).title).toBe("Y")
		Signal2({ id = "b", inner = { id = "z", title = "Z" } })
		local OptionalChildResult1 = OptionalChild(false)
		ExpectFunction(OptionalChildResult1).never.toBe(OptionalChildResult)
		ExpectFunction(OptionalChildResult1.inner(false).title).toBe("Z")
		Signal2({ id = "b", inner = { id = "w", title = "W" } })
		ExpectFunction(t).toEqual({
			"build a", "build x", "dispose x", "build y", "dispose y", "dispose a",
			"build b", "build z", "dispose z", "build w"
		})
		ExpectFunction(List).toEqual({ "X", "Y" })
		Effect()
		Signal2(nil)
		ExpectFunction(OptionalChild(false)).toBeNil()
		ExpectFunction({ t[11], t[12] }).toEqual({ "dispose w", "dispose b" })
		ViewModelParentModule2()
	end)
end)