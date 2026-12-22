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
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory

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
local BuildContainerPropModule = require(script.Parent.buildContainerProp)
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

local function literalString(Value)
	return {
		kind = { type = "literal", value = Value },
		descriptor = { name = "StringProp", fullName = "StringProp" }
	}
end

local function literalInt(Value)
	return {
		kind = { type = "literal", value = Value },
		descriptor = { name = "Int32Prop", fullName = "Int32Prop" }
	}
end

DescribeFunction("buildContainerProp", function()
	-- upvalues: AfterAllFunction (copy), Jest (copy), DescribeFunction (copy), ItFunction (copy), GetPropBuilderModule (copy), BuildContainerPropModule (copy), ExpectFunction (copy), PropResultCategory (copy), literalString (copy), literalInt (copy)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	DescribeFunction("empty table", function()
		-- upvalues: ItFunction (upval), Jest (upval), GetPropBuilderModule (upval), BuildContainerPropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
		ItFunction("SHOULD return empty table as Literal", function()
			-- upvalues: Jest (upval), GetPropBuilderModule (upval), BuildContainerPropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
			local t = {}
			local t1 = {}
			local ContainerPropModule, ContainerPropModule2 = BuildContainerPropModule(nil, {}, function()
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
			ExpectFunction(ContainerPropModule2).toBe(PropResultCategory.Literal)
			ExpectFunction((typeof(ContainerPropModule))).toBe("table")
			ExpectFunction((next(ContainerPropModule))).toBeNil()
		end)
	end)
	DescribeFunction("map-like table dispatch", function()
		-- upvalues: ItFunction (upval), Jest (upval), GetPropBuilderModule (upval), literalString (upval), BuildContainerPropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
		ItFunction("SHOULD dispatch a map of named-message props through buildTableProp and resolve each value", function()
			-- upvalues: Jest (upval), GetPropBuilderModule (upval), literalString (upval), BuildContainerPropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
			local t = {}
			local t1 = {}
			local ContainerPropModule, ContainerPropModule2 = BuildContainerPropModule(nil, {
				confirm = literalString("PrimaryAction"),
				cancel = literalString("DismissAction")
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
			ExpectFunction(ContainerPropModule2).toBe(PropResultCategory.PropSignal)
			local Data = ContainerPropModule(false).data
			ExpectFunction((typeof(Data))).toBe("table")
			ExpectFunction(Data.confirm).toBe("PrimaryAction")
			ExpectFunction(Data.cancel).toBe("DismissAction")
		end)
	end)
	DescribeFunction("array-like table dispatch", function()
		-- upvalues: ItFunction (upval), Jest (upval), GetPropBuilderModule (upval), literalString (upval), literalInt (upval), BuildContainerPropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
		ItFunction("SHOULD dispatch an array of named-message props through buildRepeatedProp and preserve order", function()
			-- upvalues: Jest (upval), GetPropBuilderModule (upval), literalString (upval), literalInt (upval), BuildContainerPropModule (upval), ExpectFunction (upval), PropResultCategory (upval)
			local t = {}
			local t1 = {}
			local ContainerPropModule, ContainerPropModule2 = BuildContainerPropModule(nil, {
				literalString("first"),
				literalString("second"),
				(literalInt(99))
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
			ExpectFunction(ContainerPropModule2).toBe(PropResultCategory.PropSignal)
			local Data = ContainerPropModule(false).data
			ExpectFunction(Data[1]).toBe("first")
			ExpectFunction(Data[2]).toBe("second")
			ExpectFunction(Data[3]).toBe(99)
		end)
	end)
	DescribeFunction("registry integration", function()
		-- upvalues: ItFunction (upval), ExpectFunction (upval), GetPropBuilderModule (upval), BuildContainerPropModule (upval)
		ItFunction("SHOULD be reachable through getPropBuilder('ContainerProp') when the flag is enabled", function()
			-- upvalues: ExpectFunction (upval), GetPropBuilderModule (upval), BuildContainerPropModule (upval)
			ExpectFunction(GetPropBuilderModule("ContainerProp")).toBe(BuildContainerPropModule)
		end)
	end)
end)