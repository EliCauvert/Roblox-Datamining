local Parent = script:FindFirstAncestor("MockSduiPage").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GetRendererCasesModule = require(Parent.Dev.SduiRendererDev.getRendererCases)
local AfterAllFunction = JestGlobalsModule.afterAll
local AfterEachFunction = JestGlobalsModule.afterEach
local BeforeEachFunction = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local Expect = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)

local function _(p1)
	-- upvalues: Callback (copy), Flags (copy)
	return Callback(p1 or { flags = Flags })
end

local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local CreateSduiNodeModule = require(Parent.SduiRenderer.createSduiNode)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local Count = 0

local function BenchLeaf(p1)
	-- upvalues: Count (ref), SignalsReactModule (copy), TypedReactModule (copy)
	Count += 1
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(p1.title or function()
		return nil
	end)
	
	return if p1.title then TypedReactModule.createElement("TextLabel", { Text = UseSignalBindingResult }) else nil
end

local Bindings = {}

for i = 1, 20 do
	Bindings[`read{i}`] = "nonNil"
	Bindings[`skip{i}`] = "nonNil"
end
local function BenchBound(p1)
	-- upvalues: Count (ref)
	Count += 1
	
	for i = 1, 20 do
		local Callback: (any) -> () = p1[`read{i}`]
		
		if Callback then
			Callback(false)
		end
	end
	return nil
end

local function BenchPlain()
	-- upvalues: Count (ref)
	Count += 1
	
	return nil
end

local function BenchBranch(p2)
	-- upvalues: Count (ref), TypedReactModule (copy)
	Count += 1
	
	return TypedReactModule.createElement("Frame", nil, p2.children, p2.child)
end

local function BenchMapped()
	-- upvalues: Count (ref)
	Count += 1
	
	return nil
end

local Component = {
	name = "BenchMapped",
	viewModel = function()
		return {}
	end
}

local function BenchViewOnly()
	-- upvalues: Count (ref)
	Count += 1
	
	return nil
end

local _ = function(p2, Key, p3)
	local v1 = p2[Key]
	
	p2[Key] = function(...)
		-- upvalues: p3 (copy), v1 (copy)
		p3(...)
		
		return v1(...)
	end
	
	return function()
		-- upvalues: p2 (copy), Key (copy), v1 (copy)
		p2[Key] = v1
	end
end

