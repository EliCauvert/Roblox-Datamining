local Parent = script:FindFirstAncestor("ArgCheck").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local AssertFunction = require(Parent.ArgCheck.argCheck).assert
local IsEnabledFunction = require(Parent.ArgCheck.argCheck).isEnabled
local ExpectEqualFunction = require(Parent.ArgCheck.argCheck).expectEqual
local ExpectInTypesFunction = require(Parent.ArgCheck.argCheck).expectInTypes
local ExpectNonEmptyStringFunction = require(Parent.ArgCheck.argCheck).expectNonEmptyString
local ExpectNonNegativeNumberFunction = require(Parent.ArgCheck.argCheck).expectNonNegativeNumber
local ExpectNotNilFunction = require(Parent.ArgCheck.argCheck).expectNotNil
local ExpectTypeFunction = require(Parent.ArgCheck.argCheck).expectType
local ExpectTypeOrNilFunction = require(Parent.ArgCheck.argCheck).expectTypeOrNil
local MatchesInterfaceFunction = require(Parent.ArgCheck.argCheck).matchesInterface
local RepresentsIntegerFunction = require(Parent.ArgCheck.argCheck).representsInteger
local WrapFunction = require(Parent.ArgCheck.argCheck).wrap
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
local v1 = _G

local function _(p1)
	-- upvalues: v1 (copy)
	v1.__TESTEZ_RUNNING_TEST__ = p1
end

AfterEachFunction(function()
	-- upvalues: v1 (copy)
	v1.__TESTEZ_RUNNING_TEST__ = nil
end)

local _ = function(FFlagDebugLuaArgCheck)
	-- upvalues: v1 (copy), DefaultHostFlagsModule (copy), Callback (copy)
	v1.__TESTEZ_RUNNING_TEST__ = nil
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagDebugLuaArgCheck = FFlagDebugLuaArgCheck
	Callback({ flags = DefaultHostFlagsModuleResult })
end

