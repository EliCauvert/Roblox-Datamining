local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local AfterAllFunction = JestGlobalsModule.afterAll
local BeforeEachFunction = JestGlobalsModule.beforeEach
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local SduiMockUtilitiesModule = require(Parent.Dev.SduiBuilderDev.SduiMockUtilities)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local Roblox_component = {
	kind = { value = { shared = { component_type = "BUTTON" } } }
}
local FnResult = Jest.fn(function()
	-- upvalues: Roblox_component (copy)
	return Roblox_component
end)
local FnResult1 = Jest.fn()
Jest.mock(SduiBuilder.SduiClientBindingBuilder, function()
	-- upvalues: FnResult1 (copy)
	return { buildConfigForComponent = FnResult1 }
end)
local BuildLazyNestedComponentPropModule = require(script.Parent.buildLazyNestedComponentProp)
local config = {
	appPage = "TestPage",
	debugName = "TestComponent",
	getTemplateForRobloxComponent = FnResult,
	getPropBuilder = Jest.fn(),
	resolveLocalizedLiteral = Jest.fn()
}
DescribeFunction("buildLazyNestedComponentProp", function()
	-- upvalues: BeforeEachFunction (copy), FnResult1 (copy), FnResult (copy), AfterAllFunction (copy), Jest (copy), ItFunction (copy), BuildLazyNestedComponentPropModule (copy), Roblox_component (copy), config (copy), ExpectFunction (copy), SduiMockUtilitiesModule (copy)
	BeforeEachFunction(function()
		-- upvalues: FnResult1 (upval), FnResult (upval)
		FnResult1.mockReset()
		FnResult.mockClear()
	end)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	ItFunction("SHOULD tag the literal result as Literal so the wrapper does not pre-render", function()
		-- upvalues: FnResult1 (upval), BuildLazyNestedComponentPropModule (upval), Roblox_component (upval), config (upval), ExpectFunction (upval)
		FnResult1.mockReturnValueOnce({ componentType = "Button" })
		local t = {}
		local t1 = {}
		local Literal, Literal2 = BuildLazyNestedComponentPropModule("literal", { roblox_component = Roblox_component }, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config)
		ExpectFunction(Literal2).toBe("Literal")
		ExpectFunction(Literal.componentType).toBe("Button")
	end)
	ItFunction("SHOULD return a conditional PropSignal whose resolved value does NOT carry isNestedComponentConfig", function()
		-- upvalues: FnResult1 (upval), FnResult (upval), SduiMockUtilitiesModule (upval), BuildLazyNestedComponentPropModule (upval), config (upval), ExpectFunction (upval)
		FnResult1.mockReturnValue({ componentType = "Button" })
		local config1 = {
			kind = { value = { shared = { component_type = "BUTTON" } } }
		}
		FnResult.mockImplementation(function()
			-- upvalues: config1 (copy)
			return config1
		end)
		local t = {}
		local config2 = { type = "button" }
		local Conditional, Conditional2 = BuildLazyNestedComponentPropModule("conditional", SduiMockUtilitiesModule.createMockConditionalOptions({
			SduiMockUtilitiesModule.createMockNestedComponentConditionalOption(SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "type", "button", nil).condition, config1)
		}), function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: config2 (copy)
			return config2
		end, config)
		ExpectFunction(Conditional2).toBe("PropSignal")
		ExpectFunction((typeof(Conditional))).toBe("function")
		local ConditionalResult = Conditional(false)
		ExpectFunction(ConditionalResult.isNestedComponentConfig).never.toBe(true)
		ExpectFunction(ConditionalResult.data).toBeDefined()
	end)
end)