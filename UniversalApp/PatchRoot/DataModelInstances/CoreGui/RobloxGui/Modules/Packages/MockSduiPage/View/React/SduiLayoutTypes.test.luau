local Parent = script:FindFirstAncestor("MockSduiPage").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = require(Parent.Dev.AdaptivityDev.createFakeInputStore)()
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (copy)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local FoundationModule = require(Parent.Foundation)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local SignalsModule = require(Parent.Signals)
local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModule())
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function installHost(p1, p2)
	-- upvalues: AllOnHostFlagsModuleResult (copy), Callback (copy), Parent (copy)
	local Copy = table.clone(p2 or {})
	Copy.flags = AllOnHostFlagsModuleResult
	local CallbackResult = Callback(p1, Copy)
	require(Parent.AppSdui.View.React.registerAppSdui)()
	
	return CallbackResult
end

local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy), v1 (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
	v1.setPreferredInput("Pointer")
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function render(ComponentType, Props, NestedComponentConfigs)
	-- upvalues: installHost (copy), Jest (copy), CreateViewModelParentModule (copy), List (copy), ChildNodeFunction (copy), SignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiNodeModule (copy)
	installHost({ viewport = Vector2.new(800, 600) })
	local Config = {
		__isClientBinding = true,
		componentType = ComponentType,
		props = Props,
		nestedComponentConfigs = NestedComponentConfigs,
		analyticsContext = { setLocalAnalyticsData = Jest.fn() }
	}
	local SduiContext = {
		appPage = "Home",
		dataUpdatedTimestamp = 0,
		dependencies = {
			logger = { reportError = Jest.fn(), reportCounter = Jest.fn() }
		}
	}
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		Root = TypedReactModule.createElement(FoundationModule.View, { Size = UDim2.fromOffset(400, 300) }, {
			Component = TypedReactModule.createElement(SduiNodeModule, {
				node = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
					config = Config,
					sduiContext = SduiContext,
					debugName = ComponentType
				})))(false)
			})
		})
	}))
end

DescribeFunction("Badge", function()
	-- upvalues: ItFunction (copy), render (copy), ExpectFunction (copy)
	ItFunction("SHOULD show its text", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		ExpectFunction(render("Badge", { text = "New" }).getByText("New")).toBeDefined()
	end)
end)
DescribeFunction("SlotOverlay", function()
	-- upvalues: ItFunction (copy), Jest (copy), render (copy), ExpectFunction (copy)
	ItFunction("SHOULD hold only the slots it is given, anchored at their position", function()
		-- upvalues: Jest (upval), render (upval), ExpectFunction (upval)
		local SlotOverlay = render("SlotOverlay", {}, {
			bottomRightSlot = {
				__isClientBinding = true,
				componentType = "Badge",
				props = { text = "corner" },
				analyticsContext = { setLocalAnalyticsData = Jest.fn() }
			}
		})
		ExpectFunction(SlotOverlay.queryByTestId("--sdui-slot-topLeftSlot")).toBeNil()
		local SduiSlotBottomRightSlotByTestId = SlotOverlay.getByTestId("--sdui-slot-bottomRightSlot")
		ExpectFunction(SduiSlotBottomRightSlotByTestId.AnchorPoint).toBe(Vector2.new(1, 1))
		ExpectFunction(SduiSlotBottomRightSlotByTestId.Position).toBe(UDim2.fromScale(1, 1))
		ExpectFunction(SlotOverlay.getByText("corner")).toBeDefined()
	end)
end)
DescribeFunction("SectionHeader", function()
	-- upvalues: ItFunction (copy), Jest (copy), render (copy), ExpectFunction (copy), Callback1 (copy), v1 (copy)
	ItFunction("SHOULD show its title and subtitle and run onTitleActivated when the title is pressed", function()
		-- upvalues: Jest (upval), render (upval), ExpectFunction (upval), Callback1 (upval)
		local FnResult = Jest.fn()
		local SectionHeader = render("SectionHeader", {
			titleText = "Top Games",
			subtitleText = "Updated daily",
			onTitleActivated = FnResult
		})
		ExpectFunction(SectionHeader.getByText("Updated daily")).toBeDefined()
		Callback1(SectionHeader.getByText("Top Games"))
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD draw rightComponent only when the server sends it", function()
		-- upvalues: render (upval), ExpectFunction (upval), Jest (upval)
		local SectionHeader = render("SectionHeader", { titleText = "Top Games" })
		ExpectFunction(SectionHeader.queryByText("Recommended")).toBeNil()
		SectionHeader.unmount()
		local SectionHeader1 = render("SectionHeader", { titleText = "Top Games" }, {
			rightComponent = {
				__isClientBinding = true,
				componentType = "Badge",
				props = { text = "Recommended" },
				analyticsContext = { setLocalAnalyticsData = Jest.fn() }
			}
		})
		ExpectFunction(SectionHeader1.getByText("Recommended")).toBeDefined()
		ExpectFunction(SectionHeader1.getByText("Top Games")).toBeDefined()
	end)
	ItFunction("SHOULD not run onTitleActivated under Directional input", function()
		-- upvalues: v1 (upval), Jest (upval), render (upval), Callback1 (upval), ExpectFunction (upval)
		v1.setPreferredInput("Directional")
		local FnResult = Jest.fn()
		Callback1(render("SectionHeader", { titleText = "Top Games", onTitleActivated = FnResult }).getByText("Top Games"))
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
end)