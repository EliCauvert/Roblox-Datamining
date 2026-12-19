local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local DeclaresFocusModule = require(Parent.PageRuntime.declaresFocus)
local DefineComponentModule = require(Parent.PageRuntime.defineComponent)
local DefineGenericComponentModule = require(Parent.PageRuntime.defineGenericComponent)
local DefineViewModule = require(Parent.PageRuntime.defineView)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local Count = 0

local function viewModel(Context)
	-- upvalues: Count (ref)
	Count += 1
	
	return {
		label = function(p1)
			-- upvalues: Context (copy)
			return Context.inputs(p1).label
		end,
		onTap = function()
			-- upvalues: Context (copy)
			local OnTapFunction: () -> () = Context.peekInputs().onTap
			
			if OnTapFunction then
				OnTapFunction()
			end
		end,
		hasLongPress = function(p1): boolean
			-- upvalues: Context (copy)
			return Context.inputs(p1).onLongPress ~= nil
		end,
		context = Context
	}
end

local function react()
	error("not loaded in a neutral test")
end

local config = { name = "Fixture" }

local function key(p1)
	return p1.id
end

DescribeFunction("defineComponent", function()
	-- upvalues: ItFunction (copy), Callback (copy), DefineComponentModule (copy), config (copy), viewModel (copy), key (copy), react (copy), ExpectFunction (copy), SignalsModule (copy), CreateViewModelParentModule (copy), CountNodesModule (copy), Count (ref), DeclaresFocusModule (copy)
	ItFunction("gives a definition a parent's createChild builds: name, key, at a hand-written definition's cost", function()
		-- upvalues: Callback (upval), DefineComponentModule (upval), config (upval), viewModel (upval), key (upval), react (upval), ExpectFunction (upval), SignalsModule (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), Count (upval)
		Callback()
		local DefineComponentModuleResult = DefineComponentModule(config, {
			viewModel = viewModel,
			extensions = { key = key },
			view = { react = react }
		})
		ExpectFunction(DefineComponentModuleResult.definition.name).toBe("Fixture")
		ExpectFunction(DefineComponentModuleResult.definition.key).toBe(key)
		ExpectFunction(DefineComponentModuleResult.definition.viewModel).toBe(viewModel)
		local Count1 = 0
		local Signal, Signal2 = SignalsModule.createSignal({
			id = "a",
			label = "A",
			onTap = function()
				-- upvalues: Count1 (ref)
				Count1 += 1
			end
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Child = nil
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: Child (ref), ViewModelParentModule (copy), DefineComponentModuleResult (copy), Signal (copy)
			Child = ViewModelParentModule.createChild(DefineComponentModuleResult.definition, Signal)
		end)
		local ChildResult = Child(false)
		ExpectFunction(ChildResult.label(false)).toBe("A")
		ChildResult.onTap()
		ExpectFunction(Count1).toBe(1)
		ExpectFunction(ChildResult.hasLongPress(false)).toBe(false)
		ExpectFunction(ChildResult.context.instanceKey).toMatch("^Fixture:")
		local Count2: number = Count
		Signal2({ id = "b", label = "B" })
		ExpectFunction(Child(false)).never.toBe(ChildResult)
		ExpectFunction(Count).toBe(Count2 + 1)
		ViewModelParentModule2()
		local config1 = { name = "Fixture", viewModel = viewModel, key = key }
		local ViewModelParentModule1, ViewModelParentModule2_1 = CreateViewModelParentModule()
		local Signal1 = SignalsModule.createSignal({ id = "a", label = "A" })
		ExpectFunction(CountNodesModuleResult).toEqual((CountNodesModule(function()
			-- upvalues: ViewModelParentModule1 (copy), config1 (copy), Signal1 (copy)
			ViewModelParentModule1.createChild(config1, Signal1)
		end)))
		ViewModelParentModule2_1()
	end)
	ItFunction("makes a declared default-focus target the entry's target, and only then", function()
		-- upvalues: Callback (upval), DefineComponentModule (upval), viewModel (upval), react (upval), config (upval), CreateViewModelParentModule (upval), SignalsModule (upval), DeclaresFocusModule (upval), ExpectFunction (upval)
		Callback()
		
		local function DefaultFocusRef() end
		
		local Focused = DefineComponentModule({ name = "Focused", defaultFocusTarget = "viewModel" }, {
			viewModel = viewModel,
			extensions = {},
			view = { react = react }
		})
		local DefineComponentModuleResult = DefineComponentModule(config, {
			viewModel = viewModel,
			extensions = {},
			view = { react = react }
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "focus", defaultFocusRef = DefaultFocusRef })
		local Signal = SignalsModule.createSignal({ id = "a", label = "A" })
		local Child = ViewModelParentModule.createChild(Focused.definition, Signal)
		local Child1 = ViewModelParentModule.createChild(DefineComponentModuleResult.definition, Signal)
		ViewModelParentModule.defaultFocus({ target = Child })
		ExpectFunction(SignalsModule.createComputed(function(p1)
			-- upvalues: DeclaresFocusModule (upval), Child (copy), Child1 (copy)
			return {
				DeclaresFocusModule(Child(false), p1),
				DeclaresFocusModule(Child1(false), p1)
			}
		end)(false)).toEqual({ true, false })
		ExpectFunction(ViewModelParentModule.defaultFocusTarget(false)).toBe(Child(false))
		ExpectFunction(Child(false).context.defaultFocusRef(false)).toBe(DefaultFocusRef)
		ViewModelParentModule2()
	end)
	ItFunction("calls a createViewModel hook with the runtime's default", function()
		-- upvalues: Callback (upval), DefineComponentModule (upval), config (upval), viewModel (upval), react (upval), CreateViewModelParentModule (upval), SignalsModule (upval), ExpectFunction (upval)
		Callback()
		local v1 = nil
		local DefineComponentModuleResult = DefineComponentModule(config, {
			viewModel = viewModel,
			extensions = {
				createViewModel = function(p1, Callback)
					-- upvalues: v1 (ref)
					v1 = Callback
					
					return Callback(p1)
				end
			},
			view = { react = react }
		})
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		ExpectFunction(ViewModelParentModule.createChild(DefineComponentModuleResult.definition, (SignalsModule.createSignal({ id = "a", label = "A" })))(false).label(false)).toBe("A")
		ExpectFunction(v1).toBe(viewModel)
		ViewModelParentModule2()
	end)
end)

local function listViewModel(p1)
	return {
		items = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).items
		end
	}
