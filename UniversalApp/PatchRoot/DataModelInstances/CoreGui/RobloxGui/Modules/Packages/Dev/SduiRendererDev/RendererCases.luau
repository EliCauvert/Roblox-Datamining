local Parent = script:FindFirstAncestor("SduiRendererDev").Parent.Parent
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local BuildConfigForComponentFunction = require(Parent.SduiBuilder.SduiClientBindingBuilder).buildConfigForComponent
local CreateBuilderConfigModule = require(Parent.SduiBuilder.createBuilderConfig)
local GetSduiActionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiActionHandlerRegistry)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local SduiMockUtilitiesModule = require(Parent.Dev.SduiBuilderDev.SduiMockUtilities)
local SignalsModule = require(Parent.Signals)

local function makeSduiContext()
	local List = {}
	
	return {
		appPage = "RendererConformance",
		dataUpdatedTimestamp = 0,
		dependencies = {
			logger = {
				reportError = function(ErrorType, Dimensions, _)
					-- upvalues: List (copy)
					table.insert(List, { errorType = ErrorType, dimensions = Dimensions })
				end,
				reportCounter = function() end,
				clearSeenErrors = function() end,
				reportSduiV2FeedStats = function() end
			}
		}
	}, List
end

local function prop(Name, p1, MockConditionalOptions)
	return {
		descriptor = { name = Name },
		kind = { type = p1, value = MockConditionalOptions }
	}
end

local function template(Component_type, Props)
	return {
		kind = {
			type = "Synthetic",
			value = {
				shared = { component_type = Component_type, data = {} },
				props = Props
			}
		}
	}
end

local function build(UICOMPONENTTYPETEXT, p1, p2)
	-- upvalues: CreateBuilderConfigModule (copy), BuildConfigForComponentFunction (copy)
	return BuildConfigForComponentFunction(UICOMPONENTTYPETEXT, p2 or function()
		return {}
	end, (CreateBuilderConfigModule({
		appPage = "RendererConformance",
		debugName = "RendererConformance",
		configKey = "RendererConformancePage",
		getTemplateForRobloxComponent = function(p3)
			-- upvalues: p1 (copy)
			return if p1 then p1[p3] else nil
		end,
		resolveTranslation = function()
			return nil
		end
	})))
end

local function config(ComponentType, p1, p2)
	local config = {
		__isClientBinding = true,
		componentType = ComponentType,
		props = p1 or {},
		analyticsData = {},
		analyticsContext = { setLocalAnalyticsData = function() end }
	}
	local P14 = p2 or {}
	for i, value in P14 do
		config[i] = value
	end
	config.hasBindings = config.hasBindings or config.propSignals ~= nil
	
	return config
end

local function setup(p3)
	-- upvalues: makeSduiContext (copy), InstallTestEnvironmentModule (copy)
	local SduiContext, SduiContext2 = makeSduiContext()
	InstallTestEnvironmentModule({
		getDependencies = function(_)
			-- upvalues: SduiContext (copy)
			return SduiContext.dependencies
		end
	})
	p3.registerPrimitives()
	
	return SduiContext, SduiContext2
end

local function benchTree(p3, Callback)
	-- upvalues: config (copy), SignalsModule (copy)
	local Data = {}
	
	for _ = 1, p3 do
		table.insert(Data, Callback())
	end
	return (config("BenchBranch", {}, {
		propSignals = { children = SignalsModule.createSignal({ data = Data }) },
		nestedComponentConfigListPropSignalNames = { children = true }
	}))
end

local function plainShape()
	-- upvalues: config (copy)
	return (config("BenchPlain", {}))
end

local function boundShape()
	-- upvalues: config (copy), SignalsModule (copy)
	return (config("BenchLeaf", { title = "static" }, {
		propSignals = { title = SignalsModule.createSignal({ data = "bound" }) }
	}))
end

local function mappedShape()
	-- upvalues: config (copy)
	return (config("BenchMapped", {}))
end

local function viewOnlyShape()
	-- upvalues: config (copy)
	return (config("BenchViewOnly", {}))
end

local function childrenShape()
	-- upvalues: config (copy), SignalsModule (copy)
	return (config("BenchBranch", {}, {
		nestedComponentConfigs = { child = config("BenchPlain", {}) },
		propSignals = {
			children = SignalsModule.createSignal({ data = { (config("BenchPlain", {})) } })
		},
		nestedComponentConfigListPropSignalNames = { children = true }
	}))