local function countWork(Callback: () -> ())
	-- upvalues: SignalsModule (copy), SignalsReactModule (copy), TypedReactModule (copy), SduiNodeModule (copy), BenchLeaf (copy), BenchBound (copy), BenchBranch (copy), BenchPlain (copy), BenchMapped (copy), BenchViewOnly (copy), Count (ref)
	local config = {
		computeds = 0,
		signals = 0,
		effects = 0,
		subscriptions = 0,
		fibers = 0,
		renders = 0
	}
	
	local function v32()
		-- upvalues: config (copy)
		config.computeds += 1
	end
	
	local CreateComputed = SignalsModule.createComputed
	
	function SignalsModule.createComputed(...)
		-- upvalues: v32 (copy), CreateComputed (copy)
		v32(...)
		
		return CreateComputed(...)
	end
	
	local v1 = "createComputed"
	
	local function v35()
		-- upvalues: SignalsModule (copy), v1 (copy), CreateComputed (copy)
		SignalsModule[v1] = CreateComputed
	end
	
	local function v36()
		-- upvalues: config (copy)
		config.signals += 1
	end
	
	local CreateSignal = SignalsModule.createSignal
	
	function SignalsModule.createSignal(...)
		-- upvalues: v36 (copy), CreateSignal (copy)
		v36(...)
		
		return CreateSignal(...)
	end
	
	local v2 = "createSignal"
	
	local function v39()
		-- upvalues: SignalsModule (copy), v2 (copy), CreateSignal (copy)
		SignalsModule[v2] = CreateSignal
	end
	
	local function v40()
		-- upvalues: config (copy)
		config.effects += 1
	end
	
	local CreateEffect = SignalsModule.createEffect
	
	function SignalsModule.createEffect(...)
		-- upvalues: v40 (copy), CreateEffect (copy)
		v40(...)
		
		return CreateEffect(...)
	end
	
	local v3 = "createEffect"
	
	local function v43()
		-- upvalues: SignalsModule (copy), v3 (copy), CreateEffect (copy)
		SignalsModule[v3] = CreateEffect
	end
	
	local function v44()
		-- upvalues: config (copy)
		config.subscriptions += 1
	end
	
	local UseSignalState = SignalsReactModule.useSignalState
	
	function SignalsReactModule.useSignalState(...)
		-- upvalues: v44 (copy), UseSignalState (copy)
		v44(...)
		
		return UseSignalState(...)
	end
	
	local v4 = "useSignalState"
	
	local function v47()
		-- upvalues: SignalsReactModule (copy), v4 (copy), UseSignalState (copy)
		SignalsReactModule[v4] = UseSignalState
	end
	
	local function v48(BenchBound1)
		-- upvalues: SduiNodeModule (upval), BenchLeaf (upval), BenchBound (upval), BenchBranch (upval), BenchPlain (upval), BenchMapped (upval), BenchViewOnly (upval), config (copy)
		if BenchBound1 == SduiNodeModule or BenchBound1 == BenchLeaf or BenchBound1 == BenchBound or BenchBound1 == BenchBranch or BenchBound1 == BenchPlain or BenchBound1 == BenchMapped or BenchBound1 == BenchViewOnly then
			config.fibers += 1
		end
	end
	
	local CreateElementFunction = TypedReactModule.createElement
	
	function TypedReactModule.createElement(...)
		-- upvalues: v48 (copy), CreateElementFunction (copy)
		v48(...)
		
		return CreateElementFunction(...)
	end
	
	local v5 = "createElement"
	local list = {
		v35,
		v39,
		v43,
		v47,
		function()
			-- upvalues: TypedReactModule (copy), v5 (copy), CreateElementFunction (copy)
			TypedReactModule[v5] = CreateElementFunction
		end
	}
	Count = 0
	Callback()
	
	for _, value in list do
		value()
	end
	config.renders = Count
	
	return config
end

