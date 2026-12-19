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

local _ = function(Callback)
	return if typeof(Callback) == "function" then Callback(false) else Callback
end

local Roblox_component = {
	kind = { value = { shared = { component_type = "BUTTON" } } }
}
local config = {
	kind = {
		value = {
			shared = { component_type = "BUTTON" },
			props = {
				text = {
					descriptor = { name = "StringProp" },
					kind = { type = "binding_path", value = "label" }
				}
			}
		}
	}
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
local BuildNestedComponentPropModule = require(script.Parent.buildNestedComponentProp)
local FnResult2 = Jest.fn()
local config1 = {
	appPage = "TestPage",
	debugName = "TestComponent",
	getTemplateForRobloxComponent = FnResult,
	getPropBuilder = Jest.fn(),
	resolveLocalizedLiteral = FnResult2
}
DescribeFunction("buildNestedComponentProp", function()
	-- upvalues: BeforeEachFunction (copy), FnResult1 (copy), FnResult (copy), AfterAllFunction (copy), Jest (copy), ItFunction (copy), BuildNestedComponentPropModule (copy), config1 (copy), ExpectFunction (copy), Roblox_component (copy), config (copy), DescribeFunction (copy), SduiMockUtilitiesModule (copy), FnResult2 (copy)
	BeforeEachFunction(function()
		-- upvalues: FnResult1 (upval), FnResult (upval)
		FnResult1.mockReset()
		FnResult.mockClear()
	end)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	ItFunction("SHOULD build nested component from template with no inputs", function()
		-- upvalues: FnResult1 (upval), BuildNestedComponentPropModule (upval), config1 (upval), ExpectFunction (upval), Roblox_component (upval)
		FnResult1.mockReturnValueOnce({ componentType = "Button", props = {} })
		local t = {}
		local t1 = {}
		local Literal, Literal2 = BuildNestedComponentPropModule("literal", { roblox_component = "TestRCT" }, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config1)
		ExpectFunction(FnResult1).toHaveBeenCalledWith(Roblox_component, ExpectFunction.any("function"), ExpectFunction.any("table"), nil, nil, nil, nil, "TestRCT")
		ExpectFunction(Literal.componentType).toBe("Button")
		ExpectFunction(Literal2).toBe("NestedComponentConfig")
		local CallEntry = FnResult1.mock.calls[1][2]
		local CallEntryResult = if typeof(CallEntry) == "function" then CallEntry(false) else CallEntry
		ExpectFunction(CallEntryResult).toEqual({})
		ExpectFunction(table.isfrozen(CallEntryResult)).toBe(true)
	end)
	ItFunction("SHOULD handle binding_path inputs from inputData", function()
		-- upvalues: FnResult1 (upval), FnResult (upval), config (upval), Roblox_component (upval), BuildNestedComponentPropModule (upval), config1 (upval), ExpectFunction (upval)
		FnResult1.mockReturnValueOnce({ componentType = "Button" })
		FnResult.mockReturnValueOnce(config)
		local t = {}
		local config2 = { button = { text = "Dynamic Label" } }
		BuildNestedComponentPropModule("literal", {
			roblox_component = Roblox_component,
			inputs = {
				label = { kind = { type = "binding_path", value = "button.text" } }
			}
		}, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: config2 (copy)
			return config2
		end, config1)
		local CallEntry = FnResult1.mock.calls[1][2]
		ExpectFunction((if typeof(CallEntry) == "function" then CallEntry(false) else CallEntry).label).toBe("Dynamic Label")
	end)
	ItFunction("SHOULD still build the nested component when binding_path is not found in inputData", function()
		-- upvalues: FnResult1 (upval), BuildNestedComponentPropModule (upval), config1 (upval), ExpectFunction (upval)
		local config = {
			roblox_component = "BUTTON",
			inputs = {
				label = { kind = { type = "binding_path", value = "missing.path" } }
			}
		}
		FnResult1.mockReturnValueOnce({ componentType = "Button" })
		local t = {}
		local t1 = {}
		ExpectFunction((BuildNestedComponentPropModule("literal", config, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config1))).toEqual({ componentType = "Button" })
	end)
	DescribeFunction("conditional nested component", function()
		-- upvalues: ItFunction (upval), FnResult1 (upval), FnResult (upval), SduiMockUtilitiesModule (upval), BuildNestedComponentPropModule (upval), config1 (upval), ExpectFunction (upval)
		ItFunction("SHOULD select nested component based on comparison condition", function()
			-- upvalues: FnResult1 (upval), FnResult (upval), SduiMockUtilitiesModule (upval), BuildNestedComponentPropModule (upval), config1 (upval), ExpectFunction (upval)
			FnResult1.mockReturnValue({ componentType = "Button" })
			local config = {
				kind = { value = { shared = { component_type = "BUTTON" } } }
			}
			local config2 = {
				kind = { value = { shared = { component_type = "ICON" } } }
			}
			FnResult.mockImplementation(function(p1)
				-- upvalues: config (copy), config2 (copy)
				return if p1 == config then config elseif p1 == config2 then config2 else nil
			end)
			local t = {}
			local config3 = { type = "button" }
			local Conditional, Conditional2 = BuildNestedComponentPropModule("conditional", SduiMockUtilitiesModule.createMockConditionalOptions({
				SduiMockUtilitiesModule.createMockNestedComponentConditionalOption(SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "type", "button", nil).condition, config),
				SduiMockUtilitiesModule.createMockNestedComponentConditionalOption(SduiMockUtilitiesModule.createMockComparisonConditionOption("OP_E", "type", "icon", nil).condition, config2)
			}), function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: config3 (copy)
				return config3
			end, config1)
			ExpectFunction(Conditional2).toBe("PropSignal")
			ExpectFunction((typeof(Conditional))).toBe("function")
			local ConditionalResult = Conditional(false)
			ExpectFunction(ConditionalResult.isNestedComponentConfig).toBe(true)
			ExpectFunction(ConditionalResult.data).toBeDefined()
		end)
		ItFunction("SHOULD handle is_null condition for optional nested component", function()
			-- upvalues: FnResult (upval), FnResult1 (upval), SduiMockUtilitiesModule (upval), BuildNestedComponentPropModule (upval), config1 (upval), ExpectFunction (upval)
			local config = {
				kind = { value = { shared = { component_type = "PLACEHOLDER" } } }
			}
			local config2 = {
				kind = { value = { shared = { component_type = "AVATAR" } } }
			}
			FnResult.mockImplementation(function(p1)
				-- upvalues: config (copy), config2 (copy)
				return if p1 == config then config elseif p1 == config2 then config2 else nil
			end)
			FnResult1.mockImplementation(function(p1)
				-- upvalues: config (copy), config2 (copy)
				return if p1 == config then { componentType = "Placeholder" } elseif p1 == config2 then { componentType = "Avatar" } else nil
			end)
			local MockConditionalOptions = SduiMockUtilitiesModule.createMockConditionalOptions({
				SduiMockUtilitiesModule.createMockNestedComponentConditionalOption(SduiMockUtilitiesModule.createMockIsNullConditionOption("avatarUrl", nil).condition, config),
				SduiMockUtilitiesModule.createMockNestedComponentConditionalOption(SduiMockUtilitiesModule.createMockIsNotNullConditionOption("avatarUrl", nil).condition, config2)
			})
			local t = {}
			local t1 = {}
			ExpectFunction(BuildNestedComponentPropModule("conditional", MockConditionalOptions, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, config1)(false).data.componentType).toBe("Placeholder")
			local t2 = {}
			local config3 = { avatarUrl = "https://example.com/avatar.png" }
			ExpectFunction(BuildNestedComponentPropModule("conditional", MockConditionalOptions, function()
				-- upvalues: t2 (copy)
				return t2
			end, function()
				-- upvalues: config3 (copy)
				return config3
			end, config1)(false).data.componentType).toBe("Avatar")
		end)
	end)
	DescribeFunction("inline_component (FFlagSduiInlineNestedComponentSchema)", function()
		-- upvalues: ItFunction (upval), FnResult1 (upval), SduiMockUtilitiesModule (upval), BuildNestedComponentPropModule (upval), config1 (upval), ExpectFunction (upval), FnResult (upval), Roblox_component (upval)
		ItFunction("SHOULD use inline_component as the template when provided", function()
			-- upvalues: FnResult1 (upval), SduiMockUtilitiesModule (upval), BuildNestedComponentPropModule (upval), config1 (upval), ExpectFunction (upval), FnResult (upval)
			FnResult1.mockReturnValueOnce({ componentType = "Inline" })
			local INLINETYPE = SduiMockUtilitiesModule.createMockInlineComponent("INLINE_TYPE")
			local t = {}
			local t1 = {}
			BuildNestedComponentPropModule("literal", { inline_component = INLINETYPE }, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, config1)
			ExpectFunction(FnResult1.mock.calls[1][1]).toBe(INLINETYPE)
			ExpectFunction(FnResult).never.toHaveBeenCalled()
		end)
		ItFunction("SHOULD pass the parent's dataBindingSources as dataBindingSourcesOverride", function()
			-- upvalues: FnResult1 (upval), SduiMockUtilitiesModule (upval), BuildNestedComponentPropModule (upval), config1 (upval), ExpectFunction (upval)
			FnResult1.mockReturnValueOnce({ componentType = "Inline" })
			local config = { someAlias = { entity = "value" } }
			
			local function v44()
				-- upvalues: config (copy)
				return config
			end
			
			local t = {}
			BuildNestedComponentPropModule("literal", {
				inline_component = SduiMockUtilitiesModule.createMockInlineComponent("INLINE_TYPE")
			}, v44, function()
				-- upvalues: t (copy)
				return t
			end, config1)
			ExpectFunction(FnResult1.mock.calls[1][6]).toBe(v44)
		end)
		ItFunction("SHOULD NOT pass dataBindingSourcesOverride for the roblox_component (RCT) path", function()
			-- upvalues: FnResult1 (upval), FnResult (upval), Roblox_component (upval), BuildNestedComponentPropModule (upval), config1 (upval), ExpectFunction (upval)
			FnResult1.mockReturnValueOnce({ componentType = "Button" })
			FnResult.mockReturnValueOnce(Roblox_component)
			local t = {}
			local t1 = {}
			BuildNestedComponentPropModule("literal", { roblox_component = "SOME_ROBLOX_COMPONENT_ID" }, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, config1)
			ExpectFunction(FnResult1).toHaveBeenCalledWith(Roblox_component, ExpectFunction.any("function"), config1, nil, nil, nil, nil, "SOME_ROBLOX_COMPONENT_ID")
		end)
	end)
	DescribeFunction("translation inputs (FFlagSduiLocalizedLiterals)", function()
		-- upvalues: ItFunction (upval), FnResult1 (upval), FnResult (upval), Roblox_component (upval), config (upval), SduiMockUtilitiesModule (upval), FnResult2 (upval), BuildNestedComponentPropModule (upval), config1 (upval), ExpectFunction (upval)
		ItFunction("SHOULD resolve translation input via resolveLocalizedLiteral", function()
			-- upvalues: FnResult1 (upval), FnResult (upval), Roblox_component (upval), config (upval), SduiMockUtilitiesModule (upval), FnResult2 (upval), BuildNestedComponentPropModule (upval), config1 (upval), ExpectFunction (upval)
			FnResult1.mockReturnValueOnce({ componentType = "Text" })
			FnResult.mockImplementation(function()
				-- upvalues: Roblox_component (upval)
				return Roblox_component
			end)
			FnResult.mockReturnValueOnce(config)
			local config2 = {
				namespace = "Feature.GameDetails",
				key = "Label.Genre",
				mapKey = "abc123"
			}
			local config3 = {
				roblox_component = Roblox_component,
				inputs = {
					label_text = SduiMockUtilitiesModule.createMockInputForNestedComponent("translation", config2)
				}
			}
			FnResult2.mockReturnValueOnce("Genre")
			local t = {}
			local t1 = {}
			BuildNestedComponentPropModule("literal", config3, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, config1)
			local CallEntry = FnResult1.mock.calls[1][2]
			ExpectFunction((if typeof(CallEntry) == "function" then CallEntry(false) else CallEntry).label_text).toBe("Genre")
			ExpectFunction(FnResult2).toHaveBeenCalledWith(config2, config1)
		end)
	end)
end)