local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SignalsModule = require(Parent.Signals)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local CreateStepFrameModule = require(Parent.Dev.HostDev.createStepFrame)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local MeasureMountModule = require(Parent.Dev.PageRuntimeDev.View.React.measureMount)
local AiOverviewModule = require(Components.AiOverview)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function Probe(Frame)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame", {
		Size = UDim2.new(1, 0, 0, Frame.height),
		LayoutOrder = Frame.LayoutOrder
	})
end

local StepFrameModule = CreateStepFrameModule(ReactTestingLibraryModule.act)

local function _(CompactHeight)
	-- upvalues: Callback (copy), CreateTestDisplayStoreModule (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), Probe (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), SignalsModule (copy), MeasureMountModule (copy), AiOverviewModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), WaitUntilModule (copy), StepFrameModule (copy)
	local function once()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), Probe (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), SignalsModule (upval), CompactHeight (copy), MeasureMountModule (upval), AiOverviewModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), WaitUntilModule (upval), StepFrameModule (upval)
		Callback({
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
		local v1, v2 = CreateViewModelParentModule()
		
		local function leaf(Height)
			-- upvalues: ChildNodeFunction (upval), v1 (copy), SignalsModule (upval)
			return (ChildNodeFunction(v1, (SignalsModule.createSignal({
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
			titleComponent = leaf(30),
			content = { content_1 = leaf(900) },
			compactHeight = CompactHeight
		}
		local v3 = MeasureMountModule(function()
			-- upvalues: v1 (copy), AiOverviewModule (upval), config (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), WaitUntilModule (upval), StepFrameModule (upval)
			local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				View = TypedReactModule.createElement(AiOverviewModule.react(), {
					viewModel = v1.createChild(AiOverviewModule.definition, function()
						-- upvalues: config (upval)
						return config
					end)()
				})
			}))
			WaitUntilModule(function(): boolean
				-- upvalues: RenderResult (copy)
				return RenderResult.getByTestId("--sdui-ai-overview-viewport").AbsoluteSize.Y >= 900
			end, "body laid out in the viewport", nil, StepFrameModule)
		end)
		v3.stop()
		ReactTestingLibraryModule.cleanup()
		v2()
		
		return v3
	end
	
	once()
	
	return (once())
end

DescribeFunction("AiOverview render count", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateTestDisplayStoreModule (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), Probe (copy), CreateViewModelParentModule (copy), ChildNodeFunction (copy), SignalsModule (copy), MeasureMountModule (copy), AiOverviewModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), WaitUntilModule (copy), StepFrameModule (copy), ExpectFunction (copy), AssertWithinCostModule (copy), ParityCostsModule (copy)
	ItFunction("SHOULD draw its View once on mount without a compactHeight, under lua-apps' count", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), Probe (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), SignalsModule (upval), MeasureMountModule (upval), AiOverviewModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), WaitUntilModule (upval), StepFrameModule (upval), ExpectFunction (upval), AssertWithinCostModule (upval), ParityCostsModule (upval)
		local CompactHeight = nil
		
		local function once()
			-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), Probe (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), SignalsModule (upval), CompactHeight (copy), MeasureMountModule (upval), AiOverviewModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), WaitUntilModule (upval), StepFrameModule (upval)
			Callback({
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
			local v1, v2 = CreateViewModelParentModule()
			
			local function leaf(Height)
				-- upvalues: ChildNodeFunction (upval), v1 (copy), SignalsModule (upval)
				return (ChildNodeFunction(v1, (SignalsModule.createSignal({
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
				titleComponent = leaf(30),
				content = { content_1 = leaf(900) },
				compactHeight = CompactHeight
			}
			local v3 = MeasureMountModule(function()
				-- upvalues: v1 (copy), AiOverviewModule (upval), config (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), WaitUntilModule (upval), StepFrameModule (upval)
				local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
					View = TypedReactModule.createElement(AiOverviewModule.react(), {
						viewModel = v1.createChild(AiOverviewModule.definition, function()
							-- upvalues: config (upval)
							return config
						end)()
					})
				}))
				WaitUntilModule(function(): boolean
					-- upvalues: RenderResult (copy)
					return RenderResult.getByTestId("--sdui-ai-overview-viewport").AbsoluteSize.Y >= 900
				end, "body laid out in the viewport", nil, StepFrameModule)
			end)
			v3.stop()
			ReactTestingLibraryModule.cleanup()
			v2()
			
			return v3
		end
		
		once()
		local OnceResult = once()
		ExpectFunction(OnceResult.renders.AiOverviewView).toBe(1)
		AssertWithinCostModule(ParityCostsModule["sdui-shared-content:modules/server-driven-ui/sdui-shared-content/src/Components/SduiAiOverview.lua"].mount, { renders = OnceResult.renders.AiOverviewView })
	end)
end)