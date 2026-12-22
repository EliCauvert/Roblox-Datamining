local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GcProbeModule = require(Parent.Dev.HostDev.TestHelpers.gcProbe)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local SignalsModule = require(Parent.Signals)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local SduiClientBindingBuilderModule = require(SduiBuilder.SduiClientBindingBuilder)
local GetPropBuilderModule = require(SduiBuilder.PropBuilder.getPropBuilder)
local BuildActionPropModule = require(SduiBuilder.PropBuilder.buildActionProp)
local BuildInputsForNestedComponentModule = require(SduiBuilder.PropBuilder.buildInputsForNestedComponent)
local BuildRepeatedPropModule = require(SduiBuilder.PropBuilder.buildRepeatedProp)
local BuildTablePropModule = require(SduiBuilder.PropBuilder.buildTableProp)
local SduiMockUtilitiesModule = require(Parent.Dev.SduiBuilderDev.SduiMockUtilities)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local function prop(Name, p1, Value)
	return {
		descriptor = { name = Name },
		kind = { type = p1, value = Value }
	}
end

local function template(Props, p1)
	local config = { component_type = "UI_COMPONENT_TYPE_TEXT" }
	local P5 = p1 or {}
	for i, value in P5 do
		config[i] = value
	end
	return {
		kind = {
			type = "Synthetic",
			value = { shared = config, props = Props }
		}
	}
end

local function makeBuilderConfig(p2)
	-- upvalues: GetPropBuilderModule (copy), Jest (copy)
	return {
		appPage = "TestPage",
		debugName = "TestComponent",
		getPropBuilder = GetPropBuilderModule,
		getTemplateForRobloxComponent = function(p3)
			-- upvalues: p2 (copy)
			return if p2 then p2[p3] else nil
		end,
		resolveLocalizedLiteral = Jest.fn()
	}
end

local _ = function(p2, p3, p4, p5)
	-- upvalues: SduiClientBindingBuilderModule (copy)
	return SduiClientBindingBuilderModule.buildConfigForComponent(p2, p3, p4, p5, nil, nil, nil, nil, nil)
end

local function countSignals(p2)
	-- upvalues: SignalsModule (copy)
	local config = { computeds = 0, signals = 0, effects = 0 }
	local config1 = {
		computeds = SignalsModule.createComputed,
		signals = SignalsModule.createSignal,
		effects = SignalsModule.createEffect
	}
	
	function SignalsModule.createComputed(...)
		-- upvalues: config (copy), config1 (copy)
		config.computeds += 1
		
		return config1.computeds(...)
	end
	
	function SignalsModule.createSignal(...)
		-- upvalues: config (copy), config1 (copy)
		config.signals += 1
		
		return config1.signals(...)
	end
	
	function SignalsModule.createEffect(...)
		-- upvalues: config (copy), config1 (copy)
		config.effects += 1
		
		return config1.effects(...)
	end
	
	local Success, Result = pcall(p2)
	SignalsModule.createComputed = config1.computeds
	SignalsModule.createSignal = config1.signals
	SignalsModule.createEffect = config1.effects
	
	if not Success then
		error(Result)
	end
	return config
end

local _ = function(Key, p2)
	local P14 = p2 or {}
	
	local function visit(Key)
		-- upvalues: P14 (copy), visit (copy)
		local ValueType = typeof(Key)
		
		if ValueType == "function" then
			P14[Key] = true
			
			return
		end
		if ValueType == "table" and not P14[Key] then
			P14[Key] = true
			
			for i, value in Key do
				visit(i)
				visit(value)
			end
		end
	end
	
	visit(Key)
	
	return P14
end