DescribeFunction("disabled (flag off, global unset)", function()
	-- upvalues: ItFunction (copy), v1 (copy), DefaultHostFlagsModule (copy), Callback (copy), ExpectFunction (copy), IsEnabledFunction (copy), ExpectTypeFunction (copy), ExpectNotNilFunction (copy), MatchesInterfaceFunction (copy), AssertFunction (copy), WrapFunction (copy)
	ItFunction("SHOULD return every value without checking", function()
		-- upvalues: v1 (upval), DefaultHostFlagsModule (upval), Callback (upval), ExpectFunction (upval), IsEnabledFunction (upval), ExpectTypeFunction (upval), ExpectNotNilFunction (upval), MatchesInterfaceFunction (upval), AssertFunction (upval)
		v1.__TESTEZ_RUNNING_TEST__ = nil
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDebugLuaArgCheck = false
		Callback({ flags = DefaultHostFlagsModuleResult })
		ExpectFunction(IsEnabledFunction()).toBe(false)
		ExpectFunction(ExpectTypeFunction(1, "string", "x")).toBe(1)
		ExpectFunction(ExpectNotNilFunction(nil, "x")).toBe(nil)
		ExpectFunction(MatchesInterfaceFunction(1, "string", "x")).toBe(1)
		ExpectFunction(function()
			-- upvalues: AssertFunction (upval)
			AssertFunction(false, "never raised")
		end).never.toThrow()
	end)
	ItFunction("SHOULD make wrap return a stub that passes", function()
		-- upvalues: v1 (upval), DefaultHostFlagsModule (upval), Callback (upval), WrapFunction (upval), ExpectFunction (upval)
		v1.__TESTEZ_RUNNING_TEST__ = nil
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDebugLuaArgCheck = false
		Callback({ flags = DefaultHostFlagsModuleResult })
		local Flag = false
		ExpectFunction((WrapFunction(function()
			-- upvalues: Flag (ref)
			Flag = true
			
			return false, "bad"
		end)())).toBe(true)
		ExpectFunction(Flag).toBe(false)
	end)
end)
DescribeFunction("enabled", function()
	-- upvalues: v1 (copy), DefaultHostFlagsModule (copy), Callback (copy), ItFunction (copy), ExpectFunction (copy), IsEnabledFunction (copy), AssertFunction (copy), ExpectTypeFunction (copy), ExpectTypeOrNilFunction (copy), ExpectInTypesFunction (copy), ExpectNonNegativeNumberFunction (copy), ExpectNonEmptyStringFunction (copy), ExpectEqualFunction (copy), RepresentsIntegerFunction (copy), ExpectNotNilFunction (copy), WrapFunction (copy), MatchesInterfaceFunction (copy)
	local function _(FFlagDebugLuaArgCheck)
		-- upvalues: v1 (upval), DefaultHostFlagsModule (upval), Callback (upval)
		v1.__TESTEZ_RUNNING_TEST__ = nil
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDebugLuaArgCheck = FFlagDebugLuaArgCheck
		Callback({ flags = DefaultHostFlagsModuleResult })
		
		if not FFlagDebugLuaArgCheck then
			v1.__TESTEZ_RUNNING_TEST__ = true
		end
	end
	
	ItFunction("SHOULD check WHEN the debug flag is on", function()
		-- upvalues: v1 (upval), DefaultHostFlagsModule (upval), Callback (upval), ExpectFunction (upval), IsEnabledFunction (upval), AssertFunction (upval)
		v1.__TESTEZ_RUNNING_TEST__ = nil
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDebugLuaArgCheck = true
		Callback({ flags = DefaultHostFlagsModuleResult })
		ExpectFunction(IsEnabledFunction()).toBe(true)
		ExpectFunction(function()
			-- upvalues: AssertFunction (upval)
			AssertFunction(false, "boom")
		end).toThrow("boom")
	end)
	ItFunction("SHOULD check WHEN the global is any truthy value (as lua-apps) and the debug flag is off", function()
		-- upvalues: v1 (upval), DefaultHostFlagsModule (upval), Callback (upval), ExpectFunction (upval), IsEnabledFunction (upval), ExpectTypeFunction (upval)
		v1.__TESTEZ_RUNNING_TEST__ = nil
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDebugLuaArgCheck = false
		Callback({ flags = DefaultHostFlagsModuleResult })
		v1.__TESTEZ_RUNNING_TEST__ = true
		ExpectFunction(IsEnabledFunction()).toBe(true)
		v1.__TESTEZ_RUNNING_TEST__ = "true"
		ExpectFunction(IsEnabledFunction()).toBe(true)
		ExpectFunction(function()
			-- upvalues: ExpectTypeFunction (upval)
			ExpectTypeFunction(1, "string", "x")
		end).toThrow("expects x to be a string! it was: number")
	end)
	ItFunction("SHOULD stay off WHEN the global is nil, as under our test configs", function()
		-- upvalues: v1 (upval), DefaultHostFlagsModule (upval), Callback (upval), ExpectFunction (upval), IsEnabledFunction (upval)
		v1.__TESTEZ_RUNNING_TEST__ = nil
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDebugLuaArgCheck = false
		Callback({ flags = DefaultHostFlagsModuleResult })
		v1.__TESTEZ_RUNNING_TEST__ = nil
		ExpectFunction(IsEnabledFunction()).toBe(false)
	end)
	ItFunction("SHOULD pass valid values through each member", function()
		-- upvalues: v1 (upval), DefaultHostFlagsModule (upval), Callback (upval), ExpectFunction (upval), ExpectTypeFunction (upval), ExpectTypeOrNilFunction (upval), ExpectInTypesFunction (upval), ExpectNonNegativeNumberFunction (upval), ExpectNonEmptyStringFunction (upval), ExpectEqualFunction (upval), RepresentsIntegerFunction (upval)
		v1.__TESTEZ_RUNNING_TEST__ = nil
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDebugLuaArgCheck = true
		Callback({ flags = DefaultHostFlagsModuleResult })
		ExpectFunction(ExpectTypeFunction("a", "string", "x")).toBe("a")
		ExpectFunction(ExpectTypeOrNilFunction(nil, "string", "x")).toBe(nil)
		ExpectFunction(ExpectInTypesFunction(1, { "string", "number" }, "x")).toBe(1)
		ExpectFunction(ExpectNonNegativeNumberFunction(0, "x")).toBe(0)
		ExpectFunction(ExpectNonEmptyStringFunction("a", "x")).toBe("a")
		ExpectFunction(ExpectEqualFunction(2, 2, "x")).toBe(2)
		ExpectFunction(RepresentsIntegerFunction("3", "x")).toBe("3")
	end)
	ItFunction("SHOULD throw a named message for each invalid value", function()
		-- upvalues: v1 (upval), DefaultHostFlagsModule (upval), Callback (upval), ExpectFunction (upval), ExpectNotNilFunction (upval), ExpectInTypesFunction (upval), ExpectNonNegativeNumberFunction (upval), ExpectNonEmptyStringFunction (upval), ExpectEqualFunction (upval), RepresentsIntegerFunction (upval)
		v1.__TESTEZ_RUNNING_TEST__ = nil
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDebugLuaArgCheck = true
		Callback({ flags = DefaultHostFlagsModuleResult })
		ExpectFunction(function()
			-- upvalues: ExpectNotNilFunction (upval)
			ExpectNotNilFunction(nil, "x")
		end).toThrow("expects x to be not nil!")
		ExpectFunction(function()
			-- upvalues: ExpectInTypesFunction (upval)
			ExpectInTypesFunction(true, { "string" }, "x")
		end).toThrow("expects x to be one of expectedTypes! it was: boolean")
		ExpectFunction(function()
			-- upvalues: ExpectNonNegativeNumberFunction (upval)
			ExpectNonNegativeNumberFunction(-1, "x")
		end).toThrow("expects x to be a non-negative number!")
		ExpectFunction(function()
			-- upvalues: ExpectNonEmptyStringFunction (upval)
			ExpectNonEmptyStringFunction("", "x")
		end).toThrow("expects x to be a non-empty string!")
		ExpectFunction(function()
			-- upvalues: ExpectEqualFunction (upval)
			ExpectEqualFunction(1, 2, "x")
		end).toThrow("expects x to equal 2! it was: 1")
		ExpectFunction(function()
			-- upvalues: RepresentsIntegerFunction (upval)
			RepresentsIntegerFunction("1.5", "x")
		end).toThrow("expects x to represent an integer!")
	end)
	ItFunction("SHOULD keep the wrapped function", function()
		-- upvalues: v1 (upval), DefaultHostFlagsModule (upval), Callback (upval), ExpectFunction (upval), WrapFunction (upval)
		v1.__TESTEZ_RUNNING_TEST__ = nil
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDebugLuaArgCheck = true
		Callback({ flags = DefaultHostFlagsModuleResult })
		
		local function validate()
			return false, "bad"
		end
		
		ExpectFunction(WrapFunction(validate)).toBe(validate)
	end)
	ItFunction("SHOULD match lists, dicts, required keys and named dependencies", function()
		-- upvalues: v1 (upval), DefaultHostFlagsModule (upval), Callback (upval), ExpectFunction (upval), MatchesInterfaceFunction (upval)
		v1.__TESTEZ_RUNNING_TEST__ = nil
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDebugLuaArgCheck = true
		Callback({ flags = DefaultHostFlagsModuleResult })
		local config = {
			Tree = {
				value = "string",
				leaves = { "integer" },
				branches = { "Tree" },
				_required = { value = true }
			}
		}
		local config1 = {
			value = "a",
			leaves = { 1, 2 },
			branches = { { value = "b" } }
		}
		ExpectFunction(MatchesInterfaceFunction(config1, "Tree", "tree", config)).toBe(config1)
		ExpectFunction(function()
			-- upvalues: MatchesInterfaceFunction (upval), config (copy)
			MatchesInterfaceFunction({ branches = {} }, "Tree", "tree", config)
		end).toThrow("expects tree.value to be a string!")
		ExpectFunction(function()
			-- upvalues: MatchesInterfaceFunction (upval), config (copy)
			MatchesInterfaceFunction({ value = "a", leaves = { 1.5 } }, "Tree", "tree", config)
		end).toThrow("expects tree.leaves[1] to represent an integer!")
	end)
end)