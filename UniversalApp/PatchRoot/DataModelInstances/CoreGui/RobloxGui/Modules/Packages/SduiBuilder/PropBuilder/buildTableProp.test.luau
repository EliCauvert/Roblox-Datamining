local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local AfterAllFunction = JestGlobalsModule.afterAll
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local SignalsModule = require(Parent.Signals)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory
local SduiMockUtilitiesModule = require(Parent.Dev.SduiBuilderDev.SduiMockUtilities)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local config = {
	name = "Test Badge",
	description = "Badge Description",
	stats = { collected = 100, total = 200 }
}
local CreateDataHydrationMockModule = require(Parent.Dev.SduiBuilderDev.TestHelpers.createDataHydrationMock)
JestGlobalsModule.beforeEach(function()
	-- upvalues: CreateDataHydrationMockModule (copy), Jest (copy), SignalsModule (copy), config (copy)
	CreateDataHydrationMockModule.installDataHydrationMock(function()
		-- upvalues: Jest (upval), SignalsModule (upval), config (upval)
		return {
			Badges = {
				getBadgeInfoStore = Jest.fn(function()
					-- upvalues: Jest (upval), SignalsModule (upval), config (upval)
					return {
						getBadgeInfo = Jest.fn(function()
							-- upvalues: SignalsModule (upval), config (upval)
							return {
								data = SignalsModule.createSignal(config),
								status = SignalsModule.createSignal("Ready")
							}
						end)
					}
				end)
			},
			DataHydrationTypes = {
				DataStatus = {
					Ready = "Ready",
					NotReady = "NotReady",
					Failed = "Failed"
				}
			}
		}
	end)
end)
Jest.mock(SduiBuilder.SduiLogger, function()
	-- upvalues: Jest (copy)
	return { reportError = Jest.fn() }
end)
local BuildTablePropModule = require(script.Parent.buildTableProp)
local GetPropBuilderModule = require(SduiBuilder.PropBuilder.getPropBuilder)

local _ = function()
	-- upvalues: Jest (copy), GetPropBuilderModule (copy)
	return {
		appPage = "TestPage",
		debugName = "TestComponent",
		currentComponentType = nil,
		currentParserName = nil,
		configKey = nil,
		getTemplateForRobloxComponent = Jest.fn(),
		getPropBuilder = GetPropBuilderModule,
		resolveLocalizedLiteral = Jest.fn()
	}
end