local function ownedBy(ConfigForComponent, ConfigForComponent1, List)
	local t = {}
	
	local function visit(Key)
		-- upvalues: t (copy), visit (copy)
		local ValueType = typeof(Key)
		
		if ValueType == "function" then
			t[Key] = true
			
			return
		end
		if ValueType == "table" and not t[Key] then
			t[Key] = true
			
			for i, value in Key do
				visit(i)
				visit(value)
			end
		end
	end
	
	visit(ConfigForComponent1)
	local T = t or {}
	
	local function visit1(Key)
		-- upvalues: T (copy), visit1 (copy)
		local ValueType = typeof(Key)
		
		if ValueType == "function" then
			T[Key] = true
			
			return
		end
		if ValueType == "table" and not T[Key] then
			T[Key] = true
			
			for i, value in Key do
				visit1(i)
				visit1(value)
			end
		end
	end
	
	visit1(ConfigForComponent.compiled)
	
	for _, value in List do
		local T1 = t or {}
		
		local function visit2(Key)
			-- upvalues: T1 (copy), visit2 (copy)
			local ValueType = typeof(Key)
			
			if ValueType == "function" then
				T1[Key] = true
				
				return
			end
			if ValueType == "table" and not T1[Key] then
				T1[Key] = true
				
				for i, value in Key do
					visit2(i)
					visit2(value)
				end
			end
		end
		
		visit2(value)
	end
	local t1 = {}
	local t2 = {}
	local t3 = {}
	
	local function visit3(Key)
		-- upvalues: t3 (copy), visit3 (copy)
		local ValueType = typeof(Key)
		
		if ValueType == "function" then
			t3[Key] = true
			
			return
		end
		if ValueType == "table" and not t3[Key] then
			t3[Key] = true
			
			for i, value in Key do
				visit3(i)
				visit3(value)
			end
		end
	end
	
	visit3(ConfigForComponent)
	
	for i in t3 do
		if not t[i] then
			table.insert(if typeof(i) == "table" then t1 else t2, i)
		end
	end
	return t1, t2
end

