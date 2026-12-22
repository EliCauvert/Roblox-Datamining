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
local CreateDataHydrationMockModule = require(Parent.Dev.SduiBuilderDev.TestHelpers.createDataHydrationMock)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local config = {
	Color = { Primary = Color3.new(1, 0, 0) },
	Typography = { Body = { FontSize = 14, Font = Enum.Font.Gotham } }
}
Jest.mock(Parent.DesignTokens.getStore, function()
	-- upvalues: Jest (copy), config (copy)
	return Jest.fn(function()
		-- upvalues: config (upval)
		return {
			getTokens = function()
				-- upvalues: config (upval)
				return config
			end
		}
	end)
end)
local config1 = { name = "Test Badge", description = "Badge Description" }
JestGlobalsModule.beforeEach(function()
	-- upvalues: CreateDataHydrationMockModule (copy), Jest (copy), SignalsModule (copy), config1 (copy)
	CreateDataHydrationMockModule.installDataHydrationMock(function()
		-- upvalues: CreateDataHydrationMockModule (upval), Jest (upval), SignalsModule (upval), config1 (upval)
		return CreateDataHydrationMockModule.createDataHydrationMock({
			Badges = {
				getBadgeInfoStore = Jest.fn(function()
					-- upvalues: Jest (upval), SignalsModule (upval), config1 (upval)
					return {
						getBadgeInfo = Jest.fn(function()
							-- upvalues: SignalsModule (upval), config1 (upval)
							return {
								data = SignalsModule.createSignal(config1),
								status = SignalsModule.createSignal("Ready")
							}
						end)
					}
				end)
			}
		})
	end)
end)
Jest.mock(SduiBuilder.SduiLogger, function()
	-- upvalues: Jest (copy)
	return { reportError = Jest.fn() }
end)
local BuildDefaultPropModule = require(script.Parent.buildDefaultProp)
local config2 = {
	appPage = "TestPage",
	debugName = "TestComponent",
	getTemplateForRobloxComponent = Jest.fn(),
	getPropBuilder = Jest.fn(),
	resolveLocalizedLiteral = Jest.fn()
}
DescribeFunction("buildDefaultProp", function()
	-- upvalues: AfterAllFunction (copy), Jest (copy), ItFunction (copy), BuildDefaultPropModule (copy), config2 (copy), ExpectFunction (copy), PropResultCategory (copy), config (copy), SduiMockUtilitiesModule (copy)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	ItFunction("SHOULD handle literal type without propParser", function()
		-- upvalues: BuildDefaultPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval)
		local t = {}
		local t1 = {}
		local Literal, Literal2 = BuildDefaultPropModule("literal", "test value", function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config2)
		ExpectFunction(Literal).toBe("test value")
		ExpectFunction(Literal2 == PropResultCategory.Literal or Literal2 == nil).toBe(true)
	end)
	ItFunction("SHOULD handle literal type with propParser", function()
		-- upvalues: BuildDefaultPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval)
		local t = {}
		local t1 = {}
		local Literal, Literal2 = BuildDefaultPropModule("literal", "test value", function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config2, nil, function(Text: string): string
			return string.upper(Text)
		end)
		ExpectFunction(Literal).toBe("TEST VALUE")
		ExpectFunction(Literal2 == PropResultCategory.Literal or Literal2 == nil).toBe(true)
	end)
	ItFunction("SHOULD create computed signal for token type", function()
		-- upvalues: BuildDefaultPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval), config (upval)
		local t = {}
		local t1 = {}
		local Token, Token2 = BuildDefaultPropModule("token", "Color.Primary", function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config2)
		ExpectFunction((typeof(Token))).toBe("function")
		ExpectFunction(Token2).toBe(PropResultCategory.PropSignal)
		ExpectFunction(Token(false).data).toBe(config.Color.Primary)
	end)
	ItFunction("SHOULD handle binding_path with value in inputData", function()
		-- upvalues: BuildDefaultPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval)
		local t = {}
		local config = { field = { path = "resolved value" } }
		local BindingPath, BindingPath2 = BuildDefaultPropModule("binding_path", "field.path", function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: config (copy)
			return config
		end, config2)
		ExpectFunction((typeof(BindingPath))).toBe("function")
		ExpectFunction(BindingPath2).toBe(PropResultCategory.PropSignal)
		ExpectFunction(BindingPath(false).data).toBe("resolved value")
	end)
	ItFunction("SHOULD handle binding_path with hydration source", function()
		-- upvalues: BuildDefaultPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval)
		local config = { badge = { contentType = "badge", id = "123" } }
		local t = {}
		local BindingPath, BindingPath2 = BuildDefaultPropModule("binding_path", "badge.name", function()
			-- upvalues: config (copy)
			return config
		end, function()
			-- upvalues: t (copy)
			return t
		end, config2)
		ExpectFunction((typeof(BindingPath))).toBe("function")
		ExpectFunction(BindingPath2).toBe(PropResultCategory.PropSignal)
		ExpectFunction(BindingPath(false).data).toBe("Test Badge")
	end)
	ItFunction("SHOULD apply propParser to binding_path from hydration", function()
		-- upvalues: BuildDefaultPropModule (upval), config2 (upval), ExpectFunction (upval), PropResultCategory (upval)
		local config = { badge = { contentType = "badge", id = "123" } }
		local t = {}
		local BindingPath, BindingPath2 = BuildDefaultPropModule("binding_path", "badge.name", function()
			-- upvalues: config (copy)
			return config
		end, function()
			-- upvalues: t (copy)
			return t
		end, config2, nil, function(Text: string): string
			return string.upper(Text)
		end)
		ExpectFunction((typeof(BindingPath))).toBe("function")
		ExpectFunction(BindingPath2).toBe(PropResultCategory.PropSignal)
		ExpectFunction(BindingPath(false).data).toBe("TEST BADGE")
	end)
	ItFunction("SHOULD error when binding_path hydration source not found", function()
		-- upvalues: BuildDefaultPropModule (upval), config2 (upval), ExpectFunction (upval)
		local t = {}
		local t1 = {}
		ExpectFunction(BuildDefaultPropModule("binding_path", "missingKey.field", function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config2)(false).data).toBeNil()
	end)
	ItFunction("SHOULD handle conditional type", function()
		-- upvalues: SduiMockUtilitiesModule (upval), BuildDefaultPropModule (upval), config2 (upval), ExpectFunction (upval)
		local StringProp = SduiMockUtilitiesModule.createMockConditionalPropValue({
			(SduiMockUtilitiesModule.createMockIsNullConditionOption("nullField", { type = "literal", value = "result value" }))
		}, "StringProp")
		local Success, Result = pcall(function()
			-- upvalues: BuildDefaultPropModule (upval), StringProp (copy), config2 (upval)
			local t = {}
			local t1 = {}
			
			return BuildDefaultPropModule(StringProp.kind.type, StringProp.kind.value, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, config2)
		end)
		ExpectFunction(Success).toBe(true)
		ExpectFunction((typeof(Result))).toBe("function")
		ExpectFunction(Result(false).data).toBe("result value")
	end)
	ItFunction("SHOULD return nil and Failed category for unknown type", function()
		-- upvalues: BuildDefaultPropModule (upval), config2 (upval), ExpectFunction (upval)
		local t = {}
		local t1 = {}
		local UnknownType, UnknownType2 = BuildDefaultPropModule("unknown_type", "value", function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config2)
		ExpectFunction(UnknownType).toBeNil()
		ExpectFunction(UnknownType2).toBe("Failed")
	end)
end)