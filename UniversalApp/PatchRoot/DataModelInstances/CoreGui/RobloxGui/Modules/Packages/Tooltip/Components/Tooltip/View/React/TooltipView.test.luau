local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TooltipModule = require(Parent.Tooltip.Components.Tooltip)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local ReactResult = TooltipModule.react()
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function spyOn(Tbl)
	local config = { viewModel = Tbl, anchors = {} }
	local Copy = table.clone(Tbl)
	
	function Copy.onAnchorRef(p1)
		-- upvalues: config (copy), Tbl (copy)
		table.insert(config.anchors, { instance = p1 })
		Tbl.onAnchorRef(p1)
	end
	
	config.viewModel = Copy
	
	return config
end

local function newTooltip()
	-- upvalues: CreateViewModelParentModule (copy), List (copy), TooltipModule (copy), SignalsModule (copy), spyOn (copy)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	
	return (spyOn((ViewModelParentModule.createChild(TooltipModule.definition, SignalsModule.createComputed(function()
		return { title = "Title", text = "Body" }
	end))(false))))
end

DescribeFunction("TooltipView anchor wiring", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), List (copy), newTooltip (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	ItFunction("hands its anchor to the ViewModel, takes it back on a swap, and releases it on unmount", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), List (upval), newTooltip (upval), TypedReactModule (upval), FoundationModule (upval), ReactResult (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		InstallTestEnvironmentModule()
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local Frame = Instance.new("Frame")
		Frame.Parent = ScreenGui
		local Tooltip = newTooltip()
		local Tooltip1 = newTooltip()
		
		local function element(p1)
			-- upvalues: TypedReactModule (upval), FoundationModule (upval), Frame (copy), ReactResult (upval)
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, {
				Tooltip = TypedReactModule.createElement(ReactResult, { viewModel = p1.viewModel })
			})
		end
		
		local RenderResult = ReactTestingLibraryModule.render(element(Tooltip), { container = Frame })
		local _Instance = Tooltip.anchors[#Tooltip.anchors].instance
		ExpectFunction(_Instance).never.toBeNil()
		ExpectFunction(#Tooltip.anchors).toBe(1)
		ReactTestingLibraryModule.act(function()
			-- upvalues: RenderResult (copy), element (copy), Tooltip1 (copy)
			RenderResult.rerender(element(Tooltip1))
		end)
		ExpectFunction(Tooltip.anchors[#Tooltip.anchors].instance).toBeNil()
		ExpectFunction(Tooltip1.anchors[#Tooltip1.anchors].instance).toBe(_Instance)
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(Tooltip1.anchors[#Tooltip1.anchors].instance).toBeNil()
	end)
end)