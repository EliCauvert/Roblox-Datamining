local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local OtterModule = require(Parent.Otter)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local CreateClickWhenLaidOutModule = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)
local CreateStepFrameModule = require(Parent.Dev.HostDev.createStepFrame)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local AiOverviewModule = require(Components.AiOverview)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback1 = FakeRuntimeHostsModule(AfterEachFunction)
local Callback2 = CreateClickWhenLaidOutModule(ReactTestingLibraryModule.fireEvent)
local Callback = CreateStepFrameModule(ReactTestingLibraryModule.act)
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local ReducedMotion = UserGameSettings.ReducedMotion
local List = {}
AfterEachFunction(function()
	-- upvalues: UserGameSettings (copy), ReducedMotion (copy), ReactTestingLibraryModule (copy), List (copy)
	UserGameSettings.ReducedMotion = ReducedMotion
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function Probe(Frame)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame", {
		Size = UDim2.new(1, 0, 0, Frame.height),
		LayoutOrder = Frame.LayoutOrder
	})
end

local function mount(Height, p1)
	-- upvalues: UserGameSettings (copy), Callback1 (copy), CreateTestDisplayStoreModule (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), Probe (copy), CreateViewModelParentModule (copy), List (copy), ChildNodeFunction (copy), SignalsModule (copy), AiOverviewModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	UserGameSettings.ReducedMotion = p1 ~= nil and p1.reducedMotion == true
	local CallbackResult = Callback1({
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end,
		localeTables = {
			["en-us"] = { ["CommonUI.Controls.Action.ShowMore"] = "Show more" }
		}
	})
	GetSduiNodeDefinitionsModule().register("Probe", function()
		return {}
	end)
	GetSduiComponentViewsModule().register("Probe", function()
		-- upvalues: Probe (upval)
		return { component = Probe }
	end)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	
	local function leaf(Height)
		-- upvalues: ChildNodeFunction (upval), ViewModelParentModule (copy), SignalsModule (upval)
		return (ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal({
			debugName = "leaf",
			config = {
				componentType = "Probe",
				props = { height = Height },
				analyticsContext = {}
			},
			sduiContext = {
				appPage = "Home",
				dependencies = {
					logger = { reportError = function() end }
				}
			}
		})))(false))
	end
	
	local config = {
		compactHeight = 300,
		titleComponent = leaf(30),
		content = { content_1 = leaf(Height) }
	}
	local Omit = p1 and p1.omit or {}
	for _, value in Omit do
		config[value] = nil
	end
	local ViewModel = ViewModelParentModule.createChild(AiOverviewModule.definition, function()
		-- upvalues: config (copy)
		return config
	end)()
	
	return ViewModel, ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
		View = TypedReactModule.createElement(AiOverviewModule.react(), { viewModel = ViewModel })
	})), CallbackResult
end

local function advance()
	-- upvalues: ReactTestingLibraryModule (copy), OtterModule (copy), Callback (copy)
	ReactTestingLibraryModule.act(function()
		-- upvalues: OtterModule (upval)
		OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
	end)
	Callback()
end

local function _(p2)
	return p2.getByTestId("--sdui-ai-overview-viewport").AbsoluteSize.Y
end