end

local function listReact()
	error("not loaded in a neutral test")
end

DescribeFunction("defineGenericComponent", function()
	-- upvalues: ItFunction (copy), Callback (copy), DefineGenericComponentModule (copy), listViewModel (copy), listReact (copy), ExpectFunction (copy), CreateViewModelParentModule (copy), SignalsModule (copy)
	ItFunction("keeps one definition whose ViewModel function is the owned generic one, for every type argument", function()
		-- upvalues: Callback (upval), DefineGenericComponentModule (upval), listViewModel (upval), listReact (upval), ExpectFunction (upval), CreateViewModelParentModule (upval), SignalsModule (upval)
		Callback()
		local List = DefineGenericComponentModule({ name = "List" }, { viewModel = listViewModel, view = { react = listReact } })
		
		local function _()
			-- upvalues: List (copy)
			return List.definition
		end
		
		ExpectFunction(List.definition).toBe(List.definition)
		ExpectFunction(List.definition.viewModel).toBe(listViewModel)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		ExpectFunction(ViewModelParentModule.createChild(List.definition, (SignalsModule.createSignal({ items = { "a", "b" } })))(false).items(false)).toEqual({ "a", "b" })
		ViewModelParentModule2()
	end)
end)
DescribeFunction("defineView", function()
	-- upvalues: ItFunction (copy), DefineViewModule (copy), ExpectFunction (copy)
	ItFunction("does not load the View when the module is defined", function()
		-- upvalues: DefineViewModule (upval), ExpectFunction (upval)
		local Count = 0
		ExpectFunction((typeof(DefineViewModule({
			view = {
				react = function()
					-- upvalues: Count (ref)
					Count += 1
					error("not loaded in a neutral test")
				end
			}
		}).react))).toBe("function")
		ExpectFunction(Count).toBe(0)
	end)
end)
DescribeFunction("attachComponentImpressions", function()
	-- upvalues: ItFunction (copy), Callback (copy), Jest (copy), Parent (copy), SignalsModule (copy), CreateViewModelParentModule (copy), ExpectFunction (copy)
	ItFunction("fills core's owner and identity from the context and reads the declared data version over the inputs", function()
		-- upvalues: Callback (upval), Jest (upval), Parent (upval), SignalsModule (upval), CreateViewModelParentModule (upval), ExpectFunction (upval)
		Callback()
		local List = {}
		Jest.resetModules()
		Jest.mock(Parent.Impressions.attachImpressions, function()
			-- upvalues: List (copy)
			return function(...)
				-- upvalues: List (upval)
				table.insert(List, { ... })
				
				return {}
			end
		end)
		local AttachComponentImpressionsModule: (any, any, any) -> () = require(Parent.PageRuntime.attachComponentImpressions)
		local Signal, Signal2 = SignalsModule.createSignal({ dataVersion = 1 })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
			entryKey = "entry",
			chromeLayout = {
				getContentBounds = function()
					return { x = 0, y = 0, width = 100, height = 100 }
				end
			}
		})
		local v1 = nil
		ViewModelParentModule.createChild({
			name = "Surface",
			viewModel = function(p1)
				-- upvalues: v1 (ref)
				v1 = p1
				
				return {}
			end
		}, Signal)
		local config = {
			container = nil,
			scroller = "none",
			visibilityObserver = "none",
			impressionsTag = function(): string
				return "tag"
			end,
			isTracking = function(): boolean
				return true
			end,
			area = function(): string
				return "screen"
			end,
			requests = {},
			send = function()
				return function() end
			end
		}
		AttachComponentImpressionsModule(v1, {
			debugName = "Fixture.Surface",
			dataVersion = function(Callback)
				return function(p1)
					-- upvalues: Callback (copy)
					return Callback(p1).dataVersion
				end
			end
		}, config)
		AttachComponentImpressionsModule(v1, { debugName = "Fixture.Static", dataVersion = "static" }, config)
		local Entry = List[1][1]
		local Entry1 = List[1][2]
		local Entry2 = List[1][3]
		ExpectFunction(Entry.scope).toBe(v1.scope)
		ExpectFunction(Entry.whileAttached).toBe(v1.whileAttached)
		ExpectFunction(Entry.isEntryActive).toBe(v1.isEntryActive)
		ExpectFunction(Entry1.entryKey).toBe(v1.entryKey)
		ExpectFunction(Entry1.debugName).toBe("Fixture.Surface")
		ExpectFunction(Entry1.contentBounds).toBe(v1.chromeLayout.getContentBounds)
		ExpectFunction(Entry2.dataVersion(false)).toBe(1)
		Signal2({ dataVersion = 2 })
		ExpectFunction(Entry2.dataVersion(false)).toBe(2)
		ExpectFunction(Entry2.send).toBe(config.send)
		ExpectFunction(List[2][3].dataVersion).toBe("static")
		ExpectFunction(Entry1.entryKey).toBe("entry")
		ViewModelParentModule2()
		Jest.resetModules()
	end)
end)