local Props = {
	tags = prop("StringArrayProp", "literal", { "a", "b" }),
	enabled = prop("BoolProp", "literal", true),
	scale = prop("FloatProp", "literal", 2)
}
DescribeFunction("a compiled template's instances", function()
	-- upvalues: ItFunction (copy), makeBuilderConfig (copy), template (copy), Props (copy), prop (copy), SduiClientBindingBuilderModule (copy), countSignals (copy), ExpectFunction (copy), ownedBy (copy), GetPropBuilderModule (copy), GcProbeModule (copy), Jest (copy), SduiLoggerModule (copy)
	ItFunction("SHOULD give a static node no computed, no closure and no props table of its own", function()
		-- upvalues: makeBuilderConfig (upval), template (upval), Props (upval), prop (upval), SduiClientBindingBuilderModule (upval), countSignals (upval), ExpectFunction (upval), ownedBy (upval)
		local BuilderConfig = makeBuilderConfig()
		local t = {}
		
		local function v44()
			-- upvalues: t (copy)
			return t
		end
		
		local TemplateResult = template(Props, {
			analytics_data = { page = prop("StringProp", "literal", "home") }
		})
		local ConfigForComponent = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v44, BuilderConfig, nil, nil, nil, nil, nil, nil)
		ConfigForComponent = nil
		local ConfigForComponent1 = nil
		local CountSignalsResult = countSignals(function()
			-- upvalues: ConfigForComponent (ref), TemplateResult (copy), v44 (copy), BuilderConfig (copy), SduiClientBindingBuilderModule (upval), ConfigForComponent1 (ref)
			ConfigForComponent = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v44, BuilderConfig, nil, nil, nil, nil, nil, nil)
			ConfigForComponent1 = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v44, BuilderConfig, nil, nil, nil, nil, nil, nil)
		end)
		ExpectFunction(CountSignalsResult.computeds).toBe(0)
		ExpectFunction(CountSignalsResult.signals).toBe(0)
		ExpectFunction(CountSignalsResult.effects).toBe(0)
		ExpectFunction(ConfigForComponent.props).toBe(ConfigForComponent1.props)
		ExpectFunction(ConfigForComponent.props).toBe(ConfigForComponent.compiled.props.literals)
		ExpectFunction(table.isfrozen(ConfigForComponent.props)).toBe(true)
		ExpectFunction(ConfigForComponent.propSignals).toBeNil()
		ExpectFunction(ConfigForComponent.dataBindingSources).toBe(ConfigForComponent1.dataBindingSources)
		local OwnedByResult, OwnedByResult2 = ownedBy(ConfigForComponent, ConfigForComponent1, { BuilderConfig, v44 })
		ExpectFunction(#OwnedByResult2).toBe(0)
		ExpectFunction(#OwnedByResult).toBe(2)
		ExpectFunction(table.find(OwnedByResult, ConfigForComponent)).toBeDefined()
		ExpectFunction(table.find(OwnedByResult, ConfigForComponent.analyticsContext)).toBeDefined()
	end)
	ItFunction("SHOULD read a bound analytics field when the snapshot is taken, with no computed", function()
		-- upvalues: makeBuilderConfig (upval), template (upval), prop (upval), SduiClientBindingBuilderModule (upval), countSignals (upval), ExpectFunction (upval)
		local config = { item = { title = "First" } }
		local ConfigForComponent = SduiClientBindingBuilderModule.buildConfigForComponent(template({ enabled = prop("BoolProp", "literal", true) }, {
			analytics_data = { page = prop("StringProp", "binding_path", "item.title") }
		}), function()
			-- upvalues: config (copy)
			return config
		end, makeBuilderConfig(), nil, nil, nil, nil, nil, nil)
		local AnalyticsDataSnapshot = nil
		local CountSignalsResult = countSignals(function()
			-- upvalues: AnalyticsDataSnapshot (ref), ConfigForComponent (copy)
			AnalyticsDataSnapshot = ConfigForComponent.analyticsContext:getAnalyticsDataSnapshot()
		end)
		ExpectFunction(AnalyticsDataSnapshot.page).toBe("First")
		ExpectFunction(CountSignalsResult.computeds).toBe(0)
		ExpectFunction(CountSignalsResult.effects).toBe(0)
		config.item.title = "Second"
		ExpectFunction(ConfigForComponent.analyticsContext:getAnalyticsDataSnapshot().page).toBe("Second")
	end)
	ItFunction("SHOULD compile a template once per template object, and again for a re-sent one", function()
		-- upvalues: makeBuilderConfig (upval), GetPropBuilderModule (upval), template (upval), Props (upval), SduiClientBindingBuilderModule (upval), ExpectFunction (upval)
		local BuilderConfig = makeBuilderConfig()
		local Count = 0
		
		function BuilderConfig.getPropBuilder(...)
			-- upvalues: Count (ref), GetPropBuilderModule (upval)
			Count += 1
			
			return GetPropBuilderModule(...)
		end
		
		local t = {}
		
		local function v59()
			-- upvalues: t (copy)
			return t
		end
		
		local TemplateResult = template(Props)
		local _ = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v59, BuilderConfig, nil, nil, nil, nil, nil, nil)
		local Count1: number = Count
		ExpectFunction(Count1).toBeGreaterThan(0)
		
		for _ = 1, 5 do
			local _ = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v59, BuilderConfig, nil, nil, nil, nil, nil, nil)
		end
		ExpectFunction(Count).toBe(Count1)
		local _ = SduiClientBindingBuilderModule.buildConfigForComponent(template(Props), v59, BuilderConfig, nil, nil, nil, nil, nil, nil)
		ExpectFunction(Count).toBe(Count1 * 2)
		local _ = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v59, BuilderConfig, nil, nil, nil, nil, nil, nil)
		ExpectFunction(Count).toBe(Count1 * 2)
	end)
	ItFunction("SHOULD make dataBindingSources only for a template with shared.data, and a slice only for a child that reads inputs", function()
		-- upvalues: template (upval), prop (upval), makeBuilderConfig (upval), SduiClientBindingBuilderModule (upval), countSignals (upval), ExpectFunction (upval)
		local BuilderConfig = makeBuilderConfig({
			Plain = template({ enabled = prop("BoolProp", "literal", true) }),
			Reads = template({ label = prop("StringProp", "binding_path", "label") })
		})
		local t = {}
		
		local function v68()
			-- upvalues: t (copy)
			return t
		end
		
		local function parent(Roblox_component)
			-- upvalues: template (upval), prop (upval)
			return (template({
				child = prop("NestedComponentProp", "literal", { roblox_component = Roblox_component })
			}))
		end
		
		local TemplateResult = template({ label = prop("StringProp", "binding_path", "item.title") })
		local TemplateResult1 = template({ label = prop("StringProp", "binding_path", "item.title") }, {
			data = { badge = { content_type = "badge", id_path = "item.id" } }
		})
		local Plain = parent("Plain")
		local Reads = parent("Reads")
		
		local function _(p3)
			-- upvalues: v68 (copy), BuilderConfig (copy), SduiClientBindingBuilderModule (upval), countSignals (upval)
			local _ = SduiClientBindingBuilderModule.buildConfigForComponent(p3, v68, BuilderConfig, nil, nil, nil, nil, nil, nil)
			
			return countSignals(function()
				-- upvalues: p3 (copy), v68 (upval), BuilderConfig (upval), SduiClientBindingBuilderModule (upval)
				local _ = SduiClientBindingBuilderModule.buildConfigForComponent(p3, v68, BuilderConfig, nil, nil, nil, nil, nil, nil)
			end).computeds
		end
		
		local _ = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v68, BuilderConfig, nil, nil, nil, nil, nil, nil)
		ExpectFunction(countSignals(function()
			-- upvalues: TemplateResult (copy), v68 (copy), BuilderConfig (copy), SduiClientBindingBuilderModule (upval)
			local _ = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v68, BuilderConfig, nil, nil, nil, nil, nil, nil)
		end).computeds).toBe(0)
		ExpectFunction(SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v68, BuilderConfig, nil, nil, nil, nil, nil, nil).dataBindingSources).toBe(SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v68, BuilderConfig, nil, nil, nil, nil, nil, nil).dataBindingSources)
		local _ = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult1, v68, BuilderConfig, nil, nil, nil, nil, nil, nil)
		ExpectFunction(countSignals(function()
			-- upvalues: TemplateResult1 (copy), v68 (copy), BuilderConfig (copy), SduiClientBindingBuilderModule (upval)
			local _ = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult1, v68, BuilderConfig, nil, nil, nil, nil, nil, nil)
		end).computeds).toBe(1)
		local _ = SduiClientBindingBuilderModule.buildConfigForComponent(Plain, v68, BuilderConfig, nil, nil, nil, nil, nil, nil)
		ExpectFunction(countSignals(function()
			-- upvalues: Plain (copy), v68 (copy), BuilderConfig (copy), SduiClientBindingBuilderModule (upval)
			local _ = SduiClientBindingBuilderModule.buildConfigForComponent(Plain, v68, BuilderConfig, nil, nil, nil, nil, nil, nil)
		end).computeds).toBe(0)
		local _ = SduiClientBindingBuilderModule.buildConfigForComponent(Reads, v68, BuilderConfig, nil, nil, nil, nil, nil, nil)
		ExpectFunction(countSignals(function()
			-- upvalues: Reads (copy), v68 (copy), BuilderConfig (copy), SduiClientBindingBuilderModule (upval)
			local _ = SduiClientBindingBuilderModule.buildConfigForComponent(Reads, v68, BuilderConfig, nil, nil, nil, nil, nil, nil)
		end).computeds).toBe(1)
	end)
	ItFunction("SHOULD release the compiled template with its template", function()
		-- upvalues: makeBuilderConfig (upval), template (upval), prop (upval), Props (upval), SduiClientBindingBuilderModule (upval), GcProbeModule (upval), ExpectFunction (upval)
		local BuilderConfig = makeBuilderConfig({
			Plain = template({ enabled = prop("BoolProp", "literal", true) })
		})
		local t = {}
		
		local function v83()
			-- upvalues: t (copy)
			return t
		end
		
		local v1, v2 = (function()
			-- upvalues: Props (upval), prop (upval), template (upval), v83 (copy), BuilderConfig (copy), SduiClientBindingBuilderModule (upval), GcProbeModule (upval)
			local Copy = table.clone(Props)
			Copy.label = prop("StringProp", "binding_path", "item.title")
			Copy.child = prop("NestedComponentProp", "literal", { roblox_component = "Plain" })
			local TemplateResult = template(Copy)
			
			return GcProbeModule.watch(TemplateResult), GcProbeModule.watch(SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v83, BuilderConfig, nil, nil, nil, nil, nil, nil).compiled)
		end)()
		v1.waitUntilCollected()
		v2.waitUntilCollected()
		ExpectFunction(v1.isAlive()).toBe(false)
		ExpectFunction(v2.isAlive()).toBe(false)
	end)
	ItFunction("SHOULD report an unresolvable component type once per instance", function()
		-- upvalues: Jest (upval), SduiLoggerModule (upval), template (upval), makeBuilderConfig (upval), prop (upval), SduiClientBindingBuilderModule (upval), ExpectFunction (upval)
		local MockImplementationResult = Jest.spyOn(SduiLoggerModule, "reportError").mockImplementation(function() end)
		local BuilderConfig = makeBuilderConfig({
			Unmapped = template({}, { component_type = "UI_COMPONENT_TYPE_NOT_A_TYPE" })
		})
		local TemplateResult = template({
			child = prop("NestedComponentProp", "literal", { roblox_component = "Unmapped" })
		})
		local t = {}
		
		local function v92()
			-- upvalues: t (copy)
			return t
		end
		
		local _ = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v92, BuilderConfig, nil, nil, nil, nil, nil, nil)
		local _ = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v92, BuilderConfig, nil, nil, nil, nil, nil, nil)
		local Count = 0
		
		for _, call in MockImplementationResult.mock.calls do
			if string.find(call[2].message, "Could not determine ui component type", 1, true) then
				Count += 1
			end
		end
		MockImplementationResult.mockRestore()
		ExpectFunction(Count).toBe(2)
	end)
	ItFunction("SHOULD keep the template id an instance was built with after its RCT is re-mapped", function()
		-- upvalues: makeBuilderConfig (upval), template (upval), prop (upval), SduiClientBindingBuilderModule (upval), ExpectFunction (upval)
		local config = { Child = "first-id" }
		local BuilderConfig = makeBuilderConfig({
			Child = template({ enabled = prop("BoolProp", "literal", true) })
		})
		
		function BuilderConfig.getTemplateIdForRCT(p3)
			-- upvalues: config (copy)
			return config[p3]
		end
		
		local t = {}
		config.Child = "second-id"
		ExpectFunction(SduiClientBindingBuilderModule.buildConfigForComponent(template({
			child = prop("NestedComponentProp", "literal", { roblox_component = "Child" })
		}), function()
			-- upvalues: t (copy)
			return t
		end, BuilderConfig, nil, nil, nil, nil, nil, nil).nestedComponentConfigs.child.errorContext.templateId).toBe("first-id")
	end)
