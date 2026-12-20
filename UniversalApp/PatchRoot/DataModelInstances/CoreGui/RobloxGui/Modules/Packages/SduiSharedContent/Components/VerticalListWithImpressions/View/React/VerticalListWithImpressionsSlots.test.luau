local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local MeasureMountModule = require(Parent.Dev.PageRuntimeDev.View.React.measureMount)
local VerticalListWithImpressionsModule = require(Components.VerticalListWithImpressions)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)
local SduiSharedContentModulesServerDrivenUiSduiSharedContentSrcComponentsSduiVerticalListWithImpressionsLua = ParityCostsModule["sdui-shared-content:modules/server-driven-ui/sdui-shared-content/src/Components/SduiVerticalListWithImpressions.lua"]

local function Probe()
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame", { Size = UDim2.new(1, 0, 0, 10) })
end

local function _()
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), Probe (copy), CreateViewModelParentModule (copy), MeasureMountModule (copy), VerticalListWithImpressionsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local function once()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), Probe (upval), CreateViewModelParentModule (upval), MeasureMountModule (upval), VerticalListWithImpressionsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		InstallTestEnvironmentModule()
		GetSduiNodeDefinitionsModule().register("Probe", function()
			return {}
		end)
		GetSduiComponentViewsModule().register("Probe", function()
			-- upvalues: Probe (upval)
			return { component = Probe }
		end)
		local v1, v2 = CreateViewModelParentModule({ rootKey = "app" })
		local Items = {}
		
		for _ = 1, 3 do
			table.insert(Items, {
				componentType = "Probe",
				props = {},
				analyticsContext = { setLocalAnalyticsData = function() end }
			})
		end
		local v3 = MeasureMountModule(function()
			-- upvalues: v1 (copy), VerticalListWithImpressionsModule (upval), Items (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
				View = TypedReactModule.createElement(VerticalListWithImpressionsModule.react(), {
					viewModel = v1.createChild(VerticalListWithImpressionsModule.definition, function()
						-- upvalues: Items (upval)
						return {
							debugName = "List",
							sduiContext = {
								appPage = "Home",
								dataUpdatedTimestamp = 0,
								dependencies = {
									logger = {
										reportError = function() end,
										reportCounter = function() end
									}
								}
							},
							analyticsContext = {},
							componentConfig = {
								componentType = "VerticalListWithImpressions",
								props = {},
								analyticsContext = {}
							},
							items = Items
						}
					end)(false)
				})
			}))
		end)
		v3.stop()
		ReactTestingLibraryModule.cleanup()
		v2()
		
		return v3
	end
	
	once()
	
	return (once())
end

DescribeFunction("VerticalListWithImpressions item frame cost", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), Probe (copy), CreateViewModelParentModule (copy), MeasureMountModule (copy), VerticalListWithImpressionsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), ExpectFunction (copy), AssertWithinCostModule (copy), SduiSharedContentModulesServerDrivenUiSduiSharedContentSrcComponentsSduiVerticalListWithImpressionsLua (copy)
	ItFunction("SHOULD draw each item's frame once and take no more hook slots per item than lua-apps' tagged item", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), Probe (upval), CreateViewModelParentModule (upval), MeasureMountModule (upval), VerticalListWithImpressionsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), ExpectFunction (upval), AssertWithinCostModule (upval), SduiSharedContentModulesServerDrivenUiSduiSharedContentSrcComponentsSduiVerticalListWithImpressionsLua (upval)
		local function once()
			-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), Probe (upval), CreateViewModelParentModule (upval), MeasureMountModule (upval), VerticalListWithImpressionsModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
			Callback({ viewport = Vector2.new(800, 600) })
			InstallTestEnvironmentModule()
			GetSduiNodeDefinitionsModule().register("Probe", function()
				return {}
			end)
			GetSduiComponentViewsModule().register("Probe", function()
				-- upvalues: Probe (upval)
				return { component = Probe }
			end)
			local v1, v2 = CreateViewModelParentModule({ rootKey = "app" })
			local Items = {}
			
			for _ = 1, 3 do
				table.insert(Items, {
					componentType = "Probe",
					props = {},
					analyticsContext = { setLocalAnalyticsData = function() end }
				})
			end
			local v3 = MeasureMountModule(function()
				-- upvalues: v1 (copy), VerticalListWithImpressionsModule (upval), Items (copy), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
				ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
					View = TypedReactModule.createElement(VerticalListWithImpressionsModule.react(), {
						viewModel = v1.createChild(VerticalListWithImpressionsModule.definition, function()
							-- upvalues: Items (upval)
							return {
								debugName = "List",
								sduiContext = {
									appPage = "Home",
									dataUpdatedTimestamp = 0,
									dependencies = {
										logger = {
											reportError = function() end,
											reportCounter = function() end
										}
									}
								},
								analyticsContext = {},
								componentConfig = {
									componentType = "VerticalListWithImpressions",
									props = {},
									analyticsContext = {}
								},
								items = Items
							}
						end)(false)
					})
				}))
			end)
			v3.stop()
			ReactTestingLibraryModule.cleanup()
			v2()
			
			return v3
		end
		
		once()
		local OnceResult = once()
		ExpectFunction(OnceResult.renders.SduiCollectionItemFrameView).toBe(3)
		AssertWithinCostModule(SduiSharedContentModulesServerDrivenUiSduiSharedContentSrcComponentsSduiVerticalListWithImpressionsLua.loadMore, {
			renders = OnceResult.renders.SduiCollectionItemFrameView / 3,
			hookSlots = OnceResult.hookSlots.SduiCollectionItemFrameView
		})
	end)
end)