DescribeFunction("buildTableProp", function()
	-- upvalues: AfterAllFunction (copy), Jest (copy), DescribeFunction (copy), ItFunction (copy), GetPropBuilderModule (copy), BuildTablePropModule (copy), ExpectFunction (copy), PropResultCategory (copy), SduiMockUtilitiesModule (copy)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	DescribeFunction("literal type", function()
		-- upvalues: ItFunction (upval), Jest (upval), GetPropBuilderModule (upval), BuildTablePropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
		ItFunction("SHOULD build PropSignal returning table with simple values", function()
			-- upvalues: Jest (upval), GetPropBuilderModule (upval), BuildTablePropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
			local t = {}
			local t1 = {}
			local Literal, Literal2 = BuildTablePropModule("literal", {
				title = {
					kind = { type = "literal", value = "Test Title" },
					descriptor = { name = "StringProp", fullName = "StringProp" }
				},
				count = {
					kind = { type = "literal", value = 42 },
					descriptor = { name = "Int32Prop", fullName = "Int32Prop" }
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
				currentComponentType = nil,
				currentParserName = nil,
				configKey = nil,
				getTemplateForRobloxComponent = Jest.fn(),
				getPropBuilder = GetPropBuilderModule,
				resolveLocalizedLiteral = Jest.fn()
			})
			ExpectFunction(Literal2).toBe(PropResultCategory.PropSignal)
			local Data = Literal(false).data
			ExpectFunction((typeof(Data))).toBe("table")
			ExpectFunction(Data.title).toBe("Test Title")
			ExpectFunction(Data.count).toBe(42)
		end)
		ItFunction("SHOULD build PropSignal returning table with nested table values", function()
			-- upvalues: Jest (upval), GetPropBuilderModule (upval), BuildTablePropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
			local t = {}
			local t1 = {}
			local Literal, Literal2 = BuildTablePropModule("literal", {
				style = {
					kind = {
						type = "literal",
						value = {
							color = {
								kind = { type = "literal", value = "red" },
								descriptor = { name = "StringProp", fullName = "StringProp" }
							},
							size = {
								kind = { type = "literal", value = 12 },
								descriptor = { name = "Int32Prop", fullName = "Int32Prop" }
							}
						}
					},
					descriptor = { name = "TableProp", fullName = "TableProp" }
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
				currentComponentType = nil,
				currentParserName = nil,
				configKey = nil,
				getTemplateForRobloxComponent = Jest.fn(),
				getPropBuilder = GetPropBuilderModule,
				resolveLocalizedLiteral = Jest.fn()
			})
			local Data = Literal(false).data
			ExpectFunction(Literal2).toBe(PropResultCategory.PropSignal)
			ExpectFunction((typeof(Data))).toBe("table")
			ExpectFunction((typeof(Data.style))).toBe("table")
			ExpectFunction(Data.style.color).toBe("red")
			ExpectFunction(Data.style.size).toBe(12)
		end)
		ItFunction("SHOULD build literal table with array of mixed nested props", function()
			-- upvalues: Jest (upval), GetPropBuilderModule (upval), BuildTablePropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
			local t = {}
			local t1 = {}
			local Literal, Literal2 = BuildTablePropModule("literal", {
				{
					kind = {
						type = "literal",
						value = {
							name = {
								kind = { type = "literal", value = "Item One" },
								descriptor = { name = "StringProp", fullName = "StringProp" }
							},
							count = {
								kind = { type = "literal", value = 5 },
								descriptor = { name = "Int32Prop", fullName = "Int32Prop" }
							}
						}
					},
					descriptor = { name = "TableProp", fullName = "TableProp" }
				},
				{
					kind = { type = "literal", value = "Simple String" },
					descriptor = { name = "StringProp", fullName = "StringProp" }
				},
				{
					kind = {
						type = "literal",
						value = {
							enabled = {
								kind = { type = "literal", value = true },
								descriptor = { name = "BoolProp", fullName = "BoolProp" }
							},
							label = {
								kind = { type = "literal", value = "Toggle" },
								descriptor = { name = "StringProp", fullName = "StringProp" }
							}
						}
					},
					descriptor = { name = "TableProp", fullName = "TableProp" }
				},
				{
					kind = { type = "literal", value = 42 },
					descriptor = { name = "Int32Prop", fullName = "Int32Prop" }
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
				currentComponentType = nil,
				currentParserName = nil,
				configKey = nil,
				getTemplateForRobloxComponent = Jest.fn(),
				getPropBuilder = GetPropBuilderModule,
				resolveLocalizedLiteral = Jest.fn()
			})
			ExpectFunction(Literal2).toBe(PropResultCategory.PropSignal)
			local Data = Literal(false).data
			ExpectFunction((typeof(Data))).toBe("table")
			ExpectFunction((typeof(Data[1]))).toBe("table")
			ExpectFunction(Data[1].name).toBe("Item One")
			ExpectFunction(Data[1].count).toBe(5)
			ExpectFunction(Data[2]).toBe("Simple String")
			ExpectFunction((typeof(Data[3]))).toBe("table")
			ExpectFunction(Data[3].enabled).toBe(true)
			ExpectFunction(Data[3].label).toBe("Toggle")
			ExpectFunction(Data[4]).toBe(42)
		end)
	end)
	DescribeFunction("binding_path type", function()
		-- upvalues: ItFunction (upval), Jest (upval), GetPropBuilderModule (upval), BuildTablePropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
		ItFunction("SHOULD create computed signal for binding_path with table data in inputData", function()
			-- upvalues: Jest (upval), GetPropBuilderModule (upval), BuildTablePropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
			local config = {
				config = {
					options = {
						enabled = {
							kind = { type = "literal", value = true },
							descriptor = { name = "BoolProp", fullName = "BoolProp" }
						},
						label = {
							kind = { type = "literal", value = "My Label" },
							descriptor = { name = "StringProp", fullName = "StringProp" }
						}
					}
				}
			}
			local t = {}
			local BindingPath, BindingPath2 = BuildTablePropModule("binding_path", "config.options", function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: config (copy)
				return config
			end, {
				appPage = "TestPage",
				debugName = "TestComponent",
				currentComponentType = nil,
				currentParserName = nil,
				configKey = nil,
				getTemplateForRobloxComponent = Jest.fn(),
				getPropBuilder = GetPropBuilderModule,
				resolveLocalizedLiteral = Jest.fn()
			})
			ExpectFunction((typeof(BindingPath))).toBe("function")
			ExpectFunction(BindingPath2).toBe(PropResultCategory.PropSignal)
			local BindingPathResult = BindingPath(false)
			ExpectFunction((typeof(BindingPathResult.data))).toBe("table")
			ExpectFunction(BindingPathResult.data.enabled).toBe(true)
			ExpectFunction(BindingPathResult.data.label).toBe("My Label")
		end)
	end)
	DescribeFunction("conditional type", function()
		-- upvalues: ItFunction (upval), Jest (upval), GetPropBuilderModule (upval), SduiMockUtilitiesModule (upval), BuildTablePropModule (upval), ExpectFunction (upval)
		ItFunction("SHOULD handle conditional prop with is_null condition", function()
			-- upvalues: Jest (upval), GetPropBuilderModule (upval), SduiMockUtilitiesModule (upval), BuildTablePropModule (upval), ExpectFunction (upval)
			local config = {
				appPage = "TestPage",
				debugName = "TestComponent",
				currentComponentType = nil,
				currentParserName = nil,
				configKey = nil,
				getTemplateForRobloxComponent = Jest.fn(),
				getPropBuilder = GetPropBuilderModule,
				resolveLocalizedLiteral = Jest.fn()
			}
			local TableProp = SduiMockUtilitiesModule.createMockConditionalPropValue({
				(SduiMockUtilitiesModule.createMockIsNullConditionOption("nullField", {
					type = "literal",
					value = {
						title = {
							kind = { type = "literal", value = "Null Title" },
							descriptor = { name = "StringProp", fullName = "StringProp" }
						}
					}
				}))
			}, "TableProp")
			local Success, Result = pcall(function()
				-- upvalues: BuildTablePropModule (upval), TableProp (copy), config (copy)
				local t = {}
				local t1 = {}
				
				return BuildTablePropModule(TableProp.kind.type, TableProp.kind.value, function()
					-- upvalues: t (copy)
					return t
				end, function()
					-- upvalues: t1 (copy)
					return t1
				end, config)
			end)
			ExpectFunction(Success).toBe(true)
			ExpectFunction((typeof(Result))).toBe("function")
			local ResultResult = Result(false)
			ExpectFunction((typeof(ResultResult.data))).toBe("table")
			ExpectFunction(ResultResult.data.title).toBe("Null Title")
		end)
	end)
	DescribeFunction("unknown type", function()
		-- upvalues: ItFunction (upval), Jest (upval), GetPropBuilderModule (upval), BuildTablePropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
		ItFunction("SHOULD return nil and Failed category for unknown type", function()
			-- upvalues: Jest (upval), GetPropBuilderModule (upval), BuildTablePropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
			local t = {}
			local t1 = {}
			local UnknownType, UnknownType2 = BuildTablePropModule("unknown_type", "value", function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, {
				appPage = "TestPage",
				debugName = "TestComponent",
				currentComponentType = nil,
				currentParserName = nil,
				configKey = nil,
				getTemplateForRobloxComponent = Jest.fn(),
				getPropBuilder = GetPropBuilderModule,
				resolveLocalizedLiteral = Jest.fn()
			})
			ExpectFunction(UnknownType).toBeNil()
			ExpectFunction(UnknownType2).toBe(PropResultCategory.Failed)
		end)
	end)
end)