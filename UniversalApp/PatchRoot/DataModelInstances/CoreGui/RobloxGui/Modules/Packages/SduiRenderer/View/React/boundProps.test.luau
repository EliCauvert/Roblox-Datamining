local React = script:FindFirstAncestor("React")
local Parent = React.Parent.Parent.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterEachFunction = JestGlobalsModule.afterEach
local BeforeEachFunction = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GetSduiComponentViewsModule = require(React.getSduiComponentViews)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local CreateSduiNodeModule = require(Parent.SduiRenderer.createSduiNode)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SduiNodeModule = require(React.SduiNode)
local ActFunction = ReactTestingLibraryModule.act
local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModule())
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local Count = 0
local TitleText = nil

local function Title(p1)
	-- upvalues: Count (ref), TitleText (ref), SignalsReactModule (copy), TypedReactModule (copy)
	Count += 1
	TitleText = p1.titleText
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(p1.titleText or function()
		return nil
	end)
	
	return if p1.titleText then TypedReactModule.createElement("TextLabel", {
		BackgroundTransparency = 1,
		Text = UseSignalBindingResult
	}) else nil
end

local function registerComponents()
	-- upvalues: GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), Title (copy)
	GetSduiNodeDefinitionsModule().register("Text", function()
		return { bindings = { titleText = "nonEmpty" } }
	end)
	GetSduiComponentViewsModule().register("Text", function()
		-- upvalues: Title (upval)
		return { component = Title }
	end)
end

local function config(TitleText)
	return {
		__isClientBinding = true,
		componentType = "Text",
		hasBindings = true,
		props = { titleText = "Static" },
		analyticsContext = {},
		propSignals = { titleText = TitleText }
	}
end

local List = {}

local function mount(p1, ExtraLocalProps)
	-- upvalues: CreateViewModelParentModule (copy), List (copy), SignalsModule (copy), CreateSduiNodeModule (copy), TypedReactModule (copy), SduiNodeModule (copy)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	
	local function inputsOf(Config)
		-- upvalues: ExtraLocalProps (copy)
		return {
			debugName = "title",
			config = Config,
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			},
			extraLocalProps = ExtraLocalProps
		}
	end
	
	local Signal, Signal2 = SignalsModule.createSignal((inputsOf(p1)))
	
	return TypedReactModule.createElement(SduiNodeModule, {
		node = CreateSduiNodeModule.childNode(ViewModelParentModule, Signal)(false)
	}), function(p2)
		-- upvalues: Signal2 (copy), inputsOf (copy)
		Signal2((inputsOf(p2)))
	end
end

DescribeFunction("bound props", function()
	-- upvalues: BeforeEachFunction (copy), Callback (copy), AllOnHostFlagsModuleResult (copy), registerComponents (copy), Count (ref), TitleText (ref), AfterEachFunction (copy), ReactTestingLibraryModule (copy), List (copy), ItFunction (copy), SignalsModule (copy), mount (copy), config (copy), ExpectFunction (copy), ActFunction (copy)
	BeforeEachFunction(function()
		-- upvalues: Callback (upval), AllOnHostFlagsModuleResult (upval), registerComponents (upval), Count (upval), TitleText (upval)
		Callback({ flags = AllOnHostFlagsModuleResult })
		registerComponents()
		Count = 0
		TitleText = nil
	end)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval), List (upval)
		ReactTestingLibraryModule.cleanup()
		
		for _, value in List do
			value()
		end
		table.clear(List)
	end)
	ItFunction("SHOULD update a bound value without a render and re-render on a presence flip", function()
		-- upvalues: SignalsModule (upval), ReactTestingLibraryModule (upval), mount (upval), config (upval), ExpectFunction (upval), Count (upval), ActFunction (upval), TitleText (upval)
		local Signal, Signal2 = SignalsModule.createSignal({ data = "First" })
		local RenderResult = ReactTestingLibraryModule.render((mount((config(Signal)))))
		ExpectFunction(RenderResult.getByText("First")).toBeDefined()
		local Count1: number = Count
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({ data = "Second" })
		end)
		ExpectFunction(RenderResult.getByText("Second")).toBeDefined()
		ExpectFunction(Count).toBe(Count1)
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({ data = "" })
		end)
		ExpectFunction(Count).toBe(Count1 + 1)
		ExpectFunction(TitleText).toBeNil()
		ExpectFunction(RenderResult.queryByText("Second")).toBeNil()
	end)
	ItFunction("SHOULD let extraLocalProps win over the signal", function()
		-- upvalues: SignalsModule (upval), ReactTestingLibraryModule (upval), mount (upval), config (upval), ActFunction (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal({ data = "Signal" })
		local RenderResult = ReactTestingLibraryModule.render((mount(config(Signal), { titleText = "Local" })))
		ActFunction(function()
			-- upvalues: Signal2 (copy)
			Signal2({ data = "Changed" })
		end)
		ExpectFunction(RenderResult.getByText("Local")).toBeDefined()
		ExpectFunction(RenderResult.queryByText("Changed")).toBeNil()
	end)
	ItFunction("SHOULD keep the getter across a new config on the same node", function()
		-- upvalues: SignalsModule (upval), mount (upval), config (upval), ReactTestingLibraryModule (upval), TitleText (upval), ExpectFunction (upval)
		local Signal = SignalsModule.createSignal({ data = "Next" })
		local MountResult, MountResult2 = mount((config((SignalsModule.createSignal({ data = "First" })))))
		local RenderResult = ReactTestingLibraryModule.render(MountResult)
		local TitleText1 = TitleText
		ReactTestingLibraryModule.act(function()
			-- upvalues: MountResult2 (copy), config (upval), Signal (copy)
			MountResult2((config(Signal)))
		end)
		ExpectFunction(TitleText).toBe(TitleText1)
		ExpectFunction(RenderResult.getByText("Next")).toBeDefined()
	end)
end)