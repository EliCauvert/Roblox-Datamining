local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local SignalsModule = require(Parent.Signals)
local GetStoreModule = require(Parent.DesignTokens.getStore)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local config = {
	appPage = "TestPage",
	debugName = "TestComponent",
	getPropBuilder = function(p1)
		-- upvalues: SignalsModule (copy)
		return if p1 == "PropSignal" then function(_, p2, _, _, _, _)
			-- upvalues: SignalsModule (upval)
			return SignalsModule.createSignal(p2), "PropSignal"
		end elseif p1 == "DoError" then function(_, _, _, _, _, _)
			error("This is an error")
			
			return nil, "Failed"
		end elseif p1 == "NestedComponent" then function(_, p2, _, _, _, _)
			return p2, "NestedComponentConfig"
		end elseif p1 == "NestedComponentList" then function(_, Data, _, _, _, _)
			return function()
				-- upvalues: Data (copy)
				return { data = Data }
			end, "NestedComponentConfigListPropSignal"
		end else function(_, p2, _, _, _, _)
			return p2, "Literal"
		end
	end,
	getTemplateForRobloxComponent = Jest.fn()
}
local config1 = { reportError = Jest.fn() }
Jest.mock(SduiBuilder.SduiLogger, function()
	-- upvalues: config1 (copy)
	return config1
end)
local SduiClientBindingBuilderModule = require(script.Parent.SduiClientBindingBuilder)
local GetPropBuilderModule = require(SduiBuilder.PropBuilder.getPropBuilder)
local Tbl = {
	appPage = "TestPage",
	debugName = "TestComponent",
	getPropBuilder = GetPropBuilderModule,
	getTemplateForRobloxComponent = Jest.fn(),
	resolveLocalizedLiteral = Jest.fn()
}

local function literalString(Value)
	return {
		kind = { type = "literal", value = Value },
		descriptor = { name = "StringProp", fullName = "StringProp" }
	}
end

local function bindingString(Value)
	return {
		kind = { type = "binding_path", value = Value },
		descriptor = { name = "StringProp", fullName = "StringProp" }
	}
end

AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.clearAllMocks()
end)
DescribeFunction("buildProp", function()
	-- upvalues: ItFunction (copy), SduiClientBindingBuilderModule (copy), config (copy), ExpectFunction (copy), Jest (copy)
	ItFunction("SHOULD call prop builder with correct parameters", function()
		-- upvalues: SduiClientBindingBuilderModule (upval), config (upval), ExpectFunction (upval)
		local t = {}
		local config1 = { testKey = "testValue" }
		ExpectFunction((SduiClientBindingBuilderModule.buildProp({
			descriptor = { name = "StringProp", fullName = "test.StringProp" },
			kind = { type = "literal", value = "test value" }
		}, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: config1 (copy)
			return config1
		end, config, { test = "context" }))).toBe("test value")
	end)
	ItFunction("SHOULD error when propDefinitionType is nil", function()
		-- upvalues: ExpectFunction (upval), SduiClientBindingBuilderModule (upval), config (upval)
		local config1 = { kind = nil, descriptor = { name = "StringProp" } }
		ExpectFunction(function()
			-- upvalues: SduiClientBindingBuilderModule (upval), config1 (copy), config (upval)
			local t = {}
			local t1 = {}
			SduiClientBindingBuilderModule.buildProp(config1, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, config)
		end).toThrow("No propDefinitionType provided")
	end)
	ItFunction("SHOULD unwrap oneof_prop and recursively process inner value", function()
		-- upvalues: SduiClientBindingBuilderModule (upval), config (upval), ExpectFunction (upval)
		local t = {}
		local t1 = {}
		ExpectFunction((SduiClientBindingBuilderModule.buildProp({
			descriptor = { name = "OuterWrapper", fullName = "test.OuterWrapper" },
			kind = { type = "literal", value = "ignored" },
			oneof_prop = {
				value = {
					descriptor = { name = "StringProp", fullName = "test.StringProp" },
					kind = { type = "literal", value = "inner value from oneof" }
				}
			}
		}, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config, nil))).toBe("inner value from oneof")
	end)
	ItFunction("SHOULD use an ExperimentalProp prop_builder when enabled", function()
		-- upvalues: Jest (upval), SduiClientBindingBuilderModule (upval), ExpectFunction (upval)
		local v1 = nil
		local v2 = nil
		local t = {}
		local t1 = {}
		local Prop = SduiClientBindingBuilderModule.buildProp({
			prop_builder = "ColumnWidthsProp",
			descriptor = { name = "ExperimentalProp" },
			oneof_prop = {
				value = {
					descriptor = { name = "StructProp" },
					kind = { type = "literal", value = { 100, 200 } }
				}
			}
		}, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, {
			appPage = "TestPage",
			debugName = "TestComponent",
			getTemplateForRobloxComponent = Jest.fn(),
			getPropBuilder = function(p1, p2)
				-- upvalues: v1 (ref), v2 (ref)
				v1 = p1
				v2 = p2
				
				return function(_, p3)
					return p3, "Literal"
				end
			end
		})
		ExpectFunction(v1).toBe("ColumnWidthsProp")
		ExpectFunction(v2).toBe(true)
		ExpectFunction(Prop).toEqual({ 100, 200 })
	end)
end)
DescribeFunction("buildPropTable", function()
	-- upvalues: ItFunction (copy), SduiClientBindingBuilderModule (copy), config (copy), ExpectFunction (copy), config1 (copy)
	ItFunction("SHOULD handle prop build errors gracefully", function()
		-- upvalues: SduiClientBindingBuilderModule (upval), config (upval), ExpectFunction (upval), config1 (upval)
		local t = {}
		local t1 = {}
		local PropTable = SduiClientBindingBuilderModule.buildPropTable({
			failingProp = {
				descriptor = { name = "DoError" },
				kind = { type = "literal", value = "test" }
			},
			successProp = {
				descriptor = { name = "BoolProp" },
				kind = { type = "literal", value = true }
			}
		}, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config)
		ExpectFunction(PropTable.failingProp).toBeNil()
		ExpectFunction(PropTable.successProp).toBe(true)
		ExpectFunction(config1.reportError).toHaveBeenCalledTimes(1)
	end)
	ItFunction("SHOULD map prop names using ProtoVariableMapper", function()
		-- upvalues: SduiClientBindingBuilderModule (upval), config (upval), ExpectFunction (upval)
		local t = {}
		local t1 = {}
		ExpectFunction(SduiClientBindingBuilderModule.buildPropTable({
			proto_name = {
				descriptor = { name = "StringProp" },
				kind = { type = "literal", value = "test" }
			}
		}, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config).protoName).toBe("test")
	end)
end)
DescribeFunction("a registration's prop-builder override", function()
	-- upvalues: GetPropBuilderModule (copy), Jest (copy), SduiClientBindingBuilderModule (copy), ItFunction (copy), ExpectFunction (copy), SduiBuilder (copy)
	local function stringProp(Value)
		return {
			descriptor = { name = "StringProp" },
			kind = { type = "literal", value = Value }
		}
	end
	
	local function configFor(CurrentComponentType)
		-- upvalues: GetPropBuilderModule (upval), Jest (upval)
		return {
			appPage = "TestPage",
			debugName = "TestComponent",
			getPropBuilder = GetPropBuilderModule,
			getPropBuilderOverride = function(p1, p2)
				return if p1 == "Text" and p2 == "textTruncate" then "TextTruncateProp" else nil
			end,
			currentComponentType = CurrentComponentType,
			getTemplateForRobloxComponent = Jest.fn()
		}
	end
	
	local function build(p1, CurrentComponentType)
		-- upvalues: SduiClientBindingBuilderModule (upval), stringProp (copy), configFor (copy)
		local t = {}
		local t1 = {}
		
		return SduiClientBindingBuilderModule.buildPropTable({ textTruncate = stringProp(p1) }, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, (configFor(CurrentComponentType))).textTruncate
	end
	
	ItFunction("SHOULD build a bare name and an upper-snake literal to the engine enum", function()
		-- upvalues: ExpectFunction (upval), build (copy)
		ExpectFunction((build("AtEnd", "Text"))).toBe(Enum.TextTruncate.AtEnd)
		ExpectFunction((build("TEXT_TRUNCATE_AT_END", "Text"))).toBe(Enum.TextTruncate.AtEnd)
	end)
	ItFunction("SHOULD leave a component with no override on the descriptor's builder", function()
		-- upvalues: ExpectFunction (upval), build (copy)
		ExpectFunction((build("TEXT_TRUNCATE_AT_END", "Other"))).toBe("TEXT_TRUNCATE_AT_END")
	end)
	ItFunction("SHOULD let a template's named builder win over the override", function()
		-- upvalues: SduiClientBindingBuilderModule (upval), stringProp (copy), configFor (copy), ExpectFunction (upval)
		local t = {}
		local t1 = {}
		ExpectFunction((SduiClientBindingBuilderModule.buildProp(stringProp("TEXT_TRUNCATE_AT_END"), function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, configFor("Text"), nil, "StringProp", "textTruncate"))).toBe("TEXT_TRUNCATE_AT_END")
	end)
	ItFunction("SHOULD read the registry's override", function()
		-- upvalues: SduiBuilder (upval), ExpectFunction (upval)
		require(SduiBuilder.getSduiComponentRegistry)().register("UI_COMPONENT_TYPE_TEST_OVERRIDE", { propBuilders = { textTruncate = "TextTruncateProp" } })
		local GetPropBuilderOverrideFunction = require(SduiBuilder.createBuilderConfig)({
			appPage = "Home",
			debugName = "override",
			getTemplateForRobloxComponent = function()
				return nil
			end,
			resolveTranslation = function()
				return nil
			end
		}).getPropBuilderOverride
		ExpectFunction(GetPropBuilderOverrideFunction("UI_COMPONENT_TYPE_TEST_OVERRIDE", "textTruncate")).toBe("TextTruncateProp")
		ExpectFunction(GetPropBuilderOverrideFunction("UI_COMPONENT_TYPE_TEST_OVERRIDE", "other")).toBeNil()
	end)
end)
DescribeFunction("buildConfigForComponent", function()
	-- upvalues: ItFunction (copy), config1 (copy), Tbl (copy), SduiClientBindingBuilderModule (copy), ExpectFunction (copy), config (copy)
	local function template(Props, p1)
		return {
			kind = {
				type = "game_tile",
				value = {
					shared = { component_type = p1 or "UI_COMPONENT_TYPE_GAME_TILE" },
					props = Props
				}
			}
		}
	end
	
	local function prop(Name, p1, Value)
		return {
			descriptor = { name = Name },
			kind = { type = p1, value = Value }
		}
	end
	
	ItFunction("SHOULD retain nested and deferred ancestry across sibling and later root builds", function()
		-- upvalues: config1 (upval), template (copy), prop (copy), Tbl (upval), SduiClientBindingBuilderModule (upval), ExpectFunction (upval)
		config1.reportError.mockClear()
		local TemplateResult = template({
			title = prop("StringProp", "unknown", "bad"),
			body = prop("NestedComponentProp", "literal", { inline_component = template() })
		})
		local TemplateResult1 = template({
			header = prop("NestedComponentProp", "literal", { inline_component = template() }),
			items = prop("LazyNestedComponentListProp", "component_list", {
				defer_item_build = true,
				source = {
					type = "literal",
					value = {
						items = {
							{ roblox_component = "Tile", identifier = "first" },
							{ roblox_component = "Tile", identifier = "second" }
						}
					}
				}
			})
		})
		local TemplateResult2 = template({
			carousel = prop("NestedComponentProp", "literal", { roblox_component = "ContinuePlayingCarousel" }),
			sibling = prop("NestedComponentProp", "literal", { roblox_component = "Sibling" })
		})
		local config = {
			ContinuePlayingCarousel = TemplateResult1,
			Tile = TemplateResult,
			Sibling = template()
		}
		local Copy = table.clone(Tbl)
		
		function Copy.getTemplateIdForRCT(p1): string
			return `{p1}-id`
		end
		
		Copy.appPage = "Home"
		
		function Copy.getTemplateForRobloxComponent(p1)
			-- upvalues: config (copy)
			return config[p1]
		end
		
		local t = {}
		local Feed = SduiClientBindingBuilderModule.buildConfigForComponent(TemplateResult2, function()
			-- upvalues: t (copy)
			return t
		end, Copy, nil, nil, nil, nil, "Feed")
		local NestedComponentConfigs = Feed.nestedComponentConfigs
		assert(NestedComponentConfigs, "Expected nested component configs")
		local Carousel = NestedComponentConfigs.carousel
		local NestedComponentConfigs1 = Carousel.nestedComponentConfigs
		assert(NestedComponentConfigs1, "Expected carousel child configs")
		local Header = NestedComponentConfigs1.header
		assert(Feed.errorContext, "Expected root error context")
		assert(Carousel.errorContext, "Expected carousel error context")
		assert(Header.errorContext, "Expected header error context")
		assert(NestedComponentConfigs.sibling.errorContext, "Expected sibling error context")
		ExpectFunction(Carousel.errorContext).never.toBe(Feed.errorContext)
		ExpectFunction(Feed.errorContext.fullName).toBe("Home.Feed")
		ExpectFunction(Carousel.errorContext.fullName).toBe("Home.Feed.ContinuePlayingCarousel")
		ExpectFunction(Header.errorContext.fullName).toBe("Home.Feed.ContinuePlayingCarousel.GameTile")
		ExpectFunction(Header.errorContext.rctPath).toBe("Feed.ContinuePlayingCarousel")
		ExpectFunction(Feed.errorContext.templateId).toBe("Feed-id")
		ExpectFunction(Carousel.errorContext.templateId).toBe("ContinuePlayingCarousel-id")
		ExpectFunction(Header.errorContext.templateId).toBe("ContinuePlayingCarousel-id")
		ExpectFunction(NestedComponentConfigs.sibling.errorContext.templateId).toBe("Sibling-id")
		ExpectFunction(NestedComponentConfigs.sibling.errorContext.fullName).toBe("Home.Feed.Sibling")
		ExpectFunction(Copy.errorContext).toBeNil()
		ExpectFunction(TemplateResult2.kind.value.fullName).toBeNil()
		local PropSignals = Carousel.propSignals
		assert(PropSignals, "Expected component prop signals")
		local Data = PropSignals.items(false).data
		local Entry = Data[1]
		ExpectFunction((rawget(Entry, "__processed"))).toBeNil()
		ExpectFunction((rawget(Data[2], "__processed"))).toBeNil()
		local t1 = {}
		SduiClientBindingBuilderModule.buildConfigForComponent(template(), function()
			-- upvalues: t1 (copy)
			return t1
		end, Copy, nil, nil, nil, nil, "AnotherRoot")
		ExpectFunction(Entry.componentType).toBe("GameTile")
		ExpectFunction(Entry.errorContext.fullName).toBe("Home.Feed.ContinuePlayingCarousel.Tile[first]")
		ExpectFunction(Entry.nestedComponentConfigs.body.errorContext.fullName).toBe("Home.Feed.ContinuePlayingCarousel.Tile[first].GameTile")
		ExpectFunction(Entry.errorContext.rctPath).toBe("Feed.ContinuePlayingCarousel.Tile")
		ExpectFunction(Entry.errorContext.templateId).toBe("Tile-id")
		ExpectFunction(Entry.nestedComponentConfigs.body.errorContext.templateId).toBe("Tile-id")
		local CallEntry = config1.reportError.mock.calls[1][2]
		ExpectFunction(CallEntry.fullName).toBe("Home.Feed.ContinuePlayingCarousel.Tile[first]")
		ExpectFunction(CallEntry.fullName).toBe(Entry.errorContext.fullName)
		ExpectFunction(CallEntry.rctPath).toBe(Entry.errorContext.rctPath)
		ExpectFunction(CallEntry.templateId).toBe("Tile-id")
		ExpectFunction(CallEntry.name).toBe("TestComponent")
		ExpectFunction(Data[2].errorContext.fullName).toBe("Home.Feed.ContinuePlayingCarousel.Tile[second]")
		ExpectFunction(Data[2].errorContext.rctPath).toBe(Entry.errorContext.rctPath)
		ExpectFunction(config1.reportError.mock.calls[2][2].fullName).toBe(Data[2].errorContext.fullName)
	end)
	ItFunction("SHOULD record the selected RCT for each reactive list mode", function()
		-- upvalues: Tbl (upval), template (copy), SduiClientBindingBuilderModule (upval), prop (copy), ExpectFunction (upval)
		local Copy = table.clone(Tbl)
		
		function Copy.getTemplateIdForRCT(p1): string
			return `{p1}-id`
		end
		
		function Copy.getTemplateForRobloxComponent(p1)
			-- upvalues: template (upval)
			return if p1 == "Missing" then nil else template()
		end
		
		local Items = {
			{ roblox_component = "Literal" },
			{ inline_component = template() }
		}
		local config = {
			rows = {
				{ roblox_component = "Override", identifier = "row-1" },
				{ roblox_component = "Missing", identifier = "" },
				{ identifier = "inline-row", inline_component = template() }
			},
			entries = {
				a = { roblox_component = "Ordered" },
				b = { roblox_component = "Ordered" }
			}
		}
		local PropSignals = SduiClientBindingBuilderModule.buildConfigForComponent(template({
			array = prop("LazyNestedComponentListProp", "array_map", { roblox_component = "Default", binding_path = "rows" }),
			literal = prop("LazyNestedComponentListProp", "item_list", { items = Items }),
			ordered = prop("LazyNestedComponentListProp", "ordered_template_data", {
				entry_map_path = "entries",
				entry_order = {
					kind = { type = "literal", value = { items = { "a", "b" } } }
				},
				template_data_map = {
					a = { roblox_component = "Default" },
					b = { roblox_component = "Default" }
				}
			})
		}), function()
			-- upvalues: config (copy)
			return config
		end, Copy, nil, nil, nil, nil, "Feed").propSignals
		assert(PropSignals, "Expected component prop signals")
		local Data = PropSignals.array(false).data
		ExpectFunction(Data[1].errorContext.rctPath).toBe("Feed.Override")
		ExpectFunction(Data[2].errorContext.rctPath).toBe("Feed.Default")
		ExpectFunction(Data[3].errorContext.rctPath).toBe("Feed")
		ExpectFunction(Data[1].errorContext.fullName).toBe("TestPage.Feed.Override[row-1]")
		ExpectFunction(Data[2].errorContext.fullName).toBe("TestPage.Feed.Default")
		ExpectFunction(Data[3].errorContext.fullName).toBe("TestPage.Feed.GameTile[inline-row]")
		ExpectFunction(Data[1].errorContext.templateId).toBe("Override-id")
		ExpectFunction(Data[2].errorContext.templateId).toBe("Default-id")
		ExpectFunction(Data[3].errorContext.templateId).toBe("Feed-id")
		local Data1 = PropSignals.literal(false).data
		ExpectFunction(Data1[1].errorContext.rctPath).toBe("Feed.Literal")
		ExpectFunction(Data1[2].errorContext.rctPath).toBe("Feed")
		ExpectFunction(Data1[1].errorContext.templateId).toBe("Literal-id")
		ExpectFunction(Data1[2].errorContext.templateId).toBe("Feed-id")
		local Data2 = PropSignals.ordered(false).data
		ExpectFunction(Data2[1].errorContext.rctPath).toBe("Feed.Ordered")
		ExpectFunction(Data2[2].errorContext.rctPath).toBe("Feed.Ordered")
		ExpectFunction(Data2[1].errorContext.fullName).toBe("TestPage.Feed.Ordered[a]")
		ExpectFunction(Data2[2].errorContext.fullName).toBe("TestPage.Feed.Ordered[b]")
		ExpectFunction(Data2[1].errorContext.templateId).toBe("Ordered-id")
	end)
	ItFunction("SHOULD build complete component config", function()
		-- upvalues: SduiClientBindingBuilderModule (upval), config (upval), ExpectFunction (upval)
		local t = {}
		local ConfigForComponent = SduiClientBindingBuilderModule.buildConfigForComponent({
			kind = {
				type = "test_type",
				value = {
					shared = {
						component_type = "UI_COMPONENT_TYPE_GAME_TILE",
						data = {}
					},
					props = {
						testProp = {
							descriptor = { name = "StringProp" },
							kind = { type = "literal", value = "test" }
						}
					}
				}
			}
		}, function()
			-- upvalues: t (copy)
			return t
		end, config)
		ExpectFunction(ConfigForComponent.__isClientBinding).toBe(true)
		ExpectFunction(ConfigForComponent.__processed).toBe(true)
		ExpectFunction(ConfigForComponent.componentType).toBe("GameTile")
		ExpectFunction(ConfigForComponent.props).toBeDefined()
		
		if ConfigForComponent.props then
			ExpectFunction(ConfigForComponent.props.testProp).toBe("test")
		end
		ExpectFunction(ConfigForComponent.analyticsContext).toBeDefined()
	end)
	ItFunction("SHOULD report FailedToBuildBindingSources and empty the sources for a content type the app treats as unknown", function()
		-- upvalues: config1 (upval), template (copy), SduiClientBindingBuilderModule (upval), config (upval), ExpectFunction (upval)
		config1.reportError.mockClear()
		local UICOMPONENTTYPEGAMETILE = template(nil, "UI_COMPONENT_TYPE_GAME_TILE")
		UICOMPONENTTYPEGAMETILE.kind.value.shared.data = { { content_type = "HYDRATION_CONTENT_TYPE_MOMENT" } }
		local t = {}
		ExpectFunction(SduiClientBindingBuilderModule.buildConfigForComponent(UICOMPONENTTYPEGAMETILE, function()
			-- upvalues: t (copy)
			return t
		end, config).dataBindingSources()).toEqual({})
		ExpectFunction(config1.reportError).toHaveBeenCalledTimes(1)
		local Call = config1.reportError.mock.calls[1]
		ExpectFunction(Call[1]).toBe("FailedToBuildBindingSources")
		ExpectFunction(Call[2].componentType).toBe("GameTile")
		ExpectFunction(Call[2].name).toBe(config.debugName)
		ExpectFunction(Call[2].message).toContain("Unsupported contentType HYDRATION_CONTENT_TYPE_MOMENT")
	end)
	ItFunction("SHOULD error when component_type is missing", function()
		-- upvalues: ExpectFunction (upval), SduiClientBindingBuilderModule (upval), config (upval)
		local config1 = { kind = { type = "test_type", value = { shared = {} } } }
		ExpectFunction(function()
			-- upvalues: SduiClientBindingBuilderModule (upval), config1 (copy), config (upval)
			local t = {}
			SduiClientBindingBuilderModule.buildConfigForComponent(config1, function()
				-- upvalues: t (copy)
				return t
			end, config)
		end).toThrow("Could not determine ui component type")
	end)
end)
DescribeFunction("descriptor-less container dispatch", function()
	-- upvalues: DescribeFunction (copy), ItFunction (copy), literalString (copy), SduiClientBindingBuilderModule (copy), Tbl (copy), ExpectFunction (copy), SignalsModule (copy), bindingString (copy)
	DescribeFunction("buildProp dispatch", function()
		-- upvalues: ItFunction (upval), literalString (upval), SduiClientBindingBuilderModule (upval), Tbl (upval), ExpectFunction (upval)
		ItFunction("SHOULD parse a map-shaped descriptor-less prop through buildContainerProp", function()
			-- upvalues: literalString (upval), SduiClientBindingBuilderModule (upval), Tbl (upval), ExpectFunction (upval)
			local t = {}
			local t1 = {}
			local Prop, Prop2 = SduiClientBindingBuilderModule.buildProp({
				confirm = literalString("PrimaryAction"),
				cancel = literalString("DismissAction")
			}, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, Tbl)
			ExpectFunction(Prop2).toBe("PropSignal")
			ExpectFunction((typeof(Prop))).toBe("function")
			local PropResult = Prop(false)
			ExpectFunction(PropResult.data.confirm).toBe("PrimaryAction")
			ExpectFunction(PropResult.data.cancel).toBe("DismissAction")
		end)
	end)
	DescribeFunction("buildProp reactivity", function()
		-- upvalues: ItFunction (upval), SignalsModule (upval), bindingString (upval), SduiClientBindingBuilderModule (upval), Tbl (upval), ExpectFunction (upval)
		ItFunction("SHOULD update PropSignal when inputData changes (map shape)", function()
			-- upvalues: SignalsModule (upval), bindingString (upval), SduiClientBindingBuilderModule (upval), Tbl (upval), ExpectFunction (upval)
			local Signal, Signal2 = SignalsModule.createSignal({ greeting = "Hello" })
			local t = {}
			local Prop = SduiClientBindingBuilderModule.buildProp({ title = bindingString("greeting") }, function()
				-- upvalues: t (copy)
				return t
			end, Signal, Tbl)
			ExpectFunction(Prop(false).data.title).toBe("Hello")
			Signal2({ greeting = "World" })
			ExpectFunction(Prop(false).data.title).toBe("World")
		end)
	end)
end)
DescribeFunction("compiled template", function()
	-- upvalues: ItFunction (copy), config1 (copy), SduiClientBindingBuilderModule (copy), Tbl (copy), ExpectFunction (copy), bindingString (copy), literalString (copy), GetStoreModule (copy)
	ItFunction("SHOULD compile a template once for every instance and re-report its compile failures per instance", function()
		-- upvalues: config1 (upval), SduiClientBindingBuilderModule (upval), Tbl (upval), ExpectFunction (upval)
		local config = {
			kind = {
				type = "game_tile",
				value = {
					shared = { component_type = "UI_COMPONENT_TYPE_GAME_TILE" },
					props = {
						tags = {
							descriptor = { name = "StringArrayProp" },
							kind = { type = "literal", value = { "a", "b" } }
						},
						enabled = {
							descriptor = { name = "BoolProp" },
							kind = { type = "binding_path", value = "item.isOn" }
						},
						tint = {
							descriptor = { name = "Color3Prop" },
							kind = { type = "literal", value = 42 }
						}
					}
				}
			}
		}
		config1.reportError.mockClear()
		local config2 = { item = { isOn = true } }
		local _1 = SduiClientBindingBuilderModule.buildConfigForComponent(config, function()
			-- upvalues: config2 (copy)
			return config2
		end, Tbl, nil, nil, nil, nil, nil, "1")
		local config3 = { item = { isOn = false } }
		local _2 = SduiClientBindingBuilderModule.buildConfigForComponent(config, function()
			-- upvalues: config3 (copy)
			return config3
		end, Tbl, nil, nil, nil, nil, nil, "2")
		ExpectFunction(_2.compiled).toBe(_1.compiled)
		ExpectFunction(table.isfrozen(_1.compiled)).toBe(true)
		ExpectFunction(_2.props).toBe(_1.props)
		ExpectFunction(table.isfrozen(_1.props)).toBe(true)
		ExpectFunction(table.isfrozen(_1.props.tags)).toBe(true)
		ExpectFunction(_1:read("enabled", false).data).toBe(true)
		ExpectFunction(_2:read("enabled", false).data).toBe(false)
		ExpectFunction(config1.reportError).toHaveBeenCalledTimes(2)
		local CallEntry = config1.reportError.mock.calls[1][2]
		local CallEntry1 = config1.reportError.mock.calls[2][2]
		ExpectFunction(CallEntry.propName).toBe("tint")
		ExpectFunction(CallEntry.fullName).toBe(_1.errorContext.fullName)
		ExpectFunction(CallEntry1.fullName).toBe(_2.errorContext.fullName)
		ExpectFunction(CallEntry1.fullName).never.toBe(CallEntry.fullName)
	end)
	ItFunction("SHOULD compile pure parsers (an engine enum, a Vector2, a gradient) into the shared literals", function()
		-- upvalues: SduiClientBindingBuilderModule (upval), Tbl (upval), ExpectFunction (upval)
		local t = {}
		local ConfigForComponent = SduiClientBindingBuilderModule.buildConfigForComponent({
			kind = {
				type = "game_tile",
				value = {
					shared = { component_type = "UI_COMPONENT_TYPE_GAME_TILE" },
					props = {
						align = {
							descriptor = { name = "TextXAlignmentProp" },
							kind = { type = "literal", value = "TEXT_X_ALIGNMENT_CENTER" }
						},
						anchor = {
							descriptor = { name = "Vector2Prop" },
							kind = { type = "literal", value = "1,2" }
						},
						gradient = {
							descriptor = { name = "GradientProp" },
							kind = { type = "literal", value = { degree = 90 } }
						}
					}
				}
			}
		}, function()
			-- upvalues: t (copy)
			return t
		end, Tbl, nil)
		ExpectFunction(ConfigForComponent.compiled.props.pending).toBeNil()
		ExpectFunction(ConfigForComponent.props.align).toBe(Enum.TextXAlignment.Center)
		ExpectFunction(ConfigForComponent.props.anchor).toBe(Vector2.new(1, 2))
		ExpectFunction(ConfigForComponent.props.gradient.degree).toBe(90)
		ExpectFunction(table.isfrozen(ConfigForComponent.props.gradient)).toBe(true)
	end)
	ItFunction("SHOULD compile a nested component's inputs with its parent and build them per instance", function()
		-- upvalues: bindingString (upval), Tbl (upval), SduiClientBindingBuilderModule (upval), ExpectFunction (upval)
		local config = {
			kind = {
				type = "text",
				value = {
					shared = { component_type = "UI_COMPONENT_TYPE_GAME_TILE" },
					props = { label = bindingString("label") }
				}
			}
		}
		local config1 = {
			kind = {
				type = "game_tile",
				value = {
					shared = { component_type = "UI_COMPONENT_TYPE_GAME_TILE" },
					props = {
						child = {
							descriptor = { name = "NestedComponentProp" },
							kind = {
								type = "literal",
								value = {
									roblox_component = "Child",
									inputs = {
										label = {
											kind = {
												type = "format",
												value = {
													str = "Hi {who}",
													args = {
														who = { kind = { type = "binding_path", value = "name" } }
													}
												}
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
		local Copy = table.clone(Tbl)
		
		function Copy.getTemplateForRobloxComponent()
			-- upvalues: config (copy)
			return config
		end
		
		local config2 = { name = "Ann" }
		local ConfigForComponent = SduiClientBindingBuilderModule.buildConfigForComponent(config1, function()
			-- upvalues: config2 (copy)
			return config2
		end, Copy, nil)
		local config3 = { name = "Bob" }
		local ConfigForComponent1 = SduiClientBindingBuilderModule.buildConfigForComponent(config1, function()
			-- upvalues: config3 (copy)
			return config3
		end, Copy, nil)
		local Child = ConfigForComponent.compiled.props.nested.child
		ExpectFunction(table.isfrozen(Child.inputs)).toBe(true)
		ExpectFunction(Child.inputs[1].kind).toBe("format")
		ExpectFunction(ConfigForComponent.nestedComponentConfigs.child:read("label", false).data).toBe("Hi Ann")
		ExpectFunction(ConfigForComponent1.nestedComponentConfigs.child:read("label", false).data).toBe("Hi Bob")
	end)
	ItFunction("SHOULD compile a descriptor-less container's elements with its parent", function()
		-- upvalues: literalString (upval), bindingString (upval), SduiClientBindingBuilderModule (upval), Tbl (upval), ExpectFunction (upval)
		local config = { no = "No" }
		local ConfigForComponent = SduiClientBindingBuilderModule.buildConfigForComponent({
			kind = {
				type = "game_tile",
				value = {
					shared = { component_type = "UI_COMPONENT_TYPE_GAME_TILE" },
					props = {
						labels = {
							confirm = literalString("Yes"),
							cancel = bindingString("no")
						}
					}
				}
			}
		}, function()
			-- upvalues: config (copy)
			return config
		end, Tbl, nil)
		local Table1 = ConfigForComponent.compiled.props.nested.labels.table
		ExpectFunction(Table1.literals.confirm).toBe("Yes")
		ExpectFunction(Table1.descriptors.cancel.kind).toBe("binding_path")
		local LabelsResult = ConfigForComponent.propSignals.labels(false)
		ExpectFunction(LabelsResult.data.confirm).toBe("Yes")
		ExpectFunction(LabelsResult.data.cancel).toBe("No")
	end)
	ItFunction("SHOULD compile is_component_filtered and the placeholder rule's prop with the template", function()
		-- upvalues: Tbl (upval), SduiClientBindingBuilderModule (upval), ExpectFunction (upval)
		local config = {
			kind = {
				type = "game_tile",
				value = {
					shared = {
						component_type = "UI_COMPONENT_TYPE_GAME_TILE",
						is_component_filtered = {
							descriptor = { name = "BoolProp" },
							kind = { type = "binding_path", value = "hidden" }
						}
					},
					props = {
						loading = {
							descriptor = { name = "BoolProp" },
							kind = { type = "literal", value = true }
						}
					}
				}
			}
		}
		local Copy = table.clone(Tbl)
		
		function Copy.getPlaceholderRule()
			return { placeholderProp = "loading" }
		end
		
		local config1 = { hidden = true }
		local ConfigForComponent = SduiClientBindingBuilderModule.buildConfigForComponent(config, function()
			-- upvalues: config1 (copy)
			return config1
		end, Copy, nil)
		ExpectFunction(ConfigForComponent.compiled.componentFilter.pending).toBeNil()
		ExpectFunction(ConfigForComponent:isFiltered(false)).toBe(true)
		ExpectFunction(ConfigForComponent.compiled.placeholder.placeholderProp.literals.loading).toBe(true)
		local t = {}
		ExpectFunction(SduiClientBindingBuilderModule.isPlaceholderTemplate(config, function()
			-- upvalues: t (copy)
			return t
		end, Copy, nil)).toBe(true)
	end)
	ItFunction("SHOULD NOT build the binding sources or a stand-in config WHEN the placeholder rule's prop is a literal", function()
		-- upvalues: Tbl (upval), SduiClientBindingBuilderModule (upval), ExpectFunction (upval)
		local config = {
			kind = {
				type = "game_tile",
				value = {
					shared = { component_type = "UI_COMPONENT_TYPE_GAME_TILE" },
					props = {
						loading = {
							descriptor = { name = "BoolProp" },
							kind = { type = "literal", value = true }
						}
					}
				}
			}
		}
		local Copy = table.clone(Tbl)
		
		function Copy.getPlaceholderRule()
			return { placeholderProp = "loading" }
		end
		
		local t = {}
		ExpectFunction(SduiClientBindingBuilderModule.buildConfigForComponent(config, function()
			-- upvalues: t (copy)
			return t
		end, Copy, nil).compiled.placeholder.placeholderProp.literals.loading).toBe(true)
		local Count = 0
		ExpectFunction(SduiClientBindingBuilderModule.isPlaceholderTemplate(config, function(_)
			-- upvalues: Count (ref)
			Count += 1
			
			return {}
		end, Copy, nil)).toBe(true)
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("SHOULD parse a token literal once and apply the tokens per instance, re-reporting a malformed one", function()
		-- upvalues: config1 (upval), SduiClientBindingBuilderModule (upval), Tbl (upval), ExpectFunction (upval), GetStoreModule (upval)
		local config = {
			kind = {
				type = "game_tile",
				value = {
					shared = { component_type = "UI_COMPONENT_TYPE_GAME_TILE" },
					props = {
						size = {
							descriptor = { name = "UiScaledUDim2Prop" },
							kind = { type = "literal", value = "0,10,0,20" }
						},
						padding = {
							descriptor = { name = "UDimProp" },
							kind = { type = "literal", value = "0,1,2" }
						}
					}
				}
			}
		}
		config1.reportError.mockClear()
		local t = {}
		local _1 = SduiClientBindingBuilderModule.buildConfigForComponent(config, function()
			-- upvalues: t (copy)
			return t
		end, Tbl, nil, nil, nil, nil, nil, "1")
		local t1 = {}
		local _2 = SduiClientBindingBuilderModule.buildConfigForComponent(config, function()
			-- upvalues: t1 (copy)
			return t1
		end, Tbl, nil, nil, nil, nil, nil, "2")
		local InstanceValue = _1.compiled.props.instanceValues[1]
		ExpectFunction(InstanceValue.kind).toBe("token-literal")
		ExpectFunction(_2.compiled.props.instanceValues[1]).toBe(InstanceValue)
		ExpectFunction(table.isfrozen(InstanceValue.tokenLiteral.parts)).toBe(true)
		local Scale: number = GetStoreModule().getTokens(false).Config.UI.Scale
		ExpectFunction(_1.props.size).toEqual(UDim2.new(0, 10 * Scale, 0, 20 * Scale))
		ExpectFunction(_2.props.size).toEqual(UDim2.new(0, 10 * Scale, 0, 20 * Scale))
		ExpectFunction(_1.propSignals).toBeNil()
		ExpectFunction(_1.compiled.props.descriptors).toBeNil()
		ExpectFunction(config1.reportError).toHaveBeenCalledTimes(2)
		ExpectFunction(config1.reportError.mock.calls[1][2].propName).toBe("padding")
		ExpectFunction(_1.props.padding).toBeNil()
	end)
	ItFunction("SHOULD compile a table prop's nested table once with its parent and share it across instances", function()
		-- upvalues: SduiClientBindingBuilderModule (upval), Tbl (upval), ExpectFunction (upval)
		local config = {
			kind = {
				type = "game_tile",
				value = {
					shared = { component_type = "UI_COMPONENT_TYPE_GAME_TILE" },
					props = {
						menu = {
							descriptor = { name = "TableProp" },
							kind = {
								type = "literal",
								value = {
									enabled = {
										descriptor = { name = "BoolProp" },
										kind = { type = "binding_path", value = "flag" }
									},
									label = {
										descriptor = { name = "StringProp" },
										kind = { type = "literal", value = "Hi" }
									}
								}
							}
						}
					}
				}
			}
		}
		
		local function _(Flag, p1)
			-- upvalues: SduiClientBindingBuilderModule (upval), config (copy), Tbl (upval)
			local config1 = { flag = Flag }
			
			return SduiClientBindingBuilderModule.buildConfigForComponent(config, function()
				-- upvalues: config1 (copy)
				return config1
			end, Tbl, nil, nil, nil, nil, nil, p1)
		end
		
		local config1 = { flag = true }
		local _1 = SduiClientBindingBuilderModule.buildConfigForComponent(config, function()
			-- upvalues: config1 (copy)
			return config1
		end, Tbl, nil, nil, nil, nil, nil, "1")
		local config2 = { flag = false }
		local _2 = SduiClientBindingBuilderModule.buildConfigForComponent(config, function()
			-- upvalues: config2 (copy)
			return config2
		end, Tbl, nil, nil, nil, nil, nil, "2")
		local Menu = _1.compiled.props.nested.menu
		ExpectFunction(_2.compiled.props.nested.menu).toBe(Menu)
		ExpectFunction(table.isfrozen(Menu)).toBe(true)
		ExpectFunction(table.isfrozen(Menu.table)).toBe(true)
		ExpectFunction(Menu.table.descriptors.enabled.kind).toBe("binding_path")
		ExpectFunction(_1.propSignals.menu(false).data.enabled).toBe(true)
		ExpectFunction(_2.propSignals.menu(false).data.enabled).toBe(false)
		ExpectFunction(_1.propSignals.menu(false).data.label).toBe("Hi")
	end)
end)