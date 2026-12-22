local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local DeclaresFocusModule = require(Parent.PageRuntime.declaresFocus)
local DefaultFocusRefBoxOfModule = require(Parent.PageRuntime.defaultFocusRefBoxOf)
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local PlatformFlagsModule = require(Parent.PlatformFlags.PlatformFlags)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local ViewModelParentModule = require(Parent.PageRuntime.viewModelParent)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Signal, Signal2 = SignalsModule.createSignal(0)
local config = { live = 0, connects = 0 }

local function Item(Context)
	-- upvalues: SignalsModule (copy), config (copy)
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local Flag = false
	Context.scope.onDispose(function()
		-- upvalues: Flag (ref)
		Flag = true
	end)
	Context.whileAttached(function(p1)
		-- upvalues: config (upval)
		config.live += 1
		config.connects += 1
		p1.onDispose(function()
			-- upvalues: config (upval)
			config.live -= 1
		end)
	end)
	
	return {
		label = SignalsModule.createComputed(function(p1)
			-- upvalues: Context (copy)
			return Context.inputs(p1).label
		end),
		attached = Context.attached,
		expanded = Signal,
		setExpanded = Signal2,
		context = Context,
		disposed = function()
			-- upvalues: Flag (ref)
			return Flag
		end
	}
end

local Definition = {
	name = "Item",
	viewModel = Item,
	key = function(p1)
		return p1.id
	end
}
local config1 = { name = "Item", viewModel = Item }

local function resource()
	-- upvalues: CreatePageFunction (copy), JsonAdapterModule (copy)
	return (CreatePageFunction({
		definition = table.freeze({ name = "Games", title = "Games" }),
		adapter = JsonAdapterModule
	}))
end

local function pathsOf(Children)
	local List = {}
	
	for _, child in Children do
		table.insert(List, `{child.name}/{child.key}`)
	end
	return List
end