end)
DescribeFunction("the per-prop and per-config budget against lua-apps", function()
	-- upvalues: ItFunction (copy), makeBuilderConfig (copy), template (copy), prop (copy), SduiClientBindingBuilderModule (copy), countSignals (copy), ExpectFunction (copy), ownedBy (copy), SduiMockUtilitiesModule (copy), BuildActionPropModule (copy), BuildInputsForNestedComponentModule (copy), BuildRepeatedPropModule (copy), BuildTablePropModule (copy)
	ItFunction("SHOULD create no more computeds and tables per config than lua-apps does for a bound template", function()
		-- upvalues: makeBuilderConfig (upval), template (upval), prop (upval), SduiClientBindingBuilderModule (upval), countSignals (upval), ExpectFunction (upval), ownedBy (upval)
		local BuilderConfig = makeBuilderConfig({
			Plain = template({ enabled = prop("BoolProp", "literal", true) })
		})
		local t = {}
		
		local function v101()
			-- upvalues: t (copy)
			return t
		end
		
		local TemplateResult = template({ label = prop("StringProp", "binding_path", "item.title") })
		local TemplateResult1 = template({
			child = prop("NestedComponentProp", "literal", { roblox_component = "Plain" })
		})
		
		local function _(p3)
			-- upvalues: v101 (copy), BuilderConfig (copy), SduiClientBindingBuilderModule (upval), countSignals (upval)
			local _ = SduiClientBindingBuilderModule.buildConfigForComponent(p3, v101, BuilderConfig, nil, nil, nil, nil, nil, nil)
			
			return countSignals(function()
				-- upvalues: p3 (copy), v101 (upval), BuilderConfig (upval), SduiClientBindingBuilderModule (upval)
				local _ = SduiClientBindingBuilderModule.buildConfigForComponent(p3, v101, BuilderConfig, nil, nil, nil, nil, nil, nil)
			end).computeds
		end
		
		local _ = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v101, BuilderConfig, nil, nil, nil, nil, nil, nil)
		ExpectFunction(countSignals(function()
			-- upvalues: TemplateResult (copy), v101 (copy), BuilderConfig (copy), SduiClientBindingBuilderModule (upval)
			local _ = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v101, BuilderConfig, nil, nil, nil, nil, nil, nil)
		end).computeds).toBeLessThanOrEqual(2)
		local _ = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult1, v101, BuilderConfig, nil, nil, nil, nil, nil, nil)
		ExpectFunction(countSignals(function()
			-- upvalues: TemplateResult1 (copy), v101 (copy), BuilderConfig (copy), SduiClientBindingBuilderModule (upval)
			local _ = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult1, v101, BuilderConfig, nil, nil, nil, nil, nil, nil)
		end).computeds).toBeLessThanOrEqual(1)
		local _ = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v101, BuilderConfig, nil, nil, nil, nil, nil, nil)
		ExpectFunction(#ownedBy(SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v101, BuilderConfig, nil, nil, nil, nil, nil, nil), SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult, v101, BuilderConfig, nil, nil, nil, nil, nil, nil), { BuilderConfig, v101 }) - 2).toBeLessThanOrEqual(2)
	end)
	ItFunction("SHOULD create no computed for a conditional action, a format input, a repeated prop or a table prop", function()
		-- upvalues: makeBuilderConfig (upval), SduiMockUtilitiesModule (upval), countSignals (upval), BuildActionPropModule (upval), ExpectFunction (upval), BuildInputsForNestedComponentModule (upval), BuildRepeatedPropModule (upval), BuildTablePropModule (upval)
		local BuilderConfig = makeBuilderConfig()
		local config = { item = { title = "T" } }
		
		local function v112()
			-- upvalues: config (copy)
			return config
		end
		
		local t = {}
		
		local function v114()
			-- upvalues: t (copy)
			return t
		end
		
		local ActionProp = SduiMockUtilitiesModule.createMockConditionalPropValue({
			SduiMockUtilitiesModule.createMockIsNullConditionOption("nothing", {
				type = "value",
				value = {
					kind = {
						value = { action_type = "ACTION_TYPE_OPEN_GAME_DETAILS" }
					}
				}
			})
		}, "ActionProp")
		local v1 = nil
		local CountSignalsResult = countSignals(function()
			-- upvalues: BuildActionPropModule (upval), ActionProp (copy), v114 (copy), v112 (copy), BuilderConfig (copy), v1 (ref)
			v1 = BuildActionPropModule(ActionProp.kind.type, ActionProp.kind.value, v114, v112, BuilderConfig)(false)
		end)
		ExpectFunction((typeof(v1.data))).toBe("function")
		ExpectFunction(CountSignalsResult.computeds).toBeLessThanOrEqual(1)
		local t4 = {}
		ExpectFunction(countSignals(function()
			-- upvalues: BuildInputsForNestedComponentModule (upval), v112 (copy), v114 (copy), t4 (copy), BuilderConfig (copy)
			BuildInputsForNestedComponentModule(v112, {
				text = {
					kind = {
						type = "format",
						value = {
							str = "{x}",
							args = {
								x = { kind = { type = "binding_path", value = "item.title" } }
							}
						}
					}
				}
			}, v114, false, t4, BuilderConfig)
		end).computeds).toBeLessThanOrEqual(1)
		ExpectFunction(countSignals(function()
			-- upvalues: BuildRepeatedPropModule (upval), v112 (copy), v114 (copy), BuilderConfig (copy)
			BuildRepeatedPropModule("array_map", {
				kind = {
					type = "literal",
					value = { items = { { media_asset_id = "111" } } }
				},
				item_hydration_specs = {},
				field_map = {
					image_id = {
						kind = { type = "literal", value = "rbxasset://static_image" },
						descriptor = { name = "ImageStringProp", fullName = "ImageStringProp" }
					}
				}
			}, v112, v114, BuilderConfig)(false)
		end).computeds).toBeLessThanOrEqual(1)
		ExpectFunction(countSignals(function()
			-- upvalues: BuildTablePropModule (upval), v112 (copy), v114 (copy), BuilderConfig (copy)
			BuildTablePropModule("literal", {
				title = {
					kind = { type = "literal", value = "Test Title" },
					descriptor = { name = "StringProp", fullName = "StringProp" }
				}
			}, v112, v114, BuilderConfig)(false)
		end).computeds).toBeLessThanOrEqual(1)
	end)
end)