local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local AfterAllFunction = JestGlobalsModule.afterAll
local AfterEachFunction = JestGlobalsModule.afterEach
local BeforeEachFunction = JestGlobalsModule.beforeEach
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local FFlagSduiArrayMapEmptyWhileHydrationNotReady = DefaultHostFlagsModule().FFlagSduiArrayMapEmptyWhileHydrationNotReady
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory
local SduiMockUtilitiesModule = require(Parent.Dev.SduiBuilderDev.SduiMockUtilities)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

Jest.mock(SduiBuilder.SduiLogger, function()
	-- upvalues: Jest (copy)
	return { reportError = Jest.fn() }
end)
Jest.mock(SduiBuilder.ProtoVariableMapper, function()
	return {
		mapPropName = function(Text: string): string
			return if typeof(Text) == "number" then Text else Text:gsub("_(%l)", function(Text: string): string
				return Text:upper()
			end)
		end
	}
end)
Jest.mock(SduiBuilder.buildDataBindingSourcesForTemplate, function()
	return function(_, _)
		return {}
	end
end)
local BuildRepeatedPropModule = require(script.Parent.buildRepeatedProp)
local GetPropBuilderModule = require(SduiBuilder.PropBuilder.getPropBuilder)
local BuildTablePropModule = require(SduiBuilder.PropBuilder.buildTableProp)
local SduiPropUtilitiesModule = require(SduiBuilder.PropBuilder.SduiPropUtilities)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)

local function createMockBuilderConfig()
	-- upvalues: GetPropBuilderModule (copy), BuildTablePropModule (copy), Jest (copy)
	return {
		appPage = "TestPage",
		debugName = "TestComponent",
		currentComponentType = nil,
		currentParserName = nil,
		configKey = nil,
		getTemplateForRobloxComponent = Jest.fn(),
		getPropBuilder = function(p1)
			-- upvalues: BuildTablePropModule (upval), GetPropBuilderModule (copy)
			return if p1 == "TableProp" then BuildTablePropModule else GetPropBuilderModule(p1)
		end,
		resolveLocalizedLiteral = Jest.fn()
	}
end

