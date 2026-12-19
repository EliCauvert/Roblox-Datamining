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
require(SduiBuilder.SduiClientBindingBuilder)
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

local function idProp(Value)
	return {
		kind = { type = "literal", value = Value },
		descriptor = { name = "Int32Prop", fullName = "Int32Prop" }
	}
end

local _ = function(p1)
	-- upvalues: GetPropBuilderModule (copy), config (copy)
	local t = {}
	
	return GetPropBuilderModule("ArrayOfNumericAvatarProp", true)("binding_path", "avatars", function()
		-- upvalues: t (copy)
		return t
	end, p1, config)
end

DescribeFunction("ArrayOfNumericAvatarProp", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), GetPropBuilderModule (copy), SduiBuilder (copy), idProp (copy), config (copy)
	ItFunction("SHOULD be a core builder, found with no registration", function()
		-- upvalues: ExpectFunction (upval), GetPropBuilderModule (upval), SduiBuilder (upval)
		ExpectFunction(GetPropBuilderModule("ArrayOfNumericAvatarProp", true)).toBe(require(SduiBuilder.PropBuilder.buildNumericAvatarsProp))
	end)
	ItFunction("SHOULD convert a binding_path and return the last parse for unchanged data, and parse again on a change", function()
		-- upvalues: idProp (upval), GetPropBuilderModule (upval), config (upval), ExpectFunction (upval)
		local config1 = { avatars = { idProp(1), (idProp("2")) } }
		local t = {}
		local BindingPath = GetPropBuilderModule("ArrayOfNumericAvatarProp", true)("binding_path", "avatars", function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: config1 (ref)
			return config1
		end, config)
		local Data = BindingPath(false).data
		local Data1 = BindingPath(false).data
		ExpectFunction(Data).toEqual({ { userId = 1 }, { userId = 2 } })
		ExpectFunction((rawequal(Data, Data1))).toBe(true)
		config1 = { avatars = { idProp(1), (idProp(3)) } }
		ExpectFunction(BindingPath(false).data).toEqual({ { userId = 1 }, { userId = 3 } })
	end)
	ItFunction("SHOULD convert the array_map arm, and return the same PropSignal for unchanged entries", function()
		-- upvalues: GetPropBuilderModule (upval), idProp (upval), config (upval), ExpectFunction (upval)
		local t = {}
		local t1 = {}
		local ArrayMap = GetPropBuilderModule("ArrayOfNumericAvatarProp", true)("array_map", {
			kind = { type = "literal", value = { items = { {}, {} } } },
			item_hydration_specs = {},
			field_map = { userId = idProp(7) }
		}, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config)
		ExpectFunction(ArrayMap(false).data).toEqual({ { userId = 7 }, { userId = 7 } })
		ExpectFunction((rawequal(ArrayMap(false), ArrayMap(false)))).toBe(true)
	end)
	ItFunction("SHOULD convert a literal, and return the same parse for two reads", function()
		-- upvalues: GetPropBuilderModule (upval), idProp (upval), config (upval), ExpectFunction (upval)
		local t = {}
		local t1 = {}
		local Literal = GetPropBuilderModule("ArrayOfNumericAvatarProp", true)("literal", { array = { idProp(5), (idProp(6)) } }, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config)
		local Data = Literal(false).data
		ExpectFunction(Data).toEqual({ { userId = 5 }, { userId = 6 } })
		ExpectFunction((rawequal(Data, Literal(false).data))).toBe(true)
	end)
	ItFunction("SHOULD return the same parse for two reads of a conditional whose chosen option is a literal", function()
		-- upvalues: GetPropBuilderModule (upval), idProp (upval), config (upval), ExpectFunction (upval)
		local t = {}
		local t1 = {}
		local Conditional = GetPropBuilderModule("ArrayOfNumericAvatarProp", true)("conditional", {
			options = {
				{
					kind = { type = "literal", value = { array = { (idProp(8)) } } },
					descriptor = {
						name = "ArrayOfNumericAvatarProp",
						fullName = "ArrayOfNumericAvatarProp"
					}
				}
			}
		}, function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: t1 (copy)
			return t1
		end, config)
		ExpectFunction(Conditional(false).data).toEqual({ { userId = 8 } })
		ExpectFunction((rawequal(Conditional(false).data, Conditional(false).data))).toBe(true)
	end)
	ItFunction("SHOULD convert a conditional whose chosen option is a binding_path", function()
		-- upvalues: GetPropBuilderModule (upval), idProp (upval), config (upval), ExpectFunction (upval)
		local ArrayOfNumericAvatarProp = GetPropBuilderModule("ArrayOfNumericAvatarProp", true)
		local t = {}
		
		local function v27()
			-- upvalues: t (copy)
			return t
		end
		
		local config1 = { avatars = { (idProp(4)) } }
		ExpectFunction(ArrayOfNumericAvatarProp("conditional", {
			options = {
				{
					kind = { type = "binding_path", value = "avatars" },
					descriptor = {
						name = "ArrayOfNumericAvatarProp",
						fullName = "ArrayOfNumericAvatarProp"
					}
				}
			}
		}, v27, function()
			-- upvalues: config1 (copy)
			return config1
		end, config)(false).data).toEqual({ { userId = 4 } })
	end)
	ItFunction("SHOULD drop an entry that is no number, and keep the presence of a table entry", function()
		-- upvalues: idProp (upval), GetPropBuilderModule (upval), config (upval), ExpectFunction (upval)
		local config1 = { avatars = { idProp("x"), (idProp(9)) } }
		local t = {}
		ExpectFunction(GetPropBuilderModule("ArrayOfNumericAvatarProp", true)("binding_path", "avatars", function()
			-- upvalues: t (copy)
			return t
		end, function()
			-- upvalues: config1 (copy)
			return config1
		end, config)(false).data).toEqual({ { userId = 9 } })
	end)
end)