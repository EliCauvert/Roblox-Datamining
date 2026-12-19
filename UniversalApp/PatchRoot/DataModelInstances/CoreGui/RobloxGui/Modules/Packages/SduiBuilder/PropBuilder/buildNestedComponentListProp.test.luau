local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local BeforeEachFunction = JestGlobalsModule.beforeEach
local Callback1 = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback1 (copy)
	Callback1()
end)
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory
local List = {}
local Callback = nil
Jest.mock(SduiBuilder.PropBuilder.buildLazyNestedComponentListProp, function()
	-- upvalues: List (copy), Callback (ref)
	return function(...)
		-- upvalues: List (upval), Callback (upval)
		table.insert(List, { ... })
		
		return if Callback then Callback(...) else nil
	end
end)
local BuildNestedComponentListPropModule = require(script.Parent.buildNestedComponentListProp)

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
	getPropBuilder = Jest.fn()
}
DescribeFunction("buildNestedComponentListProp", function()
	-- upvalues: BeforeEachFunction (copy), List (copy), Callback (ref), DescribeFunction (copy), ItFunction (copy), PropResultCategory (copy), BuildNestedComponentListPropModule (copy), config (copy), ExpectFunction (copy)
	BeforeEachFunction(function()
		-- upvalues: List (upval), Callback (upval)
		table.clear(List)
		Callback = nil
	end)
	DescribeFunction("delegation to buildLazyNestedComponentListProp", function()
		-- upvalues: ItFunction (upval), Callback (upval), PropResultCategory (upval), BuildNestedComponentListPropModule (upval), config (upval), ExpectFunction (upval), List (upval)
		ItFunction("SHOULD delegate array_map to lazy builder", function()
			-- upvalues: Callback (upval), PropResultCategory (upval), BuildNestedComponentListPropModule (upval), config (upval), ExpectFunction (upval), List (upval)
			Callback = function()
				-- upvalues: PropResultCategory (upval)
				return function()
					return { data = {} }
				end, PropResultCategory.PropSignal
			end
			
			local config1 = {
				roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE",
				binding_path = "items"
			}
			local t = {}
			local t1 = {}
			BuildNestedComponentListPropModule("array_map", config1, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, config, nil)
			ExpectFunction(#List).toBe(1)
			ExpectFunction(List[1][1]).toBe("array_map")
			ExpectFunction(List[1][2]).toBe(config1)
		end)
	end)
	DescribeFunction("category remapping", function()
		-- upvalues: ItFunction (upval), Callback (upval), PropResultCategory (upval), BuildNestedComponentListPropModule (upval), config (upval), ExpectFunction (upval)
		ItFunction("SHOULD reclassify PropSignal results as NestedComponentConfigListPropSignal", function()
			-- upvalues: Callback (upval), PropResultCategory (upval), BuildNestedComponentListPropModule (upval), config (upval), ExpectFunction (upval)
			local function v12()
				return { data = {} }
			end
			
			Callback = function()
				-- upvalues: v12 (copy), PropResultCategory (upval)
				return v12, PropResultCategory.PropSignal
			end
			
			local t = {}
			local t1 = {}
			local ArrayMap, ArrayMap2 = BuildNestedComponentListPropModule("array_map", {
				roblox_component = "ROBLOX_COMPONENT_TYPE_BADGES_SEE_ALL_TILE",
				binding_path = "items"
			}, function()
				-- upvalues: t (copy)
				return t
			end, function()
				-- upvalues: t1 (copy)
				return t1
			end, config, nil)
			ExpectFunction(ArrayMap).toBe(v12)
			ExpectFunction(ArrayMap2).toBe(PropResultCategory.NestedComponentConfigListPropSignal)
		end)
	end)
end)