local List = {}
local config = {
	registerPrimitives = function()
		-- upvalues: Parent (copy)
		require(Parent.AppSdui.View.React.registerAppSdui)()
	end,
	render = function(Element, SduiContext, ExtraLocalProps)
		-- upvalues: CreateViewModelParentModule (copy), List (copy), CreateSduiNodeModule (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiNodeModule (copy), Callback1 (copy)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Root = TypedReactModule.createElement(SduiNodeModule, {
				node = CreateSduiNodeModule.childNode(ViewModelParentModule, (SignalsModule.createSignal({
					debugName = "Conformance",
					config = Element,
					sduiContext = SduiContext,
					extraLocalProps = ExtraLocalProps
				})))(false)
			})
		}))
		
		return {
			hasText = function(p2): boolean
				-- upvalues: RenderResult (copy)
				return RenderResult.queryByText(p2) ~= nil
			end,
			click = function(p2)
				-- upvalues: Callback1 (upval), RenderResult (copy)
				Callback1(RenderResult.getByText(p2))
			end,
			act = function(p2)
				-- upvalues: ReactTestingLibraryModule (upval)
				ReactTestingLibraryModule.act(p2)
			end,
			layoutOrderOf = function(p2)
				-- upvalues: RenderResult (copy)
				local QueryByTextResult = RenderResult.queryByText(p2)
				
				return if QueryByTextResult then QueryByTextResult.LayoutOrder else nil
			end
		}
	end,
	measure = function(Config, SduiContext, p2)
		-- upvalues: GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), BenchLeaf (copy), Bindings (copy), BenchBound (copy), BenchPlain (copy), CreateSduiNodeModule (copy), Component (copy), BenchMapped (copy), BenchViewOnly (copy), BenchBranch (copy), CreateViewModelParentModule (copy), countWork (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), SduiNodeModule (copy)
		local SduiNodeDefinitionsModule = GetSduiNodeDefinitionsModule()
		local SduiComponentViewsModule = GetSduiComponentViewsModule()
		SduiNodeDefinitionsModule.register("BenchLeaf", function()
			return { bindings = { title = "nonNil" } }
		end)
		SduiComponentViewsModule.register("BenchLeaf", function()
			-- upvalues: BenchLeaf (upval)
			return { component = BenchLeaf }
		end)
		SduiNodeDefinitionsModule.register("BenchBound", function()
			-- upvalues: Bindings (upval)
			return { bindings = Bindings }
		end)
		SduiComponentViewsModule.register("BenchBound", function()
			-- upvalues: BenchBound (upval)
			return { component = BenchBound }
		end)
		SduiNodeDefinitionsModule.register("BenchPlain", function()
			return {}
		end)
		SduiComponentViewsModule.register("BenchPlain", function()
			-- upvalues: BenchPlain (upval)
			return { component = BenchPlain }
		end)
		SduiNodeDefinitionsModule.register("BenchMapped", function()
			-- upvalues: CreateSduiNodeModule (upval), Component (upval)
			return {
				mapping = CreateSduiNodeModule.inputsMapping({
					component = Component,
					inputs = function()
						return {}
					end
				})
			}
		end)
		SduiComponentViewsModule.register("BenchMapped", function()
			-- upvalues: BenchMapped (upval)
			return { component = BenchMapped }
		end)
		SduiNodeDefinitionsModule.register("BenchViewOnly", function()
			-- upvalues: CreateSduiNodeModule (upval)
			return {
				mapping = CreateSduiNodeModule.viewMapping({
					inputs = function()
						return {}
					end
				})
			}
		end)
		SduiComponentViewsModule.register("BenchViewOnly", function()
			-- upvalues: BenchViewOnly (upval)
			return { component = BenchViewOnly }
		end)
		SduiNodeDefinitionsModule.register("BenchBranch", function()
			return {}
		end)
		SduiComponentViewsModule.register("BenchBranch", function()
			-- upvalues: BenchBranch (upval)
			return { component = BenchBranch }
		end)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local CountWorkResult = countWork(function()
			-- upvalues: CreateSduiNodeModule (upval), ViewModelParentModule (copy), SignalsModule (upval), Config (copy), SduiContext (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), SduiNodeModule (upval)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(SduiNodeModule, {
				node = CreateSduiNodeModule.childNode(ViewModelParentModule, (SignalsModule.createSignal({
					debugName = "Bench",
					config = Config,
					sduiContext = SduiContext
				})))(false)
			}))
		end)
		local CountWorkResult1 = countWork(function()
			-- upvalues: p2 (copy), ReactTestingLibraryModule (upval)
			if p2 then
				ReactTestingLibraryModule.act(p2)
			end
		end)
		ReactTestingLibraryModule.cleanup()
		ViewModelParentModule2()
		
		return { mount = CountWorkResult, update = CountWorkResult1 }
	end
}
DescribeFunction("React SDUI renderer", function()
	-- upvalues: BeforeEachFunction (copy), Callback (copy), Flags (copy), AfterEachFunction (copy), ReactTestingLibraryModule (copy), List (copy), AfterAllFunction (copy), GetRendererCasesModule (copy), ItFunction (copy), config (copy), Expect (copy)
	BeforeEachFunction(function()
		-- upvalues: Callback (upval), Flags (upval)
		local _ = Callback({ flags = Flags })
	end)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval), List (upval)
		ReactTestingLibraryModule.cleanup()
		
		for _, value in List do
			value()
		end
		table.clear(List)
	end)
	AfterAllFunction(function() end)
	
	for _, value in GetRendererCasesModule() do
		ItFunction(value.name, function()
			-- upvalues: value (copy), config (upval), Expect (upval)
			value.run(config, Expect)
		end)
	end
end)