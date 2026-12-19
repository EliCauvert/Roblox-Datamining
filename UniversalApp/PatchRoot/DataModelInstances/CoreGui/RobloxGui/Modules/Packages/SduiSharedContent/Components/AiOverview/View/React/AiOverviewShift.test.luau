local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FindLayoutShiftModule = require(Parent.Dev.LayoutCoreDev.findLayoutShift)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local AiOverviewModule = require(Components.AiOverview)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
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

DescribeFunction("AiOverview first frame", function()
	-- upvalues: ItFunction (copy), List (copy), SignalsModule (copy), ExpectFunction (copy), FindLayoutShiftModule (copy), ReactTestingLibraryModule (copy), Callback (copy), AwaitFontsPreloadedModule (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), Probe (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), AiOverviewModule (copy), TypedReactModule (copy), FoundationModule (copy)
	ItFunction("draws where it ends up at every width, and pushes what is below it down once when its body arrives", function()
		-- upvalues: List (upval), SignalsModule (upval), ExpectFunction (upval), FindLayoutShiftModule (upval), ReactTestingLibraryModule (upval), Callback (upval), AwaitFontsPreloadedModule (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), Probe (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), AiOverviewModule (upval), TypedReactModule (upval), FoundationModule (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		local List1 = {}
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		ExpectFunction(FindLayoutShiftModule(function(X)
			-- upvalues: ReactTestingLibraryModule (upval), List1 (copy), Callback (upval), AwaitFontsPreloadedModule (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), Probe (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), SignalsModule (upval), Signal2 (copy), AiOverviewModule (upval), Signal (copy), ScreenGui (copy), TypedReactModule (upval), FoundationModule (upval)
			ReactTestingLibraryModule.cleanup()
			
			for _, value in List1 do
				value()
			end
			table.clear(List1)
			local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(X, 800) })
			AwaitFontsPreloadedModule(CallbackResult2, CallbackResult)
			GetSduiNodeDefinitionsModule().register("Probe", function()
				return {}
			end)
			GetSduiComponentViewsModule().register("Probe", function()
				-- upvalues: Probe (upval)
				return { component = Probe }
			end)
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			table.insert(List1, function()
				-- upvalues: ViewModelParentModule2 (copy), CallbackResult2 (copy)
				ViewModelParentModule2()
				CallbackResult2.destroy()
			end)
			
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
			
			Signal2(nil)
			local LeafResult = leaf(30)
			local LeafResult1 = leaf(900)
			local Child = ViewModelParentModule.createChild(AiOverviewModule.definition, SignalsModule.createComputed(function(p1)
				-- upvalues: LeafResult (copy), Signal (upval), LeafResult1 (copy)
				return {
					compactHeight = 300,
					titleComponent = LeafResult,
					content = if Signal(p1) then { content_1 = LeafResult1 } else nil
				}
			end))
			local Frame = Instance.new("Frame")
			Frame.Size = UDim2.fromOffset(X, 1200)
			Frame.BackgroundTransparency = 1
			Frame.Parent = ScreenGui
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				Layout = TypedReactModule.createElement("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
				Overview = TypedReactModule.createElement(AiOverviewModule.react(), { viewModel = Child(false) }),
				Below = TypedReactModule.createElement("Frame", { LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 50) })
			}), { container = Frame })
			
			return Frame
		end, {
			component = "AiOverview",
			widths = { 500, 1200 },
			act = ReactTestingLibraryModule.act,
			states = {
				{
					name = "body arrives",
					cause = "aiOverviewReservedHeight: the body arrives after the title, reserves the compact height and is then measured",
					apply = function()
						-- upvalues: Signal2 (copy)
						Signal2({})
					end
				}
			}
		})).toEqual({})
	end)
end)