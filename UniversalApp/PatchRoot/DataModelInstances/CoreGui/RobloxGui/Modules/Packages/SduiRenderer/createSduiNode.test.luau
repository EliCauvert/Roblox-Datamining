local Parent = script:FindFirstAncestor("SduiRenderer").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local BuildConfigForComponentFunction = require(Parent.SduiBuilder.SduiClientBindingBuilder).buildConfigForComponent
local CreateBuilderConfigModule = require(Parent.SduiBuilder.createBuilderConfig)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
local CreatePulseModule = require(Parent.Pulse.createPulse)
local InputsMappingFunction = require(Parent.SduiRenderer.createSduiNode).inputsMapping
local NodeFunction = require(Parent.SduiRenderer.createSduiNode).node
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local SduiPoolEntryHelpersModule = require(Parent.SduiBuilder.PropBuilder.SduiPoolEntryHelpers)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Callback1 = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)
local Component = {
	name = "Card",
	viewModel = function(p1)
		-- upvalues: SignalsModule (copy)
		local Flag = false
		p1.scope.onDispose(function()
			-- upvalues: Flag (ref)
			Flag = true
		end)
		
		return {
			title = SignalsModule.createComputed(function(p2)
				-- upvalues: p1 (copy)
				return p1.inputs(p2).title
			end),
			disposed = function()
				-- upvalues: Flag (ref)
				return Flag
			end
		}
	end
}

local function installHost()
	-- upvalues: Callback (copy), GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), Component (copy)
	local CallbackResult = Callback()
	local SduiNodeDefinitionsModule = GetSduiNodeDefinitionsModule()
	SduiNodeDefinitionsModule.register("Card", function()
		-- upvalues: InputsMappingFunction (upval), Component (upval)
		return {
			mapping = InputsMappingFunction({
				component = Component,
				inputs = function(p1, p2)
					local Title = p1.props(p2).title
					
					return if typeof(Title) == "string" then { title = Title } else nil
				end
			})
		}
	end)
	SduiNodeDefinitionsModule.register("Row", function()
		return {}
	end)
	
	return CallbackResult
end

local function inputsOf(Config)
	return {
		debugName = "root",
		config = Config,
		sduiContext = {
			appPage = "Home",
			dependencies = {
				logger = { reportError = function() end }
			}
		}
	}
end