DescribeFunction("buildRepeatedProp", function()
	-- upvalues: AfterAllFunction (copy), Jest (copy), DescribeFunction (copy), ItFunction (copy), createMockBuilderConfig (copy), BuildRepeatedPropModule (copy), ExpectFunction (copy), PropResultCategory (copy), SduiMockUtilitiesModule (copy), SduiPropUtilitiesModule (copy), BeforeEachFunction (copy), SduiLoggerModule (copy), AfterEachFunction (copy), FFlagSduiArrayMapEmptyWhileHydrationNotReady (copy)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	DescribeFunction("literal type", function()
		-- upvalues: ItFunction (upval), createMockBuilderConfig (upval), BuildRepeatedPropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
		ItFunction("SHOULD build PropSignal category for array with simple prop definitions", function()
			-- upvalues: createMockBuilderConfig (upval), BuildRepeatedPropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
			local t = {}
			local t1 = {}
			local Literal, Literal2 = BuildRepeatedPropModule("literal", {
				array = {
					{
						kind = { type = "literal", value = "First Item" },
						descriptor = { name = "StringProp", fullName = "StringProp" }
					},
					{
						kind = { type = "literal", value = "Second Item" },
						descriptor = { name = "StringProp", fullName = "StringProp" }
					},
					{
						kind = { type = "literal", value = 42 },
						descriptor = { name = "Int32Prop", fullName = "Int32Prop" }
					}
				}
			}, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, (createMockBuilderConfig()))
			ExpectFunction(Literal2).toBe(PropResultCategory.PropSignal)
			ExpectFunction((typeof(Literal))).toBe("function")
			local Data = Literal(false).data
			ExpectFunction((typeof(Data))).toBe("table")
			
			if Data then
				ExpectFunction(Data[1]).toBe("First Item")
				ExpectFunction(Data[2]).toBe("Second Item")
				ExpectFunction(Data[3]).toBe(42)
			end
		end)
		ItFunction("SHOULD error when propDefinitionValue is not a table for literal type", function()
			-- upvalues: createMockBuilderConfig (upval), BuildRepeatedPropModule (upval), ExpectFunction (upval)
			local MockBuilderConfig = createMockBuilderConfig()
			local list = {
				pcall(function()
					-- upvalues: BuildRepeatedPropModule (upval), MockBuilderConfig (copy)
					local t = {}
					local t1 = {}
					
					return BuildRepeatedPropModule("literal", "not a table", function()
						-- upvalues: t (copy)
						return t
					end, function()
						-- upvalues: t1 (copy)
						return t1
					end, MockBuilderConfig)
				end)
			}
			local Entry = list[2]
			ExpectFunction(list[1]).toBe(false)
			
			if Entry then
				ExpectFunction((tostring(Entry))).toContain("propDefinitionValue must be a table")
			end
		end)
	end)
	DescribeFunction("binding_path type", function()
		-- upvalues: ItFunction (upval), createMockBuilderConfig (upval), BuildRepeatedPropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
		ItFunction("SHOULD create computed signal for binding_path with array data in inputData", function()
			-- upvalues: createMockBuilderConfig (upval), BuildRepeatedPropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
			local config = {
				config = {
					items = {
						{
							kind = { type = "literal", value = "First Item" },
							descriptor = { name = "StringProp", fullName = "StringProp" }
						},
						{
							kind = { type = "literal", value = "Second Item" },
							descriptor = { name = "StringProp", fullName = "StringProp" }
						},
						{
							kind = { type = "literal", value = 42 },
							descriptor = { name = "Int32Prop", fullName = "Int32Prop" }
						}
					}
				}
			}
			local t = {}
			local BindingPath, BindingPath2 = BuildRepeatedPropModule("binding_path", "config.items", function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: config (copy)
				return config
			end, (createMockBuilderConfig()))
			ExpectFunction((typeof(BindingPath))).toBe("function")
			ExpectFunction(BindingPath2).toBe(PropResultCategory.PropSignal)
			local BindingPathResult = BindingPath(false)
			ExpectFunction((typeof(BindingPathResult))).toBe("table")
			ExpectFunction((typeof(BindingPathResult.data))).toBe("table")
			local Data = BindingPathResult.data
			ExpectFunction(Data[1]).toBe("First Item")
			ExpectFunction(Data[2]).toBe("Second Item")
			ExpectFunction(Data[3]).toBe(42)
		end)
	end)
	DescribeFunction("conditional type", function()
		-- upvalues: ItFunction (upval), createMockBuilderConfig (upval), SduiMockUtilitiesModule (upval), BuildRepeatedPropModule (upval), ExpectFunction (upval)
		ItFunction("SHOULD handle conditional prop with is_null condition returning array", function()
			-- upvalues: createMockBuilderConfig (upval), SduiMockUtilitiesModule (upval), BuildRepeatedPropModule (upval), ExpectFunction (upval)
			local MockBuilderConfig = createMockBuilderConfig()
			local RepeatedProp = SduiMockUtilitiesModule.createMockConditionalPropValue({
				(SduiMockUtilitiesModule.createMockIsNullConditionOption("nullField", {
					type = "literal",
					value = {
						array = {
							{
								kind = { type = "literal", value = "Null Item" },
								descriptor = { name = "StringProp", fullName = "StringProp" }
							},
							{
								kind = { type = "literal", value = 100 },
								descriptor = { name = "Int32Prop", fullName = "Int32Prop" }
							}
						}
					}
				}))
			}, "RepeatedProp")
			local Success, Result = pcall(function()
				-- upvalues: BuildRepeatedPropModule (upval), RepeatedProp (copy), MockBuilderConfig (copy)
				local t = {}
				local t1 = {}
				
				return BuildRepeatedPropModule(RepeatedProp.kind.type, RepeatedProp.kind.value, function()
					-- upvalues: t (copy)
					return t
				end, function()
					-- upvalues: t1 (copy)
					return t1
				end, MockBuilderConfig)
			end)
			ExpectFunction(Success).toBe(true)
			ExpectFunction((typeof(Result))).toBe("function")
			local ResultResult = Result(false)
			ExpectFunction((typeof(ResultResult.data))).toBe("table")
			local Data = ResultResult.data
			ExpectFunction(Data[1]).toBe("Null Item")
			ExpectFunction(Data[2]).toBe(100)
		end)
	end)
	DescribeFunction("array_map type", function()
		-- upvalues: ItFunction (upval), createMockBuilderConfig (upval), BuildRepeatedPropModule (upval), ExpectFunction (upval), PropResultCategory (upval), DescribeFunction (upval), SduiPropUtilitiesModule (upval), BeforeEachFunction (upval), SduiLoggerModule (upval), AfterEachFunction (upval), FFlagSduiArrayMapEmptyWhileHydrationNotReady (upval)
		ItFunction("SHOULD resolve literal source with literal field_map props", function()
			-- upvalues: createMockBuilderConfig (upval), BuildRepeatedPropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
			local t = {}
			local t1 = {}
			local ArrayMap, ArrayMap2 = BuildRepeatedPropModule("array_map", {
				kind = {
					type = "literal",
					value = {
						items = { { media_asset_id = "111" }, { media_asset_id = "222" } }
					}
				},
				item_hydration_specs = {},
				field_map = {
					image_id = {
						kind = { type = "literal", value = "rbxasset://static_image" },
						descriptor = { name = "ImageStringProp", fullName = "ImageStringProp" }
					},
					asset_type_id = {
						kind = { type = "literal", value = 1 },
						descriptor = { name = "Int32Prop", fullName = "Int32Prop" }
					}
				}
			}, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, (createMockBuilderConfig()))
			ExpectFunction(ArrayMap2).toBe(PropResultCategory.PropSignal)
			ExpectFunction((typeof(ArrayMap))).toBe("function")
			local ArrayMapResult = ArrayMap(false)
			ExpectFunction((typeof(ArrayMapResult.data))).toBe("table")
			ExpectFunction(#ArrayMapResult.data).toBe(2)
			ExpectFunction(ArrayMapResult.data[1].imageId).toBe("rbxasset://static_image")
			ExpectFunction(ArrayMapResult.data[1].assetTypeId).toBe(1)
			ExpectFunction(ArrayMapResult.data[2].imageId).toBe("rbxasset://static_image")
		end)
		ItFunction("SHOULD error when field_map is missing", function()
			-- upvalues: createMockBuilderConfig (upval), BuildRepeatedPropModule (upval), ExpectFunction (upval)
			local MockBuilderConfig = createMockBuilderConfig()
			local config = {
				kind = { type = "literal", value = { items = { { id = "1" } } } },
				item_hydration_specs = {}
			}
			local Success, Result = pcall(function()
				-- upvalues: BuildRepeatedPropModule (upval), config (copy), MockBuilderConfig (copy)
				local t = {}
				local t1 = {}
				BuildRepeatedPropModule("array_map", config, function()
					-- upvalues: t (copy)
					return t
				end, function()
					-- upvalues: t1 (copy)
					return t1
				end, MockBuilderConfig)
			end)
			ExpectFunction(Success).toBe(false)
			ExpectFunction((tostring(Result))).toContain("missing field_map")
		end)
		DescribeFunction("hydration-backed source that is nil", function()
			-- upvalues: BuildRepeatedPropModule (upval), createMockBuilderConfig (upval), SduiPropUtilitiesModule (upval), BeforeEachFunction (upval), SduiLoggerModule (upval), AfterEachFunction (upval), FFlagSduiArrayMapEmptyWhileHydrationNotReady (upval), ItFunction (upval), ExpectFunction (upval)
			local function buildHydrationBackedArrayMap()
				-- upvalues: BuildRepeatedPropModule (upval), createMockBuilderConfig (upval)
				local t = {}
				local t1 = {}
				
				return BuildRepeatedPropModule("array_map", {
					kind = {
						type = "binding_path",
						value = "marketplaceCatalogSort.content"
					},
					item_hydration_specs = {},
					field_map = {
						image_id = {
							kind = { type = "literal", value = "test" },
							descriptor = { name = "ImageStringProp", fullName = "ImageStringProp" }
						}
					}
				}, function()
					-- upvalues: t (copy)
					return t
				end, function()
					-- upvalues: t1 (copy)
					return t1
				end, (createMockBuilderConfig()))
			end
			
			local ResolveSourceArray = SduiPropUtilitiesModule.resolveSourceArray
			
			local function _(p1)
				-- upvalues: SduiPropUtilitiesModule (upval)
				function SduiPropUtilitiesModule.resolveSourceArray()
					-- upvalues: p1 (copy)
					return nil, p1
				end
			end
			
			BeforeEachFunction(function()
				-- upvalues: SduiLoggerModule (upval)
				SduiLoggerModule.reportError:mockClear()
			end)
			AfterEachFunction(function()
				-- upvalues: SduiPropUtilitiesModule (upval), ResolveSourceArray (copy)
				SduiPropUtilitiesModule.resolveSourceArray = ResolveSourceArray
			end)
			
			if FFlagSduiArrayMapEmptyWhileHydrationNotReady then
				ItFunction("SHOULD render an empty list without reporting while hydration is not ready", function()
					-- upvalues: SduiPropUtilitiesModule (upval), buildHydrationBackedArrayMap (copy), ExpectFunction (upval), SduiLoggerModule (upval)
					local v1 = "NotReady"
					
					function SduiPropUtilitiesModule.resolveSourceArray()
						-- upvalues: v1 (copy)
						return nil, v1
					end
					
					ExpectFunction(#buildHydrationBackedArrayMap()(false).data).toBe(0)
					ExpectFunction(SduiLoggerModule.reportError).never.toHaveBeenCalled()
				end)
			end
			ItFunction("SHOULD report a missing source when hydration is ready", function()
				-- upvalues: SduiPropUtilitiesModule (upval), buildHydrationBackedArrayMap (copy), ExpectFunction (upval), SduiLoggerModule (upval)
				local v1 = "Ready"
				
				function SduiPropUtilitiesModule.resolveSourceArray()
					-- upvalues: v1 (copy)
					return nil, v1
				end
				
				ExpectFunction(#buildHydrationBackedArrayMap()(false).data).toBe(0)
				ExpectFunction(SduiLoggerModule.reportError).toHaveBeenCalledTimes(1)
			end)
		end)
	end)
	DescribeFunction("unknown type", function()
		-- upvalues: ItFunction (upval), createMockBuilderConfig (upval), BuildRepeatedPropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
		ItFunction("SHOULD return nil and Failed category for unknown type", function()
			-- upvalues: createMockBuilderConfig (upval), BuildRepeatedPropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
			local t = {}
			local t1 = {}
			local UnknownType, UnknownType2 = BuildRepeatedPropModule("unknown_type", "value", function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, (createMockBuilderConfig()))
			ExpectFunction(UnknownType).toBeNil()
			ExpectFunction(UnknownType2).toBe(PropResultCategory.Failed)
		end)
	end)
end)