local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
Jest.mock(SduiBuilder.SduiLogger, function()
	-- upvalues: Jest (copy)
	return { reportError = Jest.fn() }
end)
local GetPropBuilderModule = require(SduiBuilder.PropBuilder.getPropBuilder)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local config = {
	appPage = "TestPage",
	debugName = "TestComponent",
	getTemplateForRobloxComponent = Jest.fn(),
	getPropBuilder = GetPropBuilderModule,
	resolveLocalizedLiteral = Jest.fn()
}
local Keys = {
	kind = {
		type = "literal",
		value = {
			Confirm = {
				kind = { type = "literal", value = "KEY_CODE_RETURN" },
				descriptor = { name = "KeyCodeProp", fullName = "KeyCodeProp" }
			}
		}
	},
	descriptor = { name = "TableProp", fullName = "TableProp" }
}
local config1 = { actions = { keys = Keys } }

local function boundValue(p1)
	-- upvalues: GetPropBuilderModule (copy), config1 (copy), config (copy)
	local t = {}
	
	return GetPropBuilderModule(p1)("binding_path", "actions", function()
		-- upvalues: t (copy)
		return t
	end, function()
		-- upvalues: config1 (copy)
		return config1
	end, config)(false).data
end

DescribeFunction("applyParserToBinding", function()
	-- upvalues: ItFunction (copy), boundValue (copy), ExpectFunction (copy), GetPropBuilderModule (copy), Keys (copy), config (copy)
	ItFunction("SHOULD deliver the parsed { keys, events } on a bound FocusNavActions", function()
		-- upvalues: boundValue (upval), ExpectFunction (upval)
		local FocusNavActionsBoundProp = boundValue("FocusNavActionsBoundProp")
		ExpectFunction(FocusNavActionsBoundProp.keys[Enum.KeyCode.Return]).toBe("Confirm")
		ExpectFunction((typeof(FocusNavActionsBoundProp.events))).toBe("table")
	end)
	ItFunction("SHOULD leave the wrapper's own binding arm unparsed (the gap the layer closes)", function()
		-- upvalues: boundValue (upval), ExpectFunction (upval)
		ExpectFunction(boundValue("FocusNavActionsProp").keys.Confirm).toBe(Enum.KeyCode.Return)
	end)
	ItFunction("SHOULD parse a literal as the wrapper does", function()
		-- upvalues: GetPropBuilderModule (upval), Keys (upval), config (upval), ExpectFunction (upval)
		local t = {}
		local t1 = {}
		ExpectFunction(GetPropBuilderModule("FocusNavActionsBoundProp")("literal", { keys = Keys }, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config)(false).data.keys[Enum.KeyCode.Return]).toBe("Confirm")
	end)
end)