local v1 = nil
DescribeFunction("ownership", function()
	-- upvalues: ItFunction (copy), Callback (copy), SignalsModule (copy), CreatePageViewModelModule (copy), resource (copy), Definition (copy), GetFunction (copy), ExpectFunction (copy), pathsOf (copy), CreateViewModelParentModule (copy), config1 (copy), ViewModelParentModule (copy), Item (copy), PlatformFlagsModule (copy), SignalsExperimentalModule (copy), v1 (ref)
	ItFunction("child: one child in the parent's tree, inputs at once, a key change is a fresh child, disposal ends it", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreatePageViewModelModule (upval), resource (upval), Definition (upval), GetFunction (upval), ExpectFunction (upval), pathsOf (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal({ id = "first", label = "A" })
		local Child = nil
		local _, PageViewModelModule2 = CreatePageViewModelModule({
			entryKey = "entry-1",
			resource = resource(),
			create = function(p1)
				-- upvalues: Child (ref), Definition (upval), Signal (copy)
				Child = p1.createChild(Definition, Signal)
				
				return {}
			end
		})
		local Entry1 = GetFunction().roots()["entry-1"]
		local ChildResult = Child(false)
		ExpectFunction((pathsOf(Entry1.children))).toEqual({ "Item/first" })
		ExpectFunction(Entry1.children[1].viewModel).toBe(ChildResult)
		Signal2({ id = "first", label = "A2" })
		ExpectFunction(Child(false)).toBe(ChildResult)
		ExpectFunction(ChildResult.label(false)).toBe("A2")
		Signal2({ id = "second", label = "B" })
		local ChildResult1 = Child(false)
		ExpectFunction(ChildResult1).never.toBe(ChildResult)
		ExpectFunction(ChildResult.disposed()).toBe(true)
		ExpectFunction(ChildResult.label(false)).toBe("A2")
		ExpectFunction(ChildResult1.label(false)).toBe("B")
		ExpectFunction((pathsOf(Entry1.children))).toEqual({ "Item/second" })
		PageViewModelModule2()
		ExpectFunction(ChildResult1.disposed()).toBe(true)
		ExpectFunction(GetFunction().roots()["entry-1"]).toBeNil()
	end)
	ItFunction("createOptionalChild: disposed when its inputs go nil, created fresh when they return", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), config1 (upval), ExpectFunction (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local OptionalChild = ViewModelParentModule.createOptionalChild(config1, Signal)
		ExpectFunction(OptionalChild(false)).toBeNil()
		Signal2({ id = "first", label = "A" })
		local OptionalChildResult = OptionalChild(false)
		OptionalChildResult.setExpanded(true)
		Signal2(nil)
		ExpectFunction(OptionalChild(false)).toBeNil()
		ExpectFunction(OptionalChildResult.disposed()).toBe(true)
		Signal2({ id = "first", label = "A" })
		local OptionalChildResult1 = OptionalChild(false)
		ExpectFunction(OptionalChildResult1).never.toBe(OptionalChildResult)
		ExpectFunction(OptionalChildResult1.expanded(false)).toBe(false)
		ViewModelParentModule2()
		ExpectFunction(OptionalChildResult1.disposed()).toBe(true)
	end)
	ItFunction("createOptionalChild: inputs that throw on a write are reported, never raised, and the child is kept", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), config1 (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local OptionalChild = ViewModelParentModule.createOptionalChild(config1, function(p1)
			-- upvalues: Signal (copy)
			local SignalResult = Signal(p1)
			assert(SignalResult == nil or SignalResult.label ~= "bad", "inputs failed")
			
			return SignalResult
		end)
		Signal2({ id = "first", label = "A" })
		local OptionalChildResult = OptionalChild(false)
		ExpectFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({ id = "first", label = "bad" })
		end).never.toThrow()
		local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
		ExpectFunction(#TakeReportedErrorsResult).toBe(1)
		ExpectFunction(TakeReportedErrorsResult[1]).toContain("inputs failed")
		ExpectFunction(OptionalChild(false)).toBe(OptionalChildResult)
		ExpectFunction(OptionalChildResult.disposed()).toBe(false)
		local Signal1, Signal2_1 = SignalsModule.createSignal(0)
		local Count = 0
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: Signal1 (copy), Count (ref)
			Signal1(p1)
			Count += 1
		end)
		Signal2_1(1)
		ExpectFunction(Count).toBe(2)
		Signal2({ id = "first", label = "B" })
		ExpectFunction(OptionalChild(false)).toBe(OptionalChildResult)
		ExpectFunction(OptionalChildResult.label(false)).toBe("B")
		Signal2(nil)
		ExpectFunction(OptionalChild(false)).toBeNil()
		ExpectFunction(CallbackResult.takeReportedErrors()).toEqual({})
		Effect()
		ViewModelParentModule2()
	end)
	ItFunction("createOptionalChild: stable inputs that throw on a write are reported, never raised, and the child is kept", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), config1 (upval), ViewModelParentModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local ViewModelParentModule1, ViewModelParentModule2 = CreateViewModelParentModule()
		local OptionalChild = ViewModelParentModule1.createOptionalChild(config1, function(p1)
			-- upvalues: Signal (copy)
			local SignalResult = Signal(p1)
			assert(SignalResult == nil or SignalResult.label ~= "bad", "inputs failed")
			
			return SignalResult
		end, ViewModelParentModule.stableInputsOptions())
		Signal2({ id = "first", label = "A" })
		local OptionalChildResult = OptionalChild(false)
		ExpectFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({ id = "first", label = "bad" })
		end).never.toThrow()
		local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
		ExpectFunction(#TakeReportedErrorsResult).toBe(1)
		ExpectFunction(TakeReportedErrorsResult[1]).toContain("inputs failed")
		ExpectFunction(OptionalChild(false)).toBe(OptionalChildResult)
		ExpectFunction(OptionalChildResult.disposed()).toBe(false)
		Signal2({ id = "first", label = "B" })
		ExpectFunction(OptionalChild(false)).toBe(OptionalChildResult)
		ExpectFunction(OptionalChildResult.label(false)).toBe("B")
		ExpectFunction(CallbackResult.takeReportedErrors()).toEqual({})
		ViewModelParentModule2()
	end)
	ItFunction("createOptionalChild: a kept child's effect reading inputs that throw keeps the last value, reported", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), config1 (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local OptionalChild = ViewModelParentModule.createOptionalChild(config1, function(p1)
			-- upvalues: Signal (copy)
			local SignalResult = Signal(p1)
			assert(SignalResult == nil or SignalResult.label ~= "bad", "inputs failed")
			
			return SignalResult
		end)
		Signal2({ id = "first", label = "A" })
		local OptionalChildResult = OptionalChild(false)
		local LabelResult = ""
		local Label = ""
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: LabelResult (ref), OptionalChildResult (copy)
			LabelResult = OptionalChildResult.label(p1)
		end)
		local Effect1: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: Label (ref), OptionalChildResult (copy)
			Label = OptionalChildResult.context.inputs(p1).label
		end)
		ExpectFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({ id = "first", label = "bad" })
		end).never.toThrow()
		ExpectFunction(LabelResult).toBe("A")
		ExpectFunction(Label).toBe("A")
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBeGreaterThan(0)
		Signal2({ id = "first", label = "B" })
		ExpectFunction(LabelResult).toBe("B")
		ExpectFunction(Label).toBe("B")
		ExpectFunction(CallbackResult.takeReportedErrors()).toEqual({})
		Effect()
		Effect1()
		ViewModelParentModule2()
	end)
	ItFunction("createOptionalChild: inputs that throw when the new child's inputs are read are reported, with no child", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), config1 (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local Count = 0
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local OptionalChild = ViewModelParentModule.createOptionalChild(config1, function(p1)
			-- upvalues: Signal (copy), Count (ref)
			local SignalResult = Signal(p1)
			
			if SignalResult ~= nil then
				Count += 1
				assert(Count ~= 2, "second read failed")
			end
			return SignalResult
		end)
		ExpectFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({ id = "first", label = "A" })
		end).never.toThrow()
		local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
		ExpectFunction(#TakeReportedErrorsResult).toBe(1)
		ExpectFunction(TakeReportedErrorsResult[1]).toContain("second read failed")
		ExpectFunction(OptionalChild(false)).toBeNil()
		Signal2(nil)
		Signal2({ id = "first", label = "B" })
		ExpectFunction(OptionalChild(false).label(false)).toBe("B")
		ExpectFunction(CallbackResult.takeReportedErrors()).toEqual({})
		ViewModelParentModule2()
	end)
	ItFunction("createOptionalChild: inputs that throw after the child left (inputs nil) never escape a write", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), config1 (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local OptionalChild = ViewModelParentModule.createOptionalChild(config1, function(p1)
			-- upvalues: Signal (copy)
			local SignalResult = Signal(p1)
			assert(SignalResult == nil or SignalResult.label ~= "bad", "inputs failed")
			
			return SignalResult
		end)
		Signal2({ id = "first", label = "A" })
		Signal2(nil)
		ExpectFunction(OptionalChild(false)).toBeNil()
		ExpectFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({ id = "first", label = "bad" })
		end).never.toThrow()
		ExpectFunction(OptionalChild(false)).toBeNil()
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBeGreaterThan(0)
		Signal2({ id = "first", label = "B" })
		ExpectFunction(OptionalChild(false).label(false)).toBe("B")
		ViewModelParentModule2()
	end)
	ItFunction("createOptionalChild: inputs that throw after the child's build threw never escape a write", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Throwing = ViewModelParentModule.createOptionalChild({
			name = "Throwing",
			viewModel = function(_)
				error("factory failed", 0)
			end
		}, function(p1)
			-- upvalues: Signal (copy)
			local SignalResult = Signal(p1)
			assert(SignalResult == nil or SignalResult.label ~= "bad", "inputs failed")
			
			return SignalResult
		end)
		Signal2({ id = "first", label = "A" })
		ExpectFunction(Throwing(false)).toBeNil()
		ExpectFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({ id = "first", label = "bad" })
		end).never.toThrow()
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBeGreaterThan(0)
		ViewModelParentModule2()
	end)
	ItFunction("children: reconciles add, keep and remove in one batch, and a changed definition is a fresh child", function()
		-- upvalues: Callback (upval), SignalsModule (upval), Item (upval), CreatePageViewModelModule (upval), resource (upval), config1 (upval), GetFunction (upval), ExpectFunction (upval), pathsOf (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal({
			{ id = "first", label = "A" },
			{ id = "second", label = "B" }
		})
		local First = { name = "Other", viewModel = Item }
		local t = {}
		local Callback2 = nil
		local Callback1 = nil
		local _, PageViewModelModule2 = CreatePageViewModelModule({
			entryKey = "entry-1",
			resource = resource(),
			create = function(p1)
				-- upvalues: Callback2 (ref), Callback1 (ref), Signal (copy), t (copy), config1 (upval)
				Callback2, Callback1 = p1.createChildren(Signal, {
					identity = function(p2)
						return p2.id
					end,
					definition = function(p2)
						-- upvalues: t (upval), config1 (upval)
						return t[p2.id] or config1
					end,
					inputs = function(p2)
						return p2
					end
				})
				
				return {}
			end
		})
		local Entry1 = GetFunction().roots()["entry-1"]
		local First1 = Callback1("first")
		ExpectFunction((pathsOf(Entry1.children))).toEqual({ "Item/first", "Item/second" })
		Signal2({
			{ id = "first", label = "A2" },
			{ id = "third", label = "C" }
		})
		ExpectFunction(Callback1("first")).toBe(First1)
		ExpectFunction(First1.label(false)).toBe("A2")
		local Identities = {}
		
		for _, value in Callback2(false) do
			table.insert(Identities, value.identity)
		end
		ExpectFunction(Identities).toEqual({ "first", "third" })
		ExpectFunction(Callback1("second")).toBeNil()
		ExpectFunction((pathsOf(Entry1.children))).toEqual({ "Item/first", "Item/third" })
		t.first = First
		Signal2({
			{ id = "first", label = "A3" },
			{ id = "third", label = "C" }
		})
		ExpectFunction(First1.disposed()).toBe(true)
		ExpectFunction(Callback1("first").label(false)).toBe("A3")
		ExpectFunction((pathsOf(Entry1.children))).toEqual({ "Item/third", "Other/first" })
		local Third = Callback1("third")
		PageViewModelModule2()
		ExpectFunction(Third.disposed()).toBe(true)
	end)
	ItFunction("children: a source written mid-reconcile updates the kept slot and never re-enters the reconcile", function()
		-- upvalues: Callback (upval), SignalsModule (upval), Item (upval), CreateViewModelParentModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local B, B2 = SignalsModule.createSignal("B")
		local Computed = SignalsModule.createComputed(function(p1)
			-- upvalues: B (copy)
			local BResult = B(p1)
			
			return if BResult == "B" then { { id = "second", label = BResult } } else {
				{ id = "second", label = BResult },
				{ id = "first", label = "A" }
			}
		end)
		local Ids = {}
		local v2 = nil
		
		local function v113(): number
			return 0
		end
		
		local Definition = {
			name = "Writer",
			viewModel = function(Context)
				-- upvalues: Item (upval), Ids (copy), B2 (copy), v2 (ref), v113 (ref)
				local ItemResult = Item(Context)
				local Id = Context.inputs(false).id
				table.insert(Ids, Id)
				
				if Id == "first" then
					B2("B3")
					v2 = v113()
				end
				return ItemResult
			end
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Children, Children2 = ViewModelParentModule.createChildren(Computed, {
			identity = function(p1)
				return p1.id
			end,
			definition = Definition,
			inputs = function(p1)
				return p1
			end
		})
		
		v113 = function(): number
			-- upvalues: Children (copy)
			return #Children(false)
		end
		
		ExpectFunction(#Children(false)).toBe(1)
		local Second = Children2("second")
		B2("B2")
		ExpectFunction(#Children(false)).toBe(2)
		ExpectFunction(Ids).toEqual({ "second", "first" })
		ExpectFunction(v2).toBe(1)
		ExpectFunction(Children2("second")).toBe(Second)
		ExpectFunction(Second.label(false)).toBe("B3")
		
		for _, call in CallbackResult.calls do
			ExpectFunction(call.method).never.toBe("reportError")
		end
		ViewModelParentModule2()
	end)
	ItFunction("children: a source written by every pass makes at most two passes per reconcile", function()
		-- upvalues: Callback (upval), SignalsModule (upval), Item (upval), CreateViewModelParentModule (upval), ExpectFunction (upval), PlatformFlagsModule (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal(1)
		local Count = 1
		local List = {}
		local Computed = SignalsModule.createComputed(function(p1)
			-- upvalues: List (copy), Signal (copy)
			local List1 = {}
			table.insert(List, "d" .. Signal(p1))
			
			for i = 1, Signal(p1) do
				table.insert(List1, { label = "", id = tostring(i) })
			end
			return List1
		end)
		
		local function v128() end
		
		local Definition = {
			name = "Writer",
			viewModel = function(Context)
				-- upvalues: Item (upval), List (copy), Count (ref), Signal2 (copy), v128 (ref)
				local ItemResult = Item(Context)
				table.insert(List, "c" .. Context.inputs(false).id)
				
				if Count < 20 then
					Count += 1
					Signal2(Count)
					v128()
				end
				return ItemResult
			end
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Children: (any) -> () = ViewModelParentModule.createChildren(Computed, {
			identity = function(p2)
				return p2.id
			end,
			definition = Definition,
			inputs = function(p2)
				return p2
			end
		})
		
		v128 = function()
			-- upvalues: Children (copy)
			Children(false)
		end
		
		Children(false)
		
		local function _(): number
			-- upvalues: List (copy)
			local Count = 0
			
			for _, value in List do
				if string.sub(value, 1, 1) == "c" then
					Count += 1
				end
			end
			return Count
		end
		
		local Count1 = 0
		
		for _, value in List do
			if string.sub(value, 1, 1) == "c" then
				Count1 += 1
			end
		end
		ExpectFunction(Count1).toBe(if PlatformFlagsModule.FFlagPlatformFlagsAllOnProbe then 3 else 4)
		Count = 20
		Signal2(7)
		ExpectFunction(#Children(false)).toBe(7)
		ViewModelParentModule2()
	end)
	ItFunction("children: a reader that reads a child, then the list, in one run settles to the new inputs", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), Definition (upval), SignalsExperimentalModule (upval), ExpectFunction (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal({
			{ id = "first", label = "A" },
			{ id = "second", label = "B" }
		})
		local Signal1, Signal2_1 = SignalsModule.createSignal(false)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Children, Children2 = ViewModelParentModule.createChildren(Signal, {
			identity = function(p2)
				return p2.id
			end,
			definition = Definition,
			inputs = function(p2)
				return p2
			end
		})
		local First = Children2("first")
		local Second = Children2("second")
		local Computed = SignalsModule.createComputed(function(p2): string
			-- upvalues: First (copy)
			return First.label(p2) .. "!"
		end)
		local Computed1 = SignalsModule.createComputed(function(p2)
			-- upvalues: Signal1 (copy), First (copy), Children (copy), Computed (copy)
			return if Signal1(p2) then {
				isWide = true,
				label = First.label(p2),
				count = #Children(p2),
				summary = Computed(p2)
			} else { isWide = false }
		end, function(p2, p3): boolean
			return p2.isWide == p3.isWide and (p2.label == p3.label and p2.summary == p3.summary) and p2.count == p3.count
		end)
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p2)
			-- upvalues: List (copy), Computed1 (copy)
			table.insert(List, Computed1(p2))
		end)
		local config = { first = {}, second = {} }
		local Effect1: () -> () = SignalsModule.createEffect(function(p2)
			-- upvalues: config (copy), First (copy)
			table.insert(config.first, First.label(p2))
		end)
		local Effect2: () -> () = SignalsModule.createEffect(function(p2)
			-- upvalues: config (copy), Second (copy)
			table.insert(config.second, Second.label(p2))
		end)
		SignalsExperimentalModule.batch(function()
			-- upvalues: Signal2_1 (copy), Signal2 (copy)
			Signal2_1(true)
			Signal2({
				{ id = "first", label = "A2" },
				{ id = "second", label = "B" }
			})
		end)
		ExpectFunction(List).toEqual({
			{ isWide = false },
			{ isWide = true, label = "A2", count = 2, summary = "A2!" }
		})
		ExpectFunction(Computed1(false)).toEqual({ isWide = true, label = "A2", count = 2, summary = "A2!" })
		ExpectFunction(config).toEqual({ first = { "A", "A2" }, second = { "B" } })
		Effect()
		Effect1()
		Effect2()
		ViewModelParentModule2()
	end)
	ItFunction("children: an untracked read right after a source write, with no flush between, sees the reconciled children", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreatePageViewModelModule (upval), resource (upval), Definition (upval), SignalsExperimentalModule (upval), ExpectFunction (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal({ { id = "first", label = "A" } })
		local Callback2 = nil
		local Callback1 = nil
		local _, PageViewModelModule2 = CreatePageViewModelModule({
			entryKey = "entry-1",
			resource = resource(),
			create = function(p2)
				-- upvalues: Callback2 (ref), Callback1 (ref), Signal (copy), Definition (upval)
				Callback2, Callback1 = p2.createChildren(Signal, {
					identity = function(p3)
						return p3.id
					end,
					definition = Definition,
					inputs = function(p3)
						return p3
					end
				})
				
				return {}
			end
		})
		local First = Callback1("first")
		local LabelResults = {}
		local Count = 0
		SignalsExperimentalModule.batch(function()
			-- upvalues: Signal2 (copy), Callback1 (ref), LabelResults (copy), Count (ref), Callback2 (ref)
			Signal2({ { id = "second", label = "B" } })
			local Second = Callback1("second")
			LabelResults[1] = if Second then Second.label(false) else nil
			Count = #Callback2(false)
		end)
		ExpectFunction(LabelResults[1]).toBe("B")
		ExpectFunction(Count).toBe(1)
		ExpectFunction(First.disposed()).toBe(true)
		ExpectFunction(Callback1("first")).toBeNil()
		PageViewModelModule2()
	end)
	ItFunction("children: a reconcile that throws with nothing reading it is reported once at the flush, and effects still run", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreatePageViewModelModule (upval), resource (upval), Definition (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Signal, Signal2 = SignalsModule.createSignal({ { id = "first", label = "A" } })
		local _, PageViewModelModule2 = CreatePageViewModelModule({
			entryKey = "entry-1",
			resource = resource(),
			create = function(p2)
				-- upvalues: Signal (copy), Definition (upval)
				p2.createChildren(Signal, {
					identity = function(p3)
						return p3.id
					end,
					definition = Definition,
					inputs = function(p3)
						return p3
					end
				})
				
				return {}
			end
		})
		ExpectFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({
				{ id = "first", label = "A" },
				{ id = "first", label = "A" }
			})
		end).never.toThrow()
		local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
		ExpectFunction(#TakeReportedErrorsResult).toBe(1)
		ExpectFunction(TakeReportedErrorsResult[1]).toContain("duplicate identity first")
		local Signal1, Signal2_1 = SignalsModule.createSignal(0)
		local Count = 0
		local Effect: () -> () = SignalsModule.createEffect(function(p2)
			-- upvalues: Signal1 (copy), Count (ref)
			Signal1(p2)
			Count += 1
		end)
		Signal2_1(1)
		ExpectFunction(Count).toBe(2)
		ExpectFunction(CallbackResult.takeReportedErrors()).toEqual({})
		Effect()
		PageViewModelModule2()
	end)
	ItFunction("children: a throw while reading a later entry still reconciles the entries before it", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), Definition (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Signal, Signal2 = SignalsModule.createSignal({ { id = "first", label = "A" } })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local _, Children2 = ViewModelParentModule.createChildren(Signal, {
			identity = function(p2)
				assert(p2.id ~= "bad", "bad identity")
				
				return p2.id
			end,
			definition = Definition,
			inputs = function(p2)
				return p2
			end
		})
		ExpectFunction(Children2("first")).toBeDefined()
		Signal2({
			{ id = "first", label = "A" },
			{ id = "second", label = "B" },
			{ id = "bad", label = "C" }
		})
		ExpectFunction(Children2("second")).toBeDefined()
		ExpectFunction(Children2("bad")).toBeNil()
		local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
		ExpectFunction(#TakeReportedErrorsResult).toBe(1)
		ExpectFunction(TakeReportedErrorsResult[1]).toContain("bad identity")
		ViewModelParentModule2()
	end)
	ItFunction("children: a reconcile that throws is reported once, never raised to a read, and a later write reconciles again", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreatePageViewModelModule (upval), resource (upval), Definition (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Signal, Signal2 = SignalsModule.createSignal({ { id = "first", label = "A" } })
		local Callback2 = nil
		local Callback1 = nil
		local _, PageViewModelModule2 = CreatePageViewModelModule({
			entryKey = "entry-1",
			resource = resource(),
			create = function(p2)
				-- upvalues: Callback2 (ref), Callback1 (ref), Signal (copy), Definition (upval)
				Callback2, Callback1 = p2.createChildren(Signal, {
					identity = function(p3)
						return p3.id
					end,
					definition = Definition,
					inputs = function(p3)
						return p3
					end
				})
				
				return {}
			end
		})
		Signal2({
			{ id = "first", label = "A" },
			{ id = "first", label = "A" }
		})
		ExpectFunction(function()
			-- upvalues: Callback1 (ref)
			Callback1("first")
		end).never.toThrow()
		local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
		ExpectFunction(#TakeReportedErrorsResult).toBe(1)
		ExpectFunction(TakeReportedErrorsResult[1]).toContain("duplicate identity first")
		Signal2({ { id = "second", label = "B" } })
		ExpectFunction(Callback1("second").label(false)).toBe("B")
		ExpectFunction(#Callback2(false)).toBe(1)
		PageViewModelModule2()
	end)
	ItFunction("children: effects of signals a removed child's disposal writes run after the reconcile, seeing its result", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreatePageViewModelModule (upval), resource (upval), SignalsExperimentalModule (upval), ExpectFunction (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local Definition = {
			name = "Item",
			viewModel = function(p2)
				-- upvalues: Signal2 (copy)
				p2.scope.onDispose(function()
					-- upvalues: Signal2 (upval)
					Signal2(function(p3: number): number
						return p3 + 1
					end)
				end)
				
				return {}
			end,
			key = function(p2)
				return p2.id
			end
		}
		local Signal1, Signal2_1 = SignalsModule.createSignal({ { id = "first", label = "A" } })
		local Callback1 = nil
		local Callback2 = nil
		local _, PageViewModelModule2 = CreatePageViewModelModule({
			entryKey = "entry-1",
			resource = resource(),
			create = function(p2)
				-- upvalues: Callback1 (ref), Callback2 (ref), Signal1 (copy), Definition (copy)
				Callback1, Callback2 = p2.createChildren(Signal1, {
					identity = function(p3)
						return p3.id
					end,
					definition = Definition,
					inputs = function(p3)
						return p3
					end
				})
				
				return {}
			end
		})
		local Flag = false
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p2)
			-- upvalues: Signal (copy), List (copy), Flag (ref), Callback2 (ref), Callback1 (ref)
			if Signal(p2) > 0 then
				table.insert(List, {
					isInRead = Flag,
					first = Callback2("first") ~= nil,
					count = #Callback1(false)
				})
			end
		end)
		SignalsExperimentalModule.batch(function()
			-- upvalues: Signal2_1 (copy), Flag (ref), Callback2 (ref)
			Signal2_1({ { id = "second", label = "B" } })
			Flag = true
			Callback2("second")
			Flag = false
		end)
		ExpectFunction(List).toEqual({ { isInRead = false, first = false, count = 1 } })
		Effect()
		PageViewModelModule2()
	end)
	ItFunction("hands children the parent's entry fields, and nests them in the tree", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreatePageViewModelModule (upval), resource (upval), ExpectFunction (upval), Definition (upval), GetFunction (upval)
		Callback()
		local Page = {
			scrollStore = {},
			pullToRefresh = {},
			registrations = {},
			layoutStore = {},
			contentWidth = SignalsModule.createSignal(0),
			canvasPadding = SignalsModule.createSignal(0),
			canvasMargin = SignalsModule.createSignal(0),
			contentHeight = SignalsModule.createSignal(0),
			showLoading = SignalsModule.createSignal(false),
			hasWaitedForLoading = SignalsModule.createSignal(false),
			replacesBody = SignalsModule.createSignal(false)
		}
		local FocusFrames = {
			setPending = function()
				return function() end
			end
		}
		local Companion = {}
		local Section = nil
		local _, PageViewModelModule2 = CreatePageViewModelModule({
			entryKey = "entry-1",
			resource = resource(),
			page = Page,
			focusFrames = FocusFrames,
			companion = Companion,
			create = function(p2)
				-- upvalues: ExpectFunction (upval), Page (copy), Section (ref), Definition (upval), SignalsModule (upval)
				ExpectFunction(p2.entryKey).toBe("entry-1")
				ExpectFunction(p2.page).toBe(Page)
				Section = p2.createChild({
					name = "Section",
					viewModel = function(Context)
						-- upvalues: Definition (upval)
						return {
							inner = Context.createChild(Definition, Context.inputs),
							context = Context
						}
					end
				}, (SignalsModule.createSignal({ id = "x", label = "X" })))
				
				return {}
			end
		})
		local InnerResult = Section(false).inner(false)
		
		for _, value in { Section(false).context, InnerResult.context } do
			ExpectFunction(value.entryKey).toBe("entry-1")
			ExpectFunction(value.focusFrames).toBe(FocusFrames)
			ExpectFunction(value.companion).toBe(Companion)
			ExpectFunction(value.page).toBe(Page)
		end
		ExpectFunction(string.match(InnerResult.context.instanceKey, "^Item:%d+$")).never.toBeNil()
		ExpectFunction(GetFunction().find("entry-1", { "Section", "x" }).viewModel).toBe(InnerResult)
		PageViewModelModule2()
		ExpectFunction(InnerResult.disposed()).toBe(true)
	end)
	ItFunction("contentWidth: children read the parent's narrower width, their descendants inherit it, and levels compose", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), v1 (upval), ExpectFunction (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal(1200)
		local Signal1, Signal2_1 = SignalsModule.createSignal(700)
		local LayoutStore = {}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
			page = {
				scrollStore = {},
				pullToRefresh = {},
				registrations = {},
				layoutStore = LayoutStore,
				contentWidth = Signal,
				canvasPadding = SignalsModule.createSignal(0),
				canvasMargin = SignalsModule.createSignal(0),
				contentHeight = Signal1,
				showLoading = SignalsModule.createSignal(false),
				hasWaitedForLoading = SignalsModule.createSignal(false),
				replacesBody = SignalsModule.createSignal(false)
			}
		})
		v1 = {
			name = "Container",
			viewModel = function(p2)
				-- upvalues: SignalsModule (upval), v1 (upval)
				local ContentWidthFunction = p2.page.contentWidth
				
				return {
					page = p2.page,
					inner = p2.createOptionalChild(v1, SignalsModule.createComputed(function(p3)
						-- upvalues: p2 (copy)
						local Depth: number = p2.inputs(p3).depth
						
						return if Depth > 0 then { inset = 10, depth = Depth - 1 } else nil
					end), {
						contentWidth = SignalsModule.createComputed(function(p3)
							-- upvalues: ContentWidthFunction (copy), p2 (copy)
							return ContentWidthFunction(p3) - 2 * p2.inputs(p3).inset
						end)
					})
				}
			end
		}
		local Child = ViewModelParentModule.createChild(v1, (SignalsModule.createSignal({ inset = 16, depth = 2 })))
		local InnerResult = Child(false).inner(false)
		ExpectFunction(Child(false).page.contentWidth(false)).toBe(1200)
		ExpectFunction(InnerResult.page.contentWidth(false)).toBe(1168)
		ExpectFunction(InnerResult.page.layoutStore).toBe(LayoutStore)
		ExpectFunction(InnerResult.inner(false).page.contentWidth(false)).toBe(1148)
		Signal2(500)
		ExpectFunction(InnerResult.inner(false).page.contentWidth(false)).toBe(448)
		ExpectFunction(InnerResult.page.contentHeight(false)).toBe(700)
		ExpectFunction(InnerResult.inner(false).page.contentHeight(false)).toBe(700)
		Signal2_1(300)
		ExpectFunction(InnerResult.inner(false).page.contentHeight(false)).toBe(300)
		ViewModelParentModule2()
	end)
	ItFunction("transparent: a child with no tree node of its own, whose children register under its parent's", function()
		-- upvalues: Callback (upval), CreatePageViewModelModule (upval), resource (upval), Definition (upval), SignalsModule (upval), GetFunction (upval), ExpectFunction (upval), pathsOf (upval)
		Callback()
		local _, PageViewModelModule2 = CreatePageViewModelModule({
			entryKey = "entry-1",
			resource = resource(),
			create = function(p2)
				-- upvalues: Definition (upval), SignalsModule (upval)
				p2.createChild({
					name = "Wrapper",
					transparent = true,
					viewModel = function(p3)
						-- upvalues: Definition (upval)
						return { inner = p3.createChild(Definition, p3.inputs) }
					end
				}, (SignalsModule.createSignal({ id = "x", label = "X" })))
				
				return {}
			end
		})
		ExpectFunction((pathsOf(GetFunction().roots()["entry-1"].children))).toEqual({ "Item/x" })
		PageViewModelModule2()
		ExpectFunction(GetFunction().roots()["entry-1"]).toBeNil()
	end)
	ItFunction("defer: runs after the state change it follows, and not once the ViewModel is disposed", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), ExpectFunction (upval)
		Callback()
		local List = {}
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Deferring = ViewModelParentModule.createChild({
			name = "Deferring",
			viewModel = function(Context)
				-- upvalues: Signal (copy), List (copy)
				Context.scope.effect(function(p2)
					-- upvalues: Signal (upval), Context (copy), List (upval)
					local SignalResult: number = Signal(p2)
					
					if SignalResult > 0 then
						Context.defer(function()
							-- upvalues: List (upval), SignalResult (copy), Signal (upval)
							table.insert(List, `deferred {SignalResult} sees {Signal(false)}`)
						end)
					end
				end)
				
				return { context = Context }
			end
		}, (SignalsModule.createSignal({})))
		Signal2(1)
		table.insert(List, "changed")
		task.wait()
		ExpectFunction(List).toEqual({ "changed", "deferred 1 sees 1" })
		Signal2(2)
		Deferring(false).context.defer(function()
			-- upvalues: List (copy)
			table.insert(List, "after dispose")
		end)
		ViewModelParentModule2()
		task.wait()
		ExpectFunction(List).toEqual({ "changed", "deferred 1 sees 1" })
	end)
end)
DescribeFunction("attach and awaken", function()
	-- upvalues: ItFunction (copy), Callback (copy), config (copy), SignalsModule (copy), CreateViewModelParentModule (copy), Definition (copy), ExpectFunction (copy), Signal (copy), Signal2 (copy)
	ItFunction("keeps a scrolled-out item with its state, disconnects its work, and re-syncs it on return", function()
		-- upvalues: Callback (upval), config (upval), SignalsModule (upval), CreateViewModelParentModule (upval), Definition (upval), ExpectFunction (upval), Signal (upval), Signal2 (upval)
		Callback()
		config.live = 0
		config.connects = 0
		local Signal1 = SignalsModule.createSignal({
			{ id = "first", label = "A" },
			{ id = "second", label = "B" },
			{ id = "third", label = "C" }
		})
		local Signal3, Signal2_1 = SignalsModule.createSignal(1)
		local config1 = { first = 1, second = 2, third = 3 }
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Children, Children2 = ViewModelParentModule.createChildren(Signal1, {
			lazy = "onAttach",
			identity = function(p2)
				return p2.id
			end,
			definition = Definition,
			inputs = function(p2)
				return p2
			end,
			attached = function(p2, p3): boolean
				-- upvalues: config1 (copy), Signal3 (copy)
				local Entry = config1[p2]
				
				return Signal3(p3) <= Entry and Entry < Signal3(p3) + 2
			end
		})
		ExpectFunction(Children2("third")).toBeNil()
		ExpectFunction(#Children(false)).toBe(2)
		local First = Children2("first")
		First.setExpanded(true)
		ExpectFunction(config.live).toBe(2)
		local List = {}
		First.context.whileAttached(function(p2)
			-- upvalues: List (copy), Signal (upval)
			p2.effect(function(p3)
				-- upvalues: List (upval), Signal (upval)
				table.insert(List, Signal(p3))
			end)
		end)
		ExpectFunction(List).toEqual({ 0 })
		Signal2_1(2)
		ExpectFunction(Children2("first")).toBe(First)
		ExpectFunction(First.attached(false)).toBe(false)
		ExpectFunction(First.expanded(false)).toBe(true)
		ExpectFunction(Children2("third")).never.toBeNil()
		ExpectFunction(config.live).toBe(2)
		local Connects: number = config.connects
		Signal2(5)
		ExpectFunction(List).toEqual({ 0 })
		Signal2_1(1)
		ExpectFunction(Children2("first")).toBe(First)
		ExpectFunction(First.attached(false)).toBe(true)
		ExpectFunction(First.expanded(false)).toBe(true)
		ExpectFunction(config.connects).toBe(Connects + 1)
		ExpectFunction(List).toEqual({ 0, 5 })
		ExpectFunction(First.disposed()).toBe(false)
		ViewModelParentModule2()
		ExpectFunction(config.live).toBe(0)
		ExpectFunction(First.disposed()).toBe(true)
	end)
	ItFunction("detaches a whole subtree when the root detaches", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), Definition (upval), ExpectFunction (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = Signal })
		local Section = ViewModelParentModule.createChild({
			name = "Section",
			viewModel = function(p2)
				-- upvalues: Definition (upval)
				return {
					inner = p2.createChild(Definition, p2.inputs),
					attached = p2.attached
				}
			end
		}, (SignalsModule.createSignal({ id = "x", label = "X" })))
		local InnerResult = Section(false).inner(false)
		ExpectFunction(InnerResult.attached(false)).toBe(true)
		Signal2(false)
		ExpectFunction(Section(false).attached(false)).toBe(false)
		ExpectFunction(InnerResult.attached(false)).toBe(false)
		ViewModelParentModule2()
	end)
	ItFunction("pausing the app detaches every root, and resuming reattaches only the on-screen ones", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ attached = Signal })
		local ViewModelParentModule1, ViewModelParentModule2_1 = CreateViewModelParentModule({})
		local AttachedFunction = ViewModelParentModule.attached
		local AttachedFunction1 = ViewModelParentModule1.attached
		ExpectFunction(AttachedFunction(false)).toBe(true)
		ExpectFunction(AttachedFunction1(false)).toBe(true)
		CallbackResult.hide()
		ExpectFunction(AttachedFunction(false)).toBe(false)
		ExpectFunction(AttachedFunction1(false)).toBe(false)
		Signal2(false)
		CallbackResult.show()
		ExpectFunction(AttachedFunction1(false)).toBe(true)
		ExpectFunction(AttachedFunction(false)).toBe(false)
		Signal2(true)
		ExpectFunction(AttachedFunction(false)).toBe(true)
		ViewModelParentModule2()
		ViewModelParentModule2_1()
	end)
end)
DescribeFunction("default focus", function()
	-- upvalues: ItFunction (copy), Callback (copy), SignalsModule (copy), CreateViewModelParentModule (copy), Definition (copy), ExpectFunction (copy), config1 (copy), CreatePageViewModelModule (copy), resource (copy), DefaultFocusRefBoxOfModule (copy), Item (copy), DeclaresFocusModule (copy)
	ItFunction("resolves a rule over a lazy keyed list to its first child, follows the data, and nests", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), Definition (upval), ExpectFunction (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal({})
		
		local function DefaultFocusRef() end
		
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ defaultFocusRef = DefaultFocusRef })
		local Children, Children2 = ViewModelParentModule.createChildren(Signal, {
			lazy = "onAttach",
			identity = function(p2)
				return p2.id
			end,
			definition = function(p2)
				-- upvalues: Definition (upval), SignalsModule (upval)
				return if p2.id == "section" then {
					name = "Section",
					viewModel = function(p3)
						-- upvalues: SignalsModule (upval), Definition (upval)
						local Children, Children2 = p3.createChildren(SignalsModule.createSignal({ { id = "row", label = "Row" } }), {
							identity = function(p4)
								return p4.id
							end,
							definition = Definition,
							inputs = function(p4)
								return p4
							end
						})
						p3.defaultFocus({ from = Children })
						
						return { get = Children2 }
					end
				} else Definition
			end,
			inputs = function(p2)
				return p2
			end
		})
		ViewModelParentModule.defaultFocus({ pick = "first", from = Children })
		ExpectFunction(ViewModelParentModule.defaultFocusTarget(false)).toBeNil()
		Signal2({
			{ id = "first", label = "A" },
			{ id = "second", label = "B" }
		})
		local First = Children2("first")
		local Second = Children2("second")
		ExpectFunction(ViewModelParentModule.defaultFocusTarget(false)).toBe(First)
		ExpectFunction(First.context.defaultFocusRef(false)).toBe(DefaultFocusRef)
		ExpectFunction(Second.context.defaultFocusRef(false)).toBeNil()
		Signal2({ { id = "second", label = "B" } })
		ExpectFunction(ViewModelParentModule.defaultFocusTarget(false)).toBe(Second)
		ExpectFunction(Second.context.defaultFocusRef(false)).toBe(DefaultFocusRef)
		Signal2({
			{ id = "section", label = "S" },
			{ id = "second", label = "B" }
		})
		local Row = Children2("section").get("row")
		ExpectFunction(ViewModelParentModule.defaultFocusTarget(false)).toBe(Row)
		ExpectFunction(Row.context.defaultFocusRef(false)).toBe(DefaultFocusRef)
		ViewModelParentModule2()
	end)
	ItFunction("counts a target only while it is ready", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateViewModelParentModule (upval), config1 (upval), ExpectFunction (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal(false)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ defaultFocusRef = function() end })
		local Child = ViewModelParentModule.createChild(config1, (SignalsModule.createSignal({ id = "play", label = "Play" })))
		ViewModelParentModule.defaultFocus({ target = Child, ready = Signal })
		ExpectFunction(ViewModelParentModule.defaultFocusTarget(false)).toBeNil()
		ExpectFunction(Child(false).context.defaultFocusRef(false)).toBeNil()
		Signal2(true)
		ExpectFunction(ViewModelParentModule.defaultFocusTarget(false)).toBe(Child(false))
		ExpectFunction(Child(false).context.defaultFocusRef(false)).never.toBeNil()
		ViewModelParentModule2()
	end)
	ItFunction("reads a ViewModel's default focus ref only while it is the resolved target", function()
		-- upvalues: Callback (upval), CreatePageViewModelModule (upval), resource (upval), config1 (upval), SignalsModule (upval), ExpectFunction (upval), DefaultFocusRefBoxOfModule (upval)
		Callback()
		local Child = nil
		local Child1 = nil
		local PageViewModelModule, PageViewModelModule2 = CreatePageViewModelModule({
			entryKey = "entry-1",
			resource = resource(),
			defaultFocusRef = function() end,
			create = function(p2)
				-- upvalues: Child (ref), config1 (upval), SignalsModule (upval), Child1 (ref)
				Child = p2.createChild(config1, (SignalsModule.createSignal({ id = "a", label = "A" })))
				Child1 = p2.createChild(config1, (SignalsModule.createSignal({ id = "b", label = "B" })))
				p2.defaultFocus({ target = Child })
				
				return {}
			end
		})
		ExpectFunction(DefaultFocusRefBoxOfModule(Child(false))(false).ref).never.toBeNil()
		ExpectFunction(DefaultFocusRefBoxOfModule(Child1(false))(false).ref).toBeNil()
		ExpectFunction(DefaultFocusRefBoxOfModule(PageViewModelModule)(false).ref).toBeNil()
		PageViewModelModule2()
	end)
	ItFunction("lands on the first tile, skipping a header that declares nothing", function()
		-- upvalues: Callback (upval), CreatePageViewModelModule (upval), resource (upval), config1 (upval), SignalsModule (upval), Item (upval), DeclaresFocusModule (upval), ExpectFunction (upval), DefaultFocusRefBoxOfModule (upval)
		Callback()
		
		local function DefaultFocusRef() end
		
		local Child = nil
		local Computed = nil
		local PageViewModelModule, PageViewModelModule2 = CreatePageViewModelModule({
			entryKey = "entry-1",
			resource = resource(),
			defaultFocusRef = DefaultFocusRef,
			create = function(p2)
				-- upvalues: Child (ref), config1 (upval), SignalsModule (upval), Item (upval), Computed (ref), DeclaresFocusModule (upval)
				Child = p2.createChild(config1, (SignalsModule.createSignal({ id = "h", label = "Header" })))
				local Carousel = p2.createChild({
					name = "Carousel",
					viewModel = function(p3)
						-- upvalues: SignalsModule (upval), Item (upval)
						local Children = p3.createChildren(SignalsModule.createSignal({ { id = "t1", label = "T1" }, { id = "t2", label = "T2" } }), {
							identity = function(p4)
								return p4.id
							end,
							definition = {
								name = "Tile",
								viewModel = function(Context)
									-- upvalues: Item (upval)
									Context.defaultFocus({ self = true })
									
									return (Item(Context))
								end
							},
							inputs = function(p4)
								return p4
							end
						})
						p3.defaultFocus({ from = Children })
						
						return { list = Children }
					end
				}, (SignalsModule.createSignal({ id = "c", label = "C" })))
				Computed = SignalsModule.createComputed(function(p3)
					-- upvalues: Carousel (copy)
					return Carousel(p3).list(p3)[1].viewModel
				end)
				p2.defaultFocus({
					from = SignalsModule.createComputed(function(p3)
						-- upvalues: Child (upval), Carousel (copy)
						return {
							{ viewModel = Child(p3) },
							{ viewModel = Carousel(p3) }
						}
					end),
					eligible = DeclaresFocusModule
				})
				
				return {}
			end
		})
		ExpectFunction(DefaultFocusRefBoxOfModule((Computed(false)))(false).ref).toBe(DefaultFocusRef)
		ExpectFunction(DefaultFocusRefBoxOfModule(Child(false))(false).ref).toBeNil()
		ExpectFunction(DefaultFocusRefBoxOfModule(PageViewModelModule)(false).ref).toBeNil()
		PageViewModelModule2()
	end)
	ItFunction("a component factory that throws leaves nothing behind: its scope is disposed and the throw is reported", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "entry-throw" })
		local Count = 0
		local Throwing = ViewModelParentModule.createChild({
			name = "Throwing",
			viewModel = function(p2)
				-- upvalues: Count (ref)
				p2.scope.onDispose(function()
					-- upvalues: Count (upval)
					Count += 1
				end)
				error("factory failed", 0)
			end
		}, (SignalsModule.createSignal({ id = "a", label = "A" })))
		ExpectFunction(function()
			-- upvalues: Throwing (copy)
			Throwing(false)
		end).never.toThrow()
		local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
		ExpectFunction(#TakeReportedErrorsResult).toBe(1)
		ExpectFunction(TakeReportedErrorsResult[1]).toContain("factory failed")
		ExpectFunction(Count).toBe(1)
		ViewModelParentModule2()
		ExpectFunction(Count).toBe(1)
	end)
end)