DescribeFunction("SDUI nodes", function()
	-- upvalues: ItFunction (copy), installHost (copy), SignalsModule (copy), CreateViewModelParentModule (copy), inputsOf (copy), ChildNodeFunction (copy), ExpectFunction (copy), GetSduiNodeDefinitionsModule (copy), InputsMappingFunction (copy), Component (copy), GetFunction (copy), CountNodesModule (copy), NodeFunction (copy), CreatePulseModule (copy), Callback1 (copy), InstallTestEnvironmentModule (copy), CreateBuilderConfigModule (copy), BuildConfigForComponentFunction (copy), GetStoreModule (copy), TypedTutilsModule (copy), SduiPoolEntryHelpersModule (copy), DescribeFunction (copy)
	ItFunction("merges props and owns nested and list children", function()
		-- upvalues: installHost (upval), SignalsModule (upval), CreateViewModelParentModule (upval), inputsOf (upval), ChildNodeFunction (upval), ExpectFunction (upval)
		installHost()
		local config = {
			componentType = "Row",
			hasBindings = true,
			props = { title = "static", size = 1 },
			propSignals = {
				title = SignalsModule.createSignal({ data = "bound" }),
				items = SignalsModule.createSignal({
					data = {
						{
							componentType = "Row",
							props = { label = "a" },
							analyticsContext = {}
						},
						{
							componentType = "Card",
							props = { title = "b" },
							analyticsContext = {}
						}
					}
				})
			},
			nestedComponentConfigListPropSignalNames = { items = true },
			nestedComponentConfigs = {
				header = {
					componentType = "Card",
					props = { title = "h" },
					analyticsContext = {}
				}
			},
			analyticsContext = {}
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local InputsOfResult = inputsOf(config)
		InputsOfResult.extraLocalProps = { size = 2 }
		local v1 = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal(InputsOfResult)))(false)
		ExpectFunction(v1.status(false)).toBe("ready")
		local PropsResult = v1.props(false)
		ExpectFunction(PropsResult.title).toBe("bound")
		ExpectFunction(PropsResult.size).toBe(2)
		ExpectFunction(PropsResult.items).toBeNil()
		ExpectFunction(v1.nestedProps(false)).toEqual({ "header" })
		ExpectFunction(v1.listProps(false)).toEqual({ "items" })
		ExpectFunction(v1.nested("header", false).component(false).title(false)).toBe("h")
		local Items = v1.lists("items", false)
		ExpectFunction(Items[1].identity).toBe("items_1_Row")
		ExpectFunction(Items[2].identity).toBe("items_2_Card")
		ExpectFunction(Items[1].viewModel.props(false).layoutOrder).toBe(1)
		ExpectFunction(Items[1].viewModel.component(false)).toBeNil()
		ViewModelParentModule2()
	end)
	ItFunction("makes a component's Inputs from the registration's arguments when no owned mapping does", function()
		-- upvalues: installHost (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), CreateViewModelParentModule (upval), inputsOf (upval), ChildNodeFunction (upval), SignalsModule (upval), ExpectFunction (upval)
		installHost()
		local InputsResult = nil
		local v1 = nil
		GetSduiNodeDefinitionsModule().register("Made", function()
			-- upvalues: InputsMappingFunction (upval), InputsResult (ref), v1 (ref)
			return {
				mapping = InputsMappingFunction({
					inherited = "inherited",
					component = {
						name = "Made",
						viewModel = function(p1)
							-- upvalues: InputsResult (upval)
							InputsResult = p1.inputs(false)
							
							return {}
						end
					},
					nested = { "header" },
					lists = { "items" },
					context = { page = "appPage" },
					nodeProps = { footer = "footerSlot" },
					configProps = { "badge" },
					renderedInputs = function(p1, p2)
						local ViewModels = {}
						local Items = p1.lists("items", p2)
						local Items1 = Items or {}
						for _, value in Items1 do
							ViewModels[value.identity] = value.viewModel
						end
						return {
							title = p1.props(p2).title,
							size = p1.props(p2).size,
							header = p1.nested("header", p2),
							items = if Items == nil then nil else ViewModels,
							inherited = p1.inherited(p2),
							page = p1.sduiContext(p2).appPage
						}
					end,
					renderedConfigs = function(p3, p4, Callback)
						return { badge = Callback(p3, p4, "badge") }
					end,
					create = function(_, p3)
						-- upvalues: v1 (upval)
						v1 = p3
						
						return {}
					end
				})
			}
		end)
		local Badge = {
			componentType = "Card",
			props = { title = "c" },
			analyticsContext = {}
		}
		local config = {
			componentType = "Made",
			props = { title = "static" },
			nestedComponentConfigs = { header = Badge, footer = Badge, badge = Badge },
			analyticsContext = {}
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local InputsOfResult = inputsOf(config)
		InputsOfResult.extraLocalProps = { size = 7 }
		local v2 = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal(InputsOfResult)))(false)
		ExpectFunction(InputsResult.title).toBe("static")
		ExpectFunction(InputsResult.size).toBe(7)
		ExpectFunction(InputsResult.footer).toBeNil()
		ExpectFunction(InputsResult.badge).toBeNil()
		ExpectFunction(InputsResult.header.componentType).toBe("Card")
		ExpectFunction(InputsResult.items).toBeNil()
		ExpectFunction(InputsResult.inherited).toBe(v2.inherited(false))
		ExpectFunction(InputsResult.page).toBe("Home")
		ExpectFunction(v1.inputs(v2, false).title).toBe("static")
		ExpectFunction(v1.inputs(v2, false).size).toBe(7)
		ExpectFunction(v1.configs(v2, false).badge.componentType).toBe("Card")
		ExpectFunction(v2.slots(false).footerSlot.componentType).toBe("Card")
		ViewModelParentModule2()
	end)
	ItFunction("keeps its list slots while a recompute leaves the same children", function()
		-- upvalues: installHost (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), Component (upval), SignalsModule (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), inputsOf (upval), ExpectFunction (upval)
		installHost()
		GetSduiNodeDefinitionsModule().register("Shelf", function()
			-- upvalues: InputsMappingFunction (upval), Component (upval)
			return {
				mapping = InputsMappingFunction({
					component = Component,
					inputs = function()
						return { title = "shelf" }
					end,
					listNodeProps = { items = "children" }
				})
			}
		end)
		local config = { componentType = "Row", props = {}, analyticsContext = {} }
		local Signal, Signal2 = SignalsModule.createSignal({ data = { config, config } })
		local config1 = {
			componentType = "Shelf",
			hasBindings = true,
			props = {},
			propSignals = { items = Signal },
			nestedComponentConfigListPropSignalNames = { items = true },
			analyticsContext = {}
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
		local v2 = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf(config1)))))(false)
		local SlotListsResult = v2.slotLists(false)
		ExpectFunction(SlotListsResult.children).never.toBeNil()
		Signal2({ data = { config, config } })
		ExpectFunction(v2.slotLists(false)).toBe(SlotListsResult)
		ViewModelParentModule2()
	end)
	ItFunction("sets the config's local analytics data before its component is built", function()
		-- upvalues: installHost (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), inputsOf (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), SignalsModule (upval), ExpectFunction (upval)
		installHost()
		local AnalyticsDataSnapshot = nil
		local LocalAnalyticsData = nil
		local AnalyticsContext = {
			setLocalAnalyticsData = function(_, Value)
				-- upvalues: LocalAnalyticsData (ref)
				LocalAnalyticsData = Value
			end,
			getAnalyticsDataSnapshot = function()
				-- upvalues: LocalAnalyticsData (ref)
				return LocalAnalyticsData or {}
			end
		}
		GetSduiNodeDefinitionsModule().register("Tagged", function()
			-- upvalues: InputsMappingFunction (upval), AnalyticsDataSnapshot (ref), AnalyticsContext (copy)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = "Tagged",
						viewModel = function(_)
							-- upvalues: AnalyticsDataSnapshot (upval), AnalyticsContext (upval)
							AnalyticsDataSnapshot = AnalyticsContext.getAnalyticsDataSnapshot()
							
							return {}
						end
					},
					inputs = function()
						return {}
					end
				})
			}
		end)
		local InputsOfResult = inputsOf({
			componentType = "Tagged",
			props = {},
			analyticsContext = AnalyticsContext
		})
		InputsOfResult.localAnalyticsData = { collectionPosition = 3 }
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal(InputsOfResult)))(false)
		ExpectFunction(AnalyticsDataSnapshot.collectionPosition).toBe(3)
		ViewModelParentModule2()
	end)
	ItFunction("creates its static nested and list children at construction; a first read creates nothing for them", function()
		-- upvalues: installHost (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), Component (upval), SignalsModule (upval), GetFunction (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), inputsOf (upval), ExpectFunction (upval), CountNodesModule (upval), NodeFunction (upval)
		installHost()
		GetSduiNodeDefinitionsModule().register("Slotted", function()
			-- upvalues: InputsMappingFunction (upval), Component (upval)
			return {
				mapping = InputsMappingFunction({
					component = Component,
					inputs = function()
						return { title = "slotted" }
					end,
					nodeProps = { header = "top" },
					listNodeProps = { items = "children" }
				})
			}
		end)
		
		local function configOf(ComponentType)
			-- upvalues: SignalsModule (upval)
			return {
				hasBindings = true,
				componentType = ComponentType,
				propSignals = {
					items = SignalsModule.createSignal({
						data = {
							{
								componentType = "Card",
								props = { title = "i" },
								analyticsContext = {}
							}
						}
					})
				},
				nestedComponentConfigListPropSignalNames = { items = true },
				nestedComponentConfigs = {
					header = {
						componentType = "Card",
						props = { title = "h" },
						analyticsContext = {}
					}
				},
				analyticsContext = {}
			}
		end
		
		local GetResult = GetFunction()
		
		for _, value in { { type = "Row", own = 0 }, { type = "Slotted", own = 1 } } do
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
			local v2 = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf((configOf(value.type)))))))(false)
			ExpectFunction(#GetResult.roots().app.children).toBe(value.own + 2)
			local Header = nil
			local Items = nil
			ExpectFunction((CountNodesModule(function()
				-- upvalues: Header (ref), v2 (copy), Items (ref)
				Header = v2.nested("header", false)
				Items = v2.lists("items", false)
			end))).toEqual({ computeds = 0, signals = 0, effects = 0 })
			ExpectFunction(Header).never.toBeNil()
			ExpectFunction(#Items).toBe(1)
			ExpectFunction(v2.nested("header", false)).toBe(Header)
			ExpectFunction(#GetResult.roots().app.children).toBe(value.own + 2)
			ExpectFunction(NodeFunction(v2)).toBe(v2)
			ViewModelParentModule2()
		end
	end)
	ItFunction("disposes a filtered node's children and component, and creates them fresh when unfiltered", function()
		-- upvalues: installHost (upval), SignalsModule (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), inputsOf (upval), ExpectFunction (upval), GetFunction (upval)
		installHost()
		local Signal, Signal2 = SignalsModule.createSignal({ data = false })
		local config = {
			componentType = "Card",
			props = { title = "x" },
			componentFilterSignal = Signal,
			analyticsContext = {}
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
		local v3 = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf(config)))))(false)
		local ComponentResult = v3.component(false)
		ExpectFunction(ComponentResult.title(false)).toBe("x")
		local GetResult = GetFunction()
		ExpectFunction(#GetResult.roots().app.children).toBe(1)
		ExpectFunction(GetResult.roots().app.children[1].name).toBe("Card")
		Signal2({ data = true })
		ExpectFunction(v3.status(false)).toBe("filtered")
		ExpectFunction(v3.component(false)).toBeNil()
		ExpectFunction(ComponentResult.disposed()).toBe(true)
		Signal2({ data = false })
		ExpectFunction(v3.component(false)).never.toBe(ComponentResult)
		ViewModelParentModule2()
	end)
	ItFunction("marks a type with no registration unregistered", function()
		-- upvalues: installHost (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), SignalsModule (upval), inputsOf (upval), ExpectFunction (upval)
		installHost()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		ExpectFunction(ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf({ componentType = "Unknown", analyticsContext = {} })))))(false).status(false)).toBe("unregistered")
		ViewModelParentModule2()
	end)
	ItFunction("gives nested nodes the nearest provider's inherited table, an inner parent overriding it", function()
		-- upvalues: installHost (upval), CreatePulseModule (upval), CreateViewModelParentModule (upval), inputsOf (upval), ChildNodeFunction (upval), SignalsModule (upval), ExpectFunction (upval)
		installHost()
		local Pulse = CreatePulseModule().pulse
		local Pulse1 = CreatePulseModule().pulse
		local config = {
			componentType = "Row",
			nestedComponentConfigs = {
				header = { componentType = "Row", analyticsContext = {} }
			},
			analyticsContext = {}
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local InputsOfResult = inputsOf(config)
		InputsOfResult.inherited = { impressionsRequest = Pulse }
		ExpectFunction(ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal(InputsOfResult)))(false).nested("header", false).inherited(false).impressionsRequest).toBe(Pulse)
		local InputsOfResult1 = inputsOf(config)
		InputsOfResult1.inherited = { impressionsRequest = Pulse1 }
		ExpectFunction(ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal(InputsOfResult1)))(false).nested("header", false).inherited(false).impressionsRequest).toBe(Pulse1)
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD cost one computed for each bound name the component reads, and none for one it never reads", function()
		-- upvalues: installHost (upval), GetSduiNodeDefinitionsModule (upval), SignalsModule (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), ChildNodeFunction (upval), inputsOf (upval), ExpectFunction (upval)
		installHost()
		local list = {
			"a",
			"b",
			"c",
			"d",
			"e"
		}
		local Bindings = {}
		
		for _, value in list do
			Bindings[value] = "nonNil"
		end
		GetSduiNodeDefinitionsModule().register("Wide", function()
			-- upvalues: Bindings (copy)
			return { bindings = Bindings }
		end)
		
		local function computedsReading(p1)
			-- upvalues: list (copy), SignalsModule (upval), CreateViewModelParentModule (upval), CountNodesModule (upval), ChildNodeFunction (upval), inputsOf (upval), ExpectFunction (upval)
			local PropSignals = {}
			
			for Data, value in list do
				PropSignals[value] = SignalsModule.createSignal({ data = Data })
			end
			local config = {
				componentType = "Wide",
				hasBindings = true,
				props = {},
				propSignals = PropSignals,
				analyticsContext = {}
			}
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			local CountNodesModuleResult = CountNodesModule(function()
				-- upvalues: ChildNodeFunction (upval), ViewModelParentModule (copy), SignalsModule (upval), inputsOf (upval), config (copy), p1 (copy), ExpectFunction (upval), list (upval)
				local PropsResult = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf(config)))))(false).props(false)
				
				for i = 1, p1 do
					ExpectFunction(PropsResult[list[i]](false)).toBe(i)
				end
			end)
			ViewModelParentModule2()
			
			return CountNodesModuleResult.computeds
		end
		
		local DsReading: number = computedsReading(0)
		ExpectFunction((computedsReading(1))).toBe(DsReading + 1)
		ExpectFunction((computedsReading(5))).toBe(DsReading + 5)
	end)
	ItFunction("SHOULD read the design-token store once for a node with three token props", function()
		-- upvalues: Callback1 (upval), InstallTestEnvironmentModule (upval), CreateBuilderConfigModule (upval), BuildConfigForComponentFunction (upval), GetStoreModule (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), SignalsModule (upval), inputsOf (upval), ExpectFunction (upval)
		Callback1()
		InstallTestEnvironmentModule()
		
		local function tokenProp()
			return {
				descriptor = { name = "FloatProp" },
				kind = { type = "token", value = "Config.UI.Scale" }
			}
		end
		
		local ConfigForComponent = BuildConfigForComponentFunction({
			kind = {
				type = "Synthetic",
				value = {
					shared = { component_type = "UI_COMPONENT_TYPE_TEXT", data = {} },
					props = {
						first = tokenProp(),
						second = tokenProp(),
						third = tokenProp()
					}
				}
			}
		}, function()
			return {}
		end, (CreateBuilderConfigModule({
			appPage = "Home",
			debugName = "Tokens",
			configKey = "Tokens",
			getTemplateForRobloxComponent = function()
				return nil
			end,
			resolveTranslation = function()
				return nil
			end
		})))
		local StoreModule = GetStoreModule()
		local Scale = StoreModule.getTokens(false).Config.UI.Scale
		local GetTokensFunction = StoreModule.getTokens
		local Count = 0
		
		function StoreModule.getTokens(p2)
			-- upvalues: Count (ref), GetTokensFunction (copy)
			Count += 1
			
			return GetTokensFunction(p2)
		end
		
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local PropsResult = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf(ConfigForComponent)))))(false).props(false)
		StoreModule.getTokens = GetTokensFunction
		ViewModelParentModule2()
		ExpectFunction({ PropsResult.first, PropsResult.second, PropsResult.third }).toEqual({ Scale, Scale, Scale })
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD not re-run a static node's readers while its inputs table is unchanged", function()
		-- upvalues: installHost (upval), inputsOf (upval), SignalsModule (upval), TypedTutilsModule (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), ExpectFunction (upval)
		installHost()
		local InputsOfResult = inputsOf({
			componentType = "Row",
			props = { label = "a" },
			analyticsContext = {}
		})
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local Computed = SignalsModule.createComputed(function(p2)
			-- upvalues: Signal (copy), InputsOfResult (copy)
			Signal(p2)
			
			return table.clone(InputsOfResult)
		end, TypedTutilsModule.shallowEqual)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local v3 = ChildNodeFunction(ViewModelParentModule, Computed)(false)
		local Count = 0
		local Computed1 = SignalsModule.createComputed(function(p2): string
			-- upvalues: Count (ref), v3 (copy)
			Count += 1
			
			return `{v3.status(p2)}:{v3.props(p2).label}`
		end)
		ExpectFunction(Computed1(false)).toBe("ready:a")
		local PropsResult = v3.props(false)
		Signal2(1)
		ExpectFunction(Computed1(false)).toBe("ready:a")
		ExpectFunction(Count).toBe(1)
		ExpectFunction(v3.props(false)).toBe(PropsResult)
		ViewModelParentModule2()
	end)
	ItFunction("SHOULD keep a data-bound node's state stop: a new inputs table with the same state re-runs no reader", function()
		-- upvalues: installHost (upval), SignalsModule (upval), inputsOf (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), ExpectFunction (upval)
		installHost()
		local InputsOfResult = inputsOf({
			componentType = "Row",
			hasBindings = true,
			props = {},
			propSignals = { title = SignalsModule.createSignal({ data = "bound" }) },
			analyticsContext = {}
		})
		local Signal, Signal2 = SignalsModule.createSignal(InputsOfResult)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local v3 = ChildNodeFunction(ViewModelParentModule, Signal)(false)
		local Count = 0
		local Computed = SignalsModule.createComputed(function(p2): string
			-- upvalues: Count (ref), v3 (copy)
			Count += 1
			
			return `{v3.status(p2)}:{v3.props(p2).title}`
		end)
		ExpectFunction(Computed(false)).toBe("ready:bound")
		Signal2(table.clone(InputsOfResult))
		ExpectFunction(Computed(false)).toBe("ready:bound")
		ExpectFunction(Count).toBe(1)
		ViewModelParentModule2()
	end)
	ItFunction("reports a data-bound config with nothing to observe once, and renders with empty state", function()
		-- upvalues: installHost (upval), SduiPoolEntryHelpersModule (upval), CreateViewModelParentModule (upval), SignalsModule (upval), inputsOf (upval), ChildNodeFunction (upval), ExpectFunction (upval)
		local InstallHostResult = installHost()
		local config = { componentType = "Row", props = {}, analyticsContext = {} }
		
		for i, value in SduiPoolEntryHelpersModule.createPoolEntryFns({
			{
				sectionId = "first",
				poolId = "recommended_for_you",
				numberOfRows = 1
			}
		}, function()
			return {}
		end, function()
			return {}
		end, { configKey = "createSduiNodeTest" }, { name = "test", appPage = "Home" }, nil, nil).entryConfigExtrasFunction({
			identifier = "first",
			sourceMode = "data",
			inputs = nil,
			template = nil,
			isInline = false,
			sortRankProp = nil,
			item = {}
		}, false) do
			config[i] = value
		end
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
		local Signal, Signal2 = SignalsModule.createSignal((inputsOf(config)))
		local v3 = ChildNodeFunction(ViewModelParentModule, Signal)(false)
		local PropsResult = v3.props(false)
		ExpectFunction(PropsResult.componentConfig).toBe(config)
		local List = {}
		
		for i1 in PropsResult do
			if i1 ~= "componentConfig" and i1 ~= "sduiContext" and i1 ~= "debugName" and i1 ~= "analyticsContext" then
				table.insert(List, i1)
			end
		end
		ExpectFunction(List).toEqual({})
		Signal2((inputsOf(config)))
		v3.props(false)
		local List1 = {}
		
		for _, call in InstallHostResult.calls do
			if call.method == "reportError" then
				table.insert(List1, call)
			end
		end
		ExpectFunction(#List1).toBe(1)
		ExpectFunction(List1[1].arguments[1]).toBe("a data-binding signal needs a prop signal, a filter signal or extra local prop signals; built an empty one")
		ExpectFunction(List1[1].arguments[2]).toBeNil()
		ExpectFunction(#InstallHostResult.takeReportedErrors()).toBe(1)
		ViewModelParentModule2()
	end)
	ItFunction("hands configProps a nested config the data resolves, as it resolves", function()
		-- upvalues: installHost (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), SignalsModule (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), inputsOf (upval), ExpectFunction (upval)
		installHost()
		local v4 = nil
		GetSduiNodeDefinitionsModule().register("Badged", function()
			-- upvalues: InputsMappingFunction (upval), v4 (ref)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = "Badged",
						viewModel = function()
							return {}
						end
					},
					configProps = { "badge" },
					renderedInputs = function()
						return {}
					end,
					renderedConfigs = function(p2, p3, Callback)
						return { badge = Callback(p2, p3, "badge") }
					end,
					create = function(_, p2)
						-- upvalues: v4 (upval)
						v4 = p2
						
						return {}
					end
				})
			}
		end)
		local config = {
			componentType = "Card",
			props = { title = "c" },
			analyticsContext = {}
		}
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local config1 = {
			componentType = "Badged",
			hasBindings = true,
			props = {},
			propSignals = {
				badge = function(p2)
					-- upvalues: Signal (copy)
					return { isNestedComponentConfig = true, data = Signal(p2) }
				end
			},
			analyticsContext = {}
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local v5 = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf(config1)))))(false)
		ExpectFunction(v4.configs(v5, false).badge).toBeNil()
		Signal2(config)
		ExpectFunction(v4.configs(v5, false).badge.componentType).toBe("Card")
		ViewModelParentModule2()
	end)
	ItFunction("hands a nested child the props its parent's owned mapping sets on it, as they change", function()
		-- upvalues: installHost (upval), SignalsModule (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), inputsOf (upval), ExpectFunction (upval)
		installHost()
		local Signal, Signal2 = SignalsModule.createSignal(3)
		local Callback = nil
		GetSduiNodeDefinitionsModule().register("Indexed", function()
			-- upvalues: InputsMappingFunction (upval), Callback (ref)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = "Indexed",
						viewModel = function(p2)
							-- upvalues: Callback (upval)
							Callback = p2.inputs
							
							return {}
						end
					},
					renderedInputs = function(p2, p3)
						return { index = p2.props(p3).index }
					end
				})
			}
		end)
		GetSduiNodeDefinitionsModule().register("Outer", function()
			-- upvalues: InputsMappingFunction (upval), Signal (copy)
			return {
				mapping = InputsMappingFunction({
					component = {
						name = "Outer",
						viewModel = function()
							-- upvalues: Signal (upval)
							return { index = Signal }
						end
					},
					nested = { "inner" },
					renderedInputs = function(p2, p3)
						return { inner = p2.nested("inner", p3) }
					end,
					nestedChildProps = function(p2)
						return {
							inner = {
								index = function(p3)
									-- upvalues: p2 (copy)
									local ComponentResult = p2.component(p3 or false)
									
									return if ComponentResult then ComponentResult.index(p3 or false) else nil
								end
							}
						}
					end
				})
			}
		end)
		local config = {
			componentType = "Outer",
			props = {},
			nestedComponentConfigs = {
				inner = {
					componentType = "Indexed",
					props = {},
					analyticsContext = {}
				}
			},
			analyticsContext = {}
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf(config)))))(false).nested("inner", false)
		ExpectFunction(Callback(false).index).toBe(3)
		Signal2(4)
		ExpectFunction(Callback(false).index).toBe(4)
		ViewModelParentModule2()
	end)
	ItFunction("hands each list child the props its parent's owned mapping sets on the list, as they change", function()
		-- upvalues: installHost (upval), SignalsModule (upval), InputsMappingFunction (upval), GetSduiNodeDefinitionsModule (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), inputsOf (upval), ExpectFunction (upval)
		installHost()
		local Signal, Signal2 = SignalsModule.createSignal(3)
		
		local function outer(p2)
			-- upvalues: InputsMappingFunction (upval), Signal (copy)
			return InputsMappingFunction({
				component = {
					name = "ListOuter",
					viewModel = function()
						-- upvalues: Signal (upval)
						return { index = Signal }
					end
				},
				lists = { "items" },
				renderedInputs = function(p3, p4)
					p3.lists("items", p4)
					
					return {}
				end,
				nestedChildProps = if p2 then function(p3)
					return {
						items = {
							index = function(p4)
								-- upvalues: p3 (copy)
								local ComponentResult = p3.component(p4 or false)
								
								return if ComponentResult then ComponentResult.index(p4 or false) else nil
							end
						}
					}
				end else nil
			})
		end
		
		local function configOf(ComponentType)
			-- upvalues: SignalsModule (upval)
			return {
				hasBindings = true,
				componentType = ComponentType,
				props = {},
				propSignals = {
					items = SignalsModule.createSignal({
						data = {
							{ componentType = "Row", props = {}, analyticsContext = {} },
							{ componentType = "Row", props = {}, analyticsContext = {} }
						}
					})
				},
				nestedComponentConfigListPropSignalNames = { items = true },
				analyticsContext = {}
			}
		end
		
		GetSduiNodeDefinitionsModule().register("ListOuter", function()
			-- upvalues: outer (copy)
			return { mapping = outer(true) }
		end)
		GetSduiNodeDefinitionsModule().register("PlainListOuter", function()
			-- upvalues: outer (copy)
			return { mapping = outer(false) }
		end)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local Items = ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf((configOf("ListOuter")))))))(false).lists("items", false)
		ExpectFunction(#Items).toBe(2)
		ExpectFunction(Items[1].viewModel.props(false).index).toBe(3)
		ExpectFunction(Items[2].viewModel.props(false).index).toBe(3)
		ExpectFunction(Items[2].viewModel.props(false).layoutOrder).toBe(2)
		Signal2(4)
		ExpectFunction(Items[1].viewModel.props(false).index).toBe(4)
		ExpectFunction(Items[2].viewModel.props(false).index).toBe(4)
		ExpectFunction(ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf((configOf("PlainListOuter")))))))(false).lists("items", false)[1].viewModel.props(false).index).toBeNil()
		local InstallHostResult = installHost()
		GetSduiNodeDefinitionsModule().register("RelistOuter", function()
			-- upvalues: outer (copy)
			local OuterResult = outer(false)
			
			return {
				mapping = {
					own = function(p2, p3, p4, p5, Callback)
						-- upvalues: OuterResult (copy)
						assert(Callback("items") == Callback("items", {
							index = function(): number
								return 1
							end
						}), "the existing list is kept")
						
						return OuterResult.own(p2, p3, p4, p5, Callback)
					end
				}
			}
		end)
		ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf((configOf("RelistOuter")))))))(false)
		local Logs = InstallHostResult.recorded.logs
		ExpectFunction(#Logs).toBe(1)
		ExpectFunction(Logs[1].message).toContain("items")
		ViewModelParentModule2()
	end)
	ItFunction("warns, and keeps the child as it is, when props arrive for a nested child that already exists", function()
		-- upvalues: installHost (upval), InputsMappingFunction (upval), GetSduiNodeDefinitionsModule (upval), CreateViewModelParentModule (upval), ChildNodeFunction (upval), SignalsModule (upval), inputsOf (upval), ExpectFunction (upval)
		local InstallHostResult = installHost()
		local InputsMappingResult = InputsMappingFunction({
			component = {
				name = "Wrapped",
				viewModel = function()
					return {}
				end
			},
			renderedInputs = function()
				return {}
			end
		})
		GetSduiNodeDefinitionsModule().register("Wrapped", function()
			-- upvalues: InputsMappingResult (copy)
			return {
				mapping = {
					own = function(p2, p3, p4, Callback, p5)
						-- upvalues: InputsMappingResult (upval)
						assert(Callback("inner") == Callback("inner", {
							index = function(): number
								return 1
							end
						}), "the existing child is kept")
						
						return InputsMappingResult.own(p2, p3, p4, Callback, p5)
					end
				}
			}
		end)
		local config = {
			componentType = "Wrapped",
			props = {},
			nestedComponentConfigs = {
				inner = {
					componentType = "Card",
					props = {},
					analyticsContext = {}
				}
			},
			analyticsContext = {}
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		ChildNodeFunction(ViewModelParentModule, (SignalsModule.createSignal((inputsOf(config)))))(false)
		local Logs = InstallHostResult.recorded.logs
		ExpectFunction(#Logs).toBe(1)
		ExpectFunction(Logs[1].level).toBe("Warning")
		ExpectFunction(Logs[1].message).toContain("inner")
		ViewModelParentModule2()
	end)
	ItFunction("hands a root node's ChildOptions to the parent's createOptionalChild", function()
		-- upvalues: installHost (upval), CreateViewModelParentModule (upval), SignalsModule (upval), ChildNodeFunction (upval), inputsOf (upval), ExpectFunction (upval)
		installHost()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local List = {}
		local Copy = table.clone(ViewModelParentModule)
		
		function Copy.createOptionalChild(p2, p3, p4)
			-- upvalues: List (copy), ViewModelParentModule (copy)
			table.insert(List, p4 or false)
			
			return ViewModelParentModule.createOptionalChild(p2, p3, p4)
		end
		
		local Signal = SignalsModule.createSignal(300)
		local config = { componentType = "Row", props = {}, analyticsContext = {} }
		ChildNodeFunction(Copy, SignalsModule.createSignal((inputsOf(config))), { contentWidth = Signal })
		ChildNodeFunction(Copy, (SignalsModule.createSignal((inputsOf(config)))))
		ExpectFunction(List[1].contentWidth).toBe(Signal)
		ExpectFunction(List[2]).toBe(false)
		ViewModelParentModule2()
	end)
	DescribeFunction("a component whose mapping builds new tables on every call (an overflow menu's items)", function()
		-- upvalues: GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), ChildNodeFunction (upval), SignalsModule (upval), inputsOf (upval), ItFunction (upval), installHost (upval), CreateViewModelParentModule (upval), ExpectFunction (upval)
		local function _(p2)
			-- upvalues: GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval)
			GetSduiNodeDefinitionsModule().register("Menu", function()
				-- upvalues: InputsMappingFunction (upval), p2 (copy)
				return {
					mapping = InputsMappingFunction({
						component = {
							name = "Menu",
							viewModel = function(p3)
								return { inputs = p3.inputs }
							end
						},
						renderedInputs = function(p3, p4)
							-- upvalues: p2 (upval)
							local Items = { p3.props(p4).title }
							
							for _, value in p2 do
								table.insert(Items, value(p4))
							end
							return { items = Items }
						end
					})
				}
			end)
		end
		
		local function menuOf(p3, Title)
			-- upvalues: ChildNodeFunction (upval), SignalsModule (upval), inputsOf (upval)
			return ChildNodeFunction(p3, (SignalsModule.createSignal((inputsOf({
				componentType = "Menu",
				hasBindings = true,
				props = {},
				propSignals = { title = Title },
				analyticsContext = {}
			})))))(false).component(false)
		end
		
		ItFunction("SHOULD hand every read the same inputs until a source the mapping read changes", function()
			-- upvalues: installHost (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), SignalsModule (upval), CreateViewModelParentModule (upval), menuOf (copy), ExpectFunction (upval)
			installHost()
			local t = {}
			GetSduiNodeDefinitionsModule().register("Menu", function()
				-- upvalues: InputsMappingFunction (upval), t (copy)
				return {
					mapping = InputsMappingFunction({
						component = {
							name = "Menu",
							viewModel = function(p3)
								return { inputs = p3.inputs }
							end
						},
						renderedInputs = function(p3, p4)
							-- upvalues: t (upval)
							local Items = { p3.props(p4).title }
							
							for _, value in t do
								table.insert(Items, value(p4))
							end
							return { items = Items }
						end
					})
				}
			end)
			local Signal, Signal2 = SignalsModule.createSignal({ data = "a" })
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			local MenuOfResult = menuOf(ViewModelParentModule, Signal)
			local Signal1, Signal2_1 = SignalsModule.createSignal(0)
			local Computed = SignalsModule.createComputed(function(p3)
				-- upvalues: Signal1 (copy), MenuOfResult (copy)
				Signal1(p3)
				
				return MenuOfResult.inputs(p3).items
			end)
			local ComputedResult = Computed(false)
			Signal2_1(1)
			ExpectFunction(Computed(false)).toBe(ComputedResult)
			ExpectFunction(MenuOfResult.inputs(false).items).toBe(ComputedResult)
			Signal2({ data = "b" })
			ExpectFunction(Computed(false)).toEqual({ "b" })
			ExpectFunction(MenuOfResult.inputs(false).items).toBe(Computed(false))
			ViewModelParentModule2()
		end)
		ItFunction("SHOULD follow every source of a mapping that reads more than three", function()
			-- upvalues: installHost (upval), SignalsModule (upval), GetSduiNodeDefinitionsModule (upval), InputsMappingFunction (upval), CreateViewModelParentModule (upval), menuOf (copy), ExpectFunction (upval)
			installHost()
			local X, X2 = SignalsModule.createSignal("x")
			local Y, Y2 = SignalsModule.createSignal("y")
			local V, V2 = SignalsModule.createSignal("v")
			local list = { X, Y, V }
			GetSduiNodeDefinitionsModule().register("Menu", function()
				-- upvalues: InputsMappingFunction (upval), list (copy)
				return {
					mapping = InputsMappingFunction({
						component = {
							name = "Menu",
							viewModel = function(p3)
								return { inputs = p3.inputs }
							end
						},
						renderedInputs = function(p3, p4)
							-- upvalues: list (upval)
							local Items = { p3.props(p4).title }
							
							for _, value in list do
								table.insert(Items, value(p4))
							end
							return { items = Items }
						end
					})
				}
			end)
			local Signal = SignalsModule.createSignal({ data = "a" })
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
			local MenuOfResult = menuOf(ViewModelParentModule, Signal)
			local Computed = SignalsModule.createComputed(function(p3)
				-- upvalues: MenuOfResult (copy)
				return MenuOfResult.inputs(p3).items
			end)
			local ComputedResult = Computed(false)
			ExpectFunction(ComputedResult).toEqual({ "a", "x", "y", "v" })
			ExpectFunction(MenuOfResult.inputs(false).items).toBe(ComputedResult)
			Y2("z")
			ExpectFunction(Computed(false)).toEqual({ "a", "x", "z", "v" })
			X2("w")
			ExpectFunction(MenuOfResult.inputs(false).items).toEqual({ "a", "w", "z", "v" })
			V2("u")
			ExpectFunction(MenuOfResult.inputs(false).items).toEqual({ "a", "w", "z", "u" })
			ViewModelParentModule2()
		end)
	end)
end)