end

local function perNodeOf(p4, p5, BoundShape)
	-- upvalues: benchTree (copy)
	local Mount = p4.measure(benchTree(10, BoundShape), p5).mount
	local Mount1 = p4.measure(benchTree(30, BoundShape), p5).mount
	local t = {}
	
	for _, value in {
		"computeds", "signals", "effects", "subscriptions", "fibers", "renders"
	} do
		t[value] = (Mount1[value] - Mount[value]) / 20
	end
	return t
end

local config1 = {
	computeds = 2,
	signals = 1,
	effects = 0,
	subscriptions = 1,
	renders = 1
}
local config2 = {
	computeds = 3,
	signals = 1,
	effects = 0,
	subscriptions = 1,
	renders = 1
}
local config3 = {
	computeds = 4,
	signals = 3,
	effects = 1,
	subscriptions = 1,
	renders = 1
}
local config4 = {
	computeds = 5,
	signals = 2,
	effects = 2,
	subscriptions = 1,
	renders = 1
}
local list = {
	{ label = "plain", computeds = 0 },
	{ label = "mapped", computeds = 0 },
	{ label = "bound", computeds = 0 },
	{ label = "nested", computeds = 0 },
	{ label = "list", computeds = 1 }
}

return table.freeze({
	{
		name = "renders a built config's registered component with its props",
		run = function(p6, Callback)
			-- upvalues: setup (copy), build (copy), template (copy), prop (copy)
			Callback(p6.render(build((template("UI_COMPONENT_TYPE_TEXT", { text = prop("StringProp", "literal", "Hello") }))), (setup(p6))).hasText("Hello")).toBe(true)
		end
	},
	{
		name = "renders a bound prop and updates it when its source changes",
		run = function(p6, Callback)
			-- upvalues: setup (copy), GetSduiClientPageScopeModule (copy), build (copy), template (copy), prop (copy)
			local SetupResult = setup(p6)
			local RendererConformancePage = GetSduiClientPageScopeModule("RendererConformancePage")
			RendererConformancePage.set("label", "First")
			local RenderResult = p6.render(build((template("UI_COMPONENT_TYPE_TEXT", {
				text = prop("StringProp", "binding_path", "clientPageScope.label")
			}))), SetupResult)
			Callback(RenderResult.hasText("First")).toBe(true)
			RenderResult.act(function()
				-- upvalues: RendererConformancePage (copy)
				RendererConformancePage.set("label", "Second")
			end)
			Callback(RenderResult.hasText("Second")).toBe(true)
			Callback(RenderResult.hasText("First")).toBe(false)
		end
	},
	{
		name = "resolves a built config's compiled props with no prop signals, by its compile-time flag",
		run = function(p6, Callback)
			-- upvalues: setup (copy), GetSduiClientPageScopeModule (copy), build (copy), template (copy), prop (copy)
			local SetupResult = setup(p6)
			local RendererConformancePage = GetSduiClientPageScopeModule("RendererConformancePage")
			RendererConformancePage.set("label", "Compiled")
			local BuildResult = build((template("UI_COMPONENT_TYPE_TEXT", {
				text = prop("StringProp", "binding_path", "clientPageScope.label")
			})))
			Callback(BuildResult.hasBindings).toBe(true)
			BuildResult.propSignals = nil
			local RenderResult = p6.render(BuildResult, SetupResult)
			Callback(RenderResult.hasText("Compiled")).toBe(true)
			RenderResult.act(function()
				-- upvalues: RendererConformancePage (copy)
				RendererConformancePage.set("label", "Recompiled")
			end)
			Callback(RenderResult.hasText("Recompiled")).toBe(true)
			Callback(build((template("UI_COMPONENT_TYPE_TEXT", { text = prop("StringProp", "literal", "Plain") }))).hasBindings).toBe(false)
		end
	},
	{
		name = "renders nothing for a filtered config",
		run = function(p6, Callback)
			-- upvalues: setup (copy), SignalsModule (copy), config (copy)
			local SetupResult = setup(p6)
			local Signal, Signal2 = SignalsModule.createSignal({ data = false })
			local RenderResult = p6.render(config("Text", { text = "Filterable" }, { componentFilterSignal = Signal }), SetupResult)
			Callback(RenderResult.hasText("Filterable")).toBe(true)
			RenderResult.act(function()
				-- upvalues: Signal2 (copy)
				Signal2({ data = true })
			end)
			Callback(RenderResult.hasText("Filterable")).toBe(false)
		end
	},
	{
		name = "renders nothing for a template with a literal is_component_filtered true, and renders it with false",
		run = function(p6, Callback)
			-- upvalues: setup (copy), template (copy), prop (copy), build (copy)
			local SetupResult = setup(p6)
			
			local function filterable(p7)
				-- upvalues: template (upval), prop (upval), build (upval)
				local UICOMPONENTTYPETEXT = template("UI_COMPONENT_TYPE_TEXT", { text = prop("StringProp", "literal", "Literal") })
				UICOMPONENTTYPETEXT.kind.value.shared.is_component_filtered = prop("BoolProp", "literal", p7)
				
				return build(UICOMPONENTTYPETEXT)
			end
			
			Callback(p6.render(filterable(true), SetupResult).hasText("Literal")).toBe(false)
			Callback(p6.render(filterable(false), SetupResult).hasText("Literal")).toBe(true)
		end
	},
	{
		name = "reports NoComponentRegistered for an unregistered type",
		run = function(p6, Callback)
			-- upvalues: setup (copy), config (copy), SduiErrorsModule (copy)
			local SetupResult, SetupResult2 = setup(p6)
			p6.render(config("UnregisteredComponent", {}), SetupResult, nil)
			Callback(#SetupResult2).toBe(1)
			Callback(SetupResult2[1].errorType).toBe(SduiErrorsModule.SduiErrorType.NoComponentRegistered)
			Callback(SetupResult2[1].dimensions.componentType).toBe("UnregisteredComponent")
		end
	},
	{
		name = "refuses a wire component the app treats as unknown: no config reaches the renderer",
		run = function(p6, Callback)
			-- upvalues: setup (copy), template (copy), build (copy)
			setup(p6)
			local UICOMPONENTTYPETABS = template("UI_COMPONENT_TYPE_TABS", {})
			Callback(function()
				-- upvalues: build (upval), UICOMPONENTTYPETABS (copy)
				build(UICOMPONENTTYPETABS)
			end).toThrow("Could not determine ui component type")
		end
	},
	{
		name = "renders nothing when the props fail the registered propInterface",
		run = function(p6, Callback)
			-- upvalues: setup (copy), config (copy)
			local SetupResult = setup(p6)
			Callback(p6.render(config("Chip", { text = "Rejected", leading = "not-a-table" }), SetupResult).hasText("Rejected")).toBe(false)
			Callback(p6.render(config("Chip", { text = "Accepted" }), SetupResult).hasText("Accepted")).toBe(true)
		end
	},
	{
		name = "renders nested configs and config lists, list entries ordered by index",
		run = function(p6, Callback)
			-- upvalues: setup (copy), SignalsModule (copy), config (copy)
			local SetupResult = setup(p6)
			local Signal = SignalsModule.createSignal({
				data = {
					config("Text", { text = "Row one" }),
					(config("Text", { text = "Row two" }))
				}
			})
			Callback(p6.render(config("View", {}, {
				nestedComponentConfigs = { children = config("Text", { text = "Nested" }) }
			}), SetupResult).hasText("Nested")).toBe(true)
			local RenderResult = p6.render(config("View", {}, {
				propSignals = { children = Signal },
				nestedComponentConfigListPropSignalNames = { children = true }
			}), SetupResult)
			Callback(RenderResult.layoutOrderOf("Row one")).toBe(1)
			Callback(RenderResult.layoutOrderOf("Row two")).toBe(2)
		end
	},
	{
		name = "lets extraLocalProps win over config props",
		run = function(p6, Callback)
			-- upvalues: setup (copy), config (copy)
			local RenderResult = p6.render(config("Text", { text = "From config" }), setup(p6), { text = "From parent" })
			Callback(RenderResult.hasText("From parent")).toBe(true)
			Callback(RenderResult.hasText("From config")).toBe(false)
		end
	},
	{
		name = "runs an action prop's handler on press",
		run = function(p6, Callback)
			-- upvalues: setup (copy), GetSduiActionHandlerRegistryModule (copy), build (copy), template (copy), prop (copy)
			local SetupResult = setup(p6)
			local List = {}
			GetSduiActionHandlerRegistryModule().register("Link", {
				skipDefaultActionReport = true,
				handler = function(p7)
					-- upvalues: List (copy)
					table.insert(List, p7)
				end
			})
			p6.render(build((template("UI_COMPONENT_TYPE_BUTTON", {
				text = prop("StringProp", "literal", "Open"),
				on_activated = prop("ActionProp", "value", { kind = { value = { action_type = "ACTION_TYPE_LINK" } } })
			}))), SetupResult).click("Open")
			Callback(#List).toBe(1)
			Callback(List[1].actionType).toBe("Link")
		end
	},
	{
		name = "stays within the per-node counts of a plain, a data-bound, a mapped and a parent node",
		run = function(p6, Callback)
			-- upvalues: setup (copy), perNodeOf (copy), plainShape (copy), boundShape (copy), mappedShape (copy), viewOnlyShape (copy), childrenShape (copy), config1 (copy), config2 (copy), config3 (copy), config4 (copy)
			local SetupResult = setup(p6)
			
			local function _(p7)
				-- upvalues: perNodeOf (upval), p6 (copy), SetupResult (copy)
				return (perNodeOf(p6, SetupResult, p7))
			end
			
			local function within(p7, p8, List)
				-- upvalues: Callback (copy)
				for i, value in List do
					print(`budget {p7} {i}: measured {p8[i]}, ceiling {value}`)
					Callback(p8[i]).toBeLessThanOrEqual(value)
				end
			end
			
			local PerNodeOfResult = perNodeOf(p6, SetupResult, plainShape)
			local PerNodeOfResult1 = perNodeOf(p6, SetupResult, boundShape)
			local PerNodeOfResult2 = perNodeOf(p6, SetupResult, mappedShape)
			local PerNodeOfResult3 = perNodeOf(p6, SetupResult, viewOnlyShape)
			local PerNodeOfResult4 = perNodeOf(p6, SetupResult, childrenShape)
			within("plain", PerNodeOfResult, config1)
			within("bound", PerNodeOfResult1, config2)
			within("mapped", PerNodeOfResult2, config3)
			within("view-only", PerNodeOfResult3, PerNodeOfResult)
			local t = {}
			
			for i, value in PerNodeOfResult4 do
				t[i] = value - PerNodeOfResult[i] * 2
			end
			within("parent", t, config4)
			Callback(PerNodeOfResult.fibers).toBe(2)
			Callback(PerNodeOfResult1.fibers).toBe(2)
			Callback(PerNodeOfResult2.fibers).toBe(2)
			Callback(PerNodeOfResult3.fibers).toBe(2)
		end
	},
	{
		name = "a list of K plain items costs 2 computeds per item over its parent (K = 1, 10, 100)",
		run = function(p9, Callback)
			-- upvalues: setup (copy), benchTree (copy), plainShape (copy), config1 (copy)
			local SetupResult = setup(p9)
			local Mount = p9.measure(benchTree(1, plainShape), SetupResult).mount
			
			for _, value in { 10, 100 } do
				local ComputedsRatio = (p9.measure(benchTree(value, plainShape), SetupResult).mount.computeds - Mount.computeds) / (value - 1)
				print(`budget list of {value} computeds per item: measured {ComputedsRatio}, ceiling {config1.computeds}`)
				Callback(ComputedsRatio).toBeLessThanOrEqual(config1.computeds)
			end
		end
	},
	{
		name = "a leaf's computeds grow by one per bound name its component reads, none per unread one (path, format, conditional)",
		run = function(p10, Callback)
			-- upvalues: setup (copy), prop (copy), SduiMockUtilitiesModule (copy), build (copy), template (copy), perNodeOf (copy), config1 (copy)
			local SetupResult = setup(p10)
			
			local function propsOf(p11, p12)
				-- upvalues: prop (upval), SduiMockUtilitiesModule (upval)
				local StringProps = {}
				
				for i = 1, p11 do
					local ReadName: string = if i <= p12 then `read{i}` else `skip{i}`
					local IRemainder = i % 3
					
					if IRemainder == 1 then
						StringProps[ReadName] = prop("StringProp", "binding_path", "item.title")
					elseif IRemainder == 2 then
						StringProps[ReadName] = prop("StringProp", "format", {
							str = "{count} of {total}",
							args = {
								count = { kind = { type = "binding_path", value = "item.count" } },
								total = { kind = { type = "literal", value = 3 } }
							}
						})
					else
						StringProps[ReadName] = prop("StringProp", "conditional", SduiMockUtilitiesModule.createMockConditionalOptions({
							SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "theme", "dark", { type = "literal", value = "Dark" })
						}))
					end
				end
				return StringProps
			end
			
			local config = { [0] = "Dark", [1] = "Title", [2] = "2 of 3" }
			
			local function _(p13, p14)
				-- upvalues: build (upval), template (upval), propsOf (copy)
				local BuildResult = build(template("UI_COMPONENT_TYPE_TEXT", (propsOf(p13, p14))), nil, function()
					return { theme = "dark", item = { title = "Title", count = 2 } }
				end)
				BuildResult.componentType = "BenchBound"
				
				return BuildResult
			end
			
			local function measure(p13, p14)
				-- upvalues: build (upval), template (upval), propsOf (copy), Callback (copy), config (copy), perNodeOf (upval), p10 (copy), SetupResult (copy)
				local BuildResult = build(template("UI_COMPONENT_TYPE_TEXT", (propsOf(p13, p14))), nil, function()
					return { theme = "dark", item = { title = "Title", count = 2 } }
				end)
				BuildResult.componentType = "BenchBound"
				
				for i = 1, p13 do
					Callback(BuildResult:read(if i <= p14 then `read{i}` else `skip{i}`, false).data).toBe(config[i % 3])
				end
				return perNodeOf(p10, SetupResult, function()
					-- upvalues: p13 (copy), p14 (copy), build (upval), template (upval), propsOf (upval)
					local BuildResult = build(template("UI_COMPONENT_TYPE_TEXT", (propsOf(p13, p14))), nil, function()
						return { theme = "dark", item = { title = "Title", count = 2 } }
					end)
					BuildResult.componentType = "BenchBound"
					
					return BuildResult
				end).computeds
			end
			
			for _, value in { 1, 5, 20 } do
				for _, value1 in { 1, value } do
					local MeasureResult = measure(value, value1)
					print(`bound props {value}, read {value1}: computeds measured {MeasureResult}, lua-apps {value + 3}`)
					Callback(MeasureResult).toBe(config1.computeds + value1)
				end
			end
		end
	},
	{
		name = "a recompute of a bound node and of a conditional prop creates no computed",
		run = function(p15, Callback)
			-- upvalues: setup (copy), SignalsModule (copy), build (copy), CountNodesModule (copy), template (copy), prop (copy), SduiMockUtilitiesModule (copy)
			local SetupResult = setup(p15)
			local First, First2 = SignalsModule.createSignal({ title = "first", theme = "dark" })
			
			local function recompute(UICOMPONENTTYPETEXT, p16): number
				-- upvalues: p15 (copy), build (upval), First (copy), SetupResult (copy), CountNodesModule (upval), First2 (copy)
				local Computeds = 0
				p15.measure(build(UICOMPONENTTYPETEXT, nil, function(p17)
					-- upvalues: First (upval)
					return First(p17)
				end), SetupResult, function()
					-- upvalues: Computeds (ref), CountNodesModule (upval), First2 (upval), p16 (copy)
					Computeds = CountNodesModule(function()
						-- upvalues: First2 (upval), p16 (upval)
						First2(p16)
					end).computeds
				end)
				
				return Computeds
			end
			
			First2({ title = "first", theme = "dark" })
			Callback((recompute(template("UI_COMPONENT_TYPE_TEXT", { text = prop("StringProp", "binding_path", "title") }), { title = "second", theme = "dark" }))).toBe(0)
			First2({ title = "first", theme = "dark" })
			Callback((recompute(template("UI_COMPONENT_TYPE_TEXT", {
				text = prop("StringProp", "conditional", SduiMockUtilitiesModule.createMockConditionalOptions({
					SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "theme", "dark", { type = "literal", value = "Dark" }),
					SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "theme", "light", { type = "literal", value = "Light" })
				}))
			}), { title = "first", theme = "light" }))).toBe(0)
		end
	},
	{
		name = "builds each template shape within lua-apps' per-instance builder counts",
		run = function(_, Callback)
			-- upvalues: InstallTestEnvironmentModule (copy), template (copy), prop (copy), SignalsModule (copy), build (copy), list (copy)
			InstallTestEnvironmentModule()
			local config = { Child = template("UI_COMPONENT_TYPE_TEXT", {}) }
			local config1 = {
				plain = template("UI_COMPONENT_TYPE_TEXT", {}),
				mapped = template("UI_COMPONENT_TYPE_TEXT", {}),
				bound = template("UI_COMPONENT_TYPE_TEXT", { text = prop("StringProp", "binding_path", "item.title") }),
				nested = template("UI_COMPONENT_TYPE_VIEW", {
					child = prop("NestedComponentProp", "literal", { roblox_component = "Child" })
				}),
				list = template("UI_COMPONENT_TYPE_VIEW", {
					children = prop("LazyNestedComponentListProp", "item_list", { items = { { roblox_component = "Child" } } })
				})
			}
			
			local function computedsOfBuilding(p15, p16): number
				-- upvalues: SignalsModule (upval), build (upval), config (copy)
				local Count = 0
				local CreateComputedFunction = SignalsModule.createComputed
				
				function SignalsModule.createComputed(...)
					-- upvalues: Count (ref), CreateComputedFunction (copy)
					Count += 1
					
					return CreateComputedFunction(...)
				end
				
				for _ = 1, p15 do
					build(p16, config)
				end
				SignalsModule.createComputed = CreateComputedFunction
				
				return Count
			end
			
			Callback(build(config1.nested, config).nestedComponentConfigs.child.componentType).toBeDefined()
			Callback(build(config1.list, config).propSignals.children).toBeDefined()
			Callback(build(config1.bound, config):read("text", false)).toBeDefined()
			
			for _, value in list do
				local Entry = config1[value.label]
				local Count = 0
				local CreateComputed = SignalsModule.createComputed
				
				function SignalsModule.createComputed(...)
					-- upvalues: Count (ref), CreateComputed (copy)
					Count += 1
					
					return CreateComputed(...)
				end
				
				build(Entry, config)
				SignalsModule.createComputed = CreateComputed
				local DsOfBuilding: number = computedsOfBuilding(21, Entry)
				local Count1 = 0
				local CreateComputed1 = SignalsModule.createComputed
				
				function SignalsModule.createComputed(...)
					-- upvalues: Count1 (ref), CreateComputed1 (copy)
					Count1 += 1
					
					return CreateComputed1(...)
				end
				
				build(Entry, config)
				SignalsModule.createComputed = CreateComputed1
				local DsOfBuildingRatio = (DsOfBuilding - Count1) / 20
				print(`builder budget {value.label} computeds: measured {DsOfBuildingRatio}, ceiling {value.computeds}`)
				Callback(DsOfBuildingRatio).toBeLessThanOrEqual(value.computeds)
			end
		end
	},
	{
		name = "a bound value change renders nothing, a presence flip renders once, each reading its source within budget",
		run = function(p17, Callback)
			-- upvalues: setup (copy), SignalsModule (copy), config (copy)
			local SetupResult = setup(p17)
			local Count = 0
			local Signal, Signal2 = SignalsModule.createSignal({ data = "first" })
			
			local function counted(p18)
				-- upvalues: Count (ref), Signal (copy)
				Count += 1
				
				return Signal(p18)
			end
			
			local function change(Data)
				-- upvalues: p17 (copy), config (upval), counted (copy), SetupResult (copy), Count (ref), Signal2 (copy)
				local v1 = 0
				
				return p17.measure(config("BenchLeaf", { title = "static" }, { propSignals = { title = counted } }), SetupResult, function()
					-- upvalues: v1 (ref), Count (upval), Signal2 (upval), Data (copy)
					v1 = Count
					Signal2({ data = Data })
				end).update, Count - v1
			end
			
			Signal2({ data = "first" })
			local Second, Second2 = change("second")
			Callback(Second.renders).toBe(0)
			Callback(Second.fibers).toBe(0)
			Callback(Second2).toBeLessThanOrEqual(2)
			Signal2({ data = "first" })
			local ChangeResult, ChangeResult2 = change(nil)
			Callback(ChangeResult.renders).toBe(1)
			Callback(ChangeResult2).toBeLessThanOrEqual(2)
		end
	}
})