DescribeFunction("AiOverviewView", function()
	-- upvalues: ItFunction (copy), mount (copy), WaitUntilModule (copy), Callback (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy), Callback2 (copy), advance (copy), OtterModule (copy)
	ItFunction("SHOULD show the Show more chip only once the content is taller than the clip", function()
		-- upvalues: mount (upval), WaitUntilModule (upval), Callback (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local MountResult, MountResult2 = mount(900)
		WaitUntilModule(function()
			-- upvalues: MountResult (copy)
			return MountResult.isCompact(false)
		end, "tall content measured and clipped", nil, Callback)
		ExpectFunction(MountResult2.queryByTestId("--sdui-ai-overview-toggle")).never.toBeNil()
		ExpectFunction(MountResult2.queryByText("Show more")).never.toBeNil()
		ReactTestingLibraryModule.cleanup()
		local MountResult1, MountResult2_1 = mount(20)
		WaitUntilModule(function(): boolean
			-- upvalues: MountResult1 (copy)
			return not MountResult1.shouldReserveCompactHeight(false)
		end, "short content measured", nil, Callback)
		ExpectFunction(MountResult2_1.queryByTestId("--sdui-ai-overview-toggle")).toBeNil()
	end)
	ItFunction("SHOULD spring the viewport open when the chip is pressed, then drop the chip", function()
		-- upvalues: mount (upval), WaitUntilModule (upval), Callback (upval), ExpectFunction (upval), Callback2 (upval), advance (upval)
		local MountResult, MountResult2, MountResult3 = mount(900)
		WaitUntilModule(function()
			-- upvalues: MountResult (copy)
			return MountResult.isCompact(false)
		end, "tall content measured and clipped", nil, Callback)
		local Y = MountResult2.getByTestId("--sdui-ai-overview-viewport").AbsoluteSize.Y
		ExpectFunction(Y < 900).toBe(true)
		Callback2(MountResult2.getByTestId("--sdui-ai-overview-toggle"))
		ExpectFunction(MountResult.isExpanding(false)).toBe(true)
		WaitUntilModule(function(): boolean
			-- upvalues: MountResult2 (copy), Y (copy)
			local Y1: number = MountResult2.getByTestId("--sdui-ai-overview-viewport").AbsoluteSize.Y
			
			return Y < Y1 and Y1 < 900
		end, "viewport part-way open", nil, advance)
		WaitUntilModule(function(): boolean
			-- upvalues: MountResult (copy)
			return not MountResult.isExpanding(false)
		end, "spring settled", nil, advance)
		WaitUntilModule(function(): boolean
			-- upvalues: MountResult2 (copy)
			return MountResult2.getByTestId("--sdui-ai-overview-viewport").AbsoluteSize.Y == 900
		end, "viewport at the full height", nil, advance)
		ExpectFunction(MountResult2.queryByTestId("--sdui-ai-overview-toggle")).toBeNil()
		ExpectFunction(#MountResult3.recorded.telemetry).toBe(0)
	end)
	ItFunction("SHOULD jump to the full height without a spring under reduced motion", function()
		-- upvalues: mount (upval), WaitUntilModule (upval), Callback (upval), Callback2 (upval), ReactTestingLibraryModule (upval), OtterModule (upval), ExpectFunction (upval)
		local MountResult, MountResult2 = mount(900, { reducedMotion = true })
		WaitUntilModule(function()
			-- upvalues: MountResult (copy)
			return MountResult.isCompact(false)
		end, "tall content measured and clipped", nil, Callback)
		local Y = MountResult2.getByTestId("--sdui-ai-overview-viewport").AbsoluteSize.Y
		Callback2(MountResult2.getByTestId("--sdui-ai-overview-toggle"))
		WaitUntilModule(function(): boolean
			-- upvalues: MountResult2 (copy)
			return MountResult2.getByTestId("--sdui-ai-overview-viewport").AbsoluteSize.Y == 900
		end, "viewport at the full height", nil, function()
			-- upvalues: ReactTestingLibraryModule (upval), OtterModule (upval), Callback (upval), MountResult2 (copy), ExpectFunction (upval), Y (copy)
			ReactTestingLibraryModule.act(function()
				-- upvalues: OtterModule (upval)
				OtterModule.__devAnimationStepSignal:Fire(0.016666666666666666)
			end)
			Callback()
			local Y1 = MountResult2.getByTestId("--sdui-ai-overview-viewport").AbsoluteSize.Y
			ExpectFunction(Y < Y1 and Y1 < 900).toBe(false)
		end)
		ExpectFunction(MountResult2.getByTestId("--sdui-ai-overview-viewport").AbsoluteSize.Y).toBe(900)
		ExpectFunction(MountResult.isExpanding(false)).toBe(false)
	end)
	ItFunction("SHOULD lay out at the full height and draw no chip without a compact height", function()
		-- upvalues: mount (upval), WaitUntilModule (upval), Callback (upval), ExpectFunction (upval)
		local MountResult, MountResult2 = mount(900, { omit = { "compactHeight" } })
		WaitUntilModule(function(): boolean
			-- upvalues: MountResult2 (copy)
			return MountResult2.getByTestId("--sdui-ai-overview-viewport").AbsoluteSize.Y == 900
		end, "content laid out", nil, Callback)
		ExpectFunction(MountResult.isCompact(false)).toBe(false)
		ExpectFunction(MountResult2.queryByTestId("--sdui-ai-overview-toggle")).toBeNil()
	end)
end)