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

local _ = function(Callback)
	return if typeof(Callback) == "function" then Callback(false).data else Callback
end

local config = {
	name = "Test Badge",
	description = "Pro Badge",
	awardedDate = "2024-01-01"
}
local Signal = SignalsModule.createSignal(nil)
local FnResult = Jest.fn(function(p1)
	-- upvalues: SignalsModule (copy), Signal (copy), config (copy)
	return if p1 == "missing-data" then {
		data = SignalsModule.createSignal(nil),
		status = SignalsModule.createSignal("NotReady")
	} elseif p1 == "delayed-data" then {
		data = Signal,
		status = SignalsModule.createSignal("NotReady")
	} else {
		data = SignalsModule.createSignal(config),
		status = SignalsModule.createSignal("Ready")
	}
end)
JestGlobalsModule.beforeEach(function()
	-- upvalues: CreateDataHydrationMockModule (copy), Jest (copy), FnResult (copy)
	CreateDataHydrationMockModule.installDataHydrationMock(function()
		-- upvalues: CreateDataHydrationMockModule (upval), Jest (upval), FnResult (upval)
		return CreateDataHydrationMockModule.createDataHydrationMock({
			Badges = {
				getBadgeInfoStore = Jest.fn(function()
					-- upvalues: FnResult (upval)
					return { getBadgeInfo = FnResult }
				end)
			}
		})
	end)
end)
local BuildStringPropModule = require(script.Parent.buildStringProp)
local config1 = {
	appPage = "TestPage",
	debugName = "TestComponent",
	getTemplateForRobloxComponent = Jest.fn(),
	getPropBuilder = Jest.fn(),
	resolveLocalizedLiteral = Jest.fn()
}
DescribeFunction("buildStringProp", function()
	-- upvalues: AfterAllFunction (copy), Jest (copy), ItFunction (copy), BuildStringPropModule (copy), config1 (copy), ExpectFunction (copy), PropResultCategory (copy), SduiMockUtilitiesModule (copy)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	ItFunction("SHOULD handle literal values (delegate to buildDefaultProp)", function()
		-- upvalues: BuildStringPropModule (upval), config1 (upval), ExpectFunction (upval), PropResultCategory (upval)
		local t = {}
		local t1 = {}
		local Literal, Literal2 = BuildStringPropModule("literal", "test value", function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config1)
		ExpectFunction(if typeof(Literal) == "function" then Literal(false).data else Literal).toBe("test value")
		ExpectFunction(Literal2 == PropResultCategory.Literal or (Literal2 == PropResultCategory.PropSignal or Literal2 == nil)).toBe(true)
	end)
	ItFunction("SHOULD handle binding_path values in input data (delegate to buildDefaultProp)", function()
		-- upvalues: BuildStringPropModule (upval), config1 (upval), ExpectFunction (upval), PropResultCategory (upval)
		local t = {}
		local config = { game = { name = "test name" } }
		local BindingPath, BindingPath2 = BuildStringPropModule("binding_path", "game.name", function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: config (copy)
			return config
		end, config1)
		ExpectFunction(if typeof(BindingPath) == "function" then BindingPath(false).data else BindingPath).toBe("test name")
		ExpectFunction(BindingPath2 == PropResultCategory.Literal or (BindingPath2 == PropResultCategory.PropSignal or BindingPath2 == nil)).toBe(true)
	end)
	ItFunction("SHOULD error for format type with no args", function()
		-- upvalues: BuildStringPropModule (upval), config1 (upval), ExpectFunction (upval)
		ExpectFunction((pcall(function()
			-- upvalues: BuildStringPropModule (upval), config1 (upval)
			local t = {}
			local t1 = {}
			
			return BuildStringPropModule("format", { str = "Hello World" }, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, config1)
		end))).toBe(false)
	end)
	ItFunction("SHOULD handle format string with literal args", function()
		-- upvalues: SduiMockUtilitiesModule (upval), BuildStringPropModule (upval), config1 (upval), ExpectFunction (upval)
		local t = {}
		local t1 = {}
		local Format = BuildStringPropModule("format", {
			str = "Hello {name}, you are {age} years old",
			args = {
				name = { kind = SduiMockUtilitiesModule.createLiteralKind("John") },
				age = { kind = SduiMockUtilitiesModule.createLiteralKind("25") }
			}
		}, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config1)
		ExpectFunction(if typeof(Format) == "function" then Format(false).data else Format).toBe("Hello John, you are 25 years old")
	end)
	ItFunction("SHOULD create computed signal for format string with binding_path from hydration", function()
		-- upvalues: SduiMockUtilitiesModule (upval), BuildStringPropModule (upval), config1 (upval), ExpectFunction (upval), PropResultCategory (upval)
		local config = { badge = { contentType = "badge", id = "123" } }
		local t = {}
		local Format, Format2 = BuildStringPropModule("format", {
			str = "Badge: {badgeName}",
			args = {
				badgeName = {
					kind = SduiMockUtilitiesModule.createBindingPathKind("badge.name")
				}
			}
		}, function()
			-- upvalues: config (copy)
			return config
		end, function()
			-- upvalues: t (copy)
			return t
		end, config1)
		ExpectFunction((typeof(Format))).toBe("function")
		ExpectFunction(Format2).toBe(PropResultCategory.PropSignal)
		ExpectFunction(Format(false).data).toBe("Badge: Test Badge")
	end)
	ItFunction("SHOULD apply propParser to formatted string", function()
		-- upvalues: BuildStringPropModule (upval), SduiMockUtilitiesModule (upval), config1 (upval), ExpectFunction (upval)
		local t = {}
		local t1 = {}
		local Format = BuildStringPropModule("format", {
			str = "hello world {abc}",
			args = {
				abc = { kind = SduiMockUtilitiesModule.createLiteralKind("b") }
			}
		}, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config1, nil, function(Text: string): string
			return string.upper(Text)
		end)
		ExpectFunction(if typeof(Format) == "function" then Format(false).data else Format).toBe("HELLO WORLD B")
	end)
	ItFunction("SHOULD error when format string is missing", function()
		-- upvalues: BuildStringPropModule (upval), config1 (upval), ExpectFunction (upval)
		ExpectFunction((pcall(function()
			-- upvalues: BuildStringPropModule (upval), config1 (upval)
			local t = {}
			local t1 = {}
			
			return BuildStringPropModule("format", { str = "" }, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, config1)
		end))).toBe(false)
	end)
	ItFunction("SHOULD have nil result for format string with binding_path from hydration when binding is nil", function()
		-- upvalues: SduiMockUtilitiesModule (upval), BuildStringPropModule (upval), config1 (upval), ExpectFunction (upval), PropResultCategory (upval)
		local config = { badge = { contentType = "badge", id = "missing-data" } }
		local t = {}
		local Format, Format2 = BuildStringPropModule("format", {
			str = "Badge: {badgeName}",
			args = {
				badgeName = {
					kind = SduiMockUtilitiesModule.createBindingPathKind("badge.name")
				}
			}
		}, function()
			-- upvalues: config (copy)
			return config
		end, function()
			-- upvalues: t (copy)
			return t
		end, config1)
		ExpectFunction((typeof(Format))).toBe("function")
		ExpectFunction(Format2).toBe(PropResultCategory.PropSignal)
		ExpectFunction(Format(false).data).toBe(nil)
	end)
end)