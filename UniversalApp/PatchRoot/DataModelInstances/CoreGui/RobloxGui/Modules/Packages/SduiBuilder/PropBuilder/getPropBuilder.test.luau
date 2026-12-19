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
local PropResultCategory = require(SduiBuilder.SduiClientBindingTypes).PropResultCategory
Jest.mock(SduiBuilder.PropBuilder.buildDefaultProp, function()
	-- upvalues: PropResultCategory (copy)
	return function(p1, p2, _, _, _, _, Callback)
		-- upvalues: PropResultCategory (upval)
		if Callback and p1 == "literal" then
			return Callback(p2), PropResultCategory.Literal
		elseif p1 == "literal" then
			return "defaultValue", PropResultCategory.Literal
		elseif p1 == "token" then
			return "tokenValue", PropResultCategory.PropSignal
		elseif p1 == "binding_path" then
			return "bindingPath", PropResultCategory.PropSignal
		elseif p1 == "conditional" then
			return "conditional", PropResultCategory.PropSignal
		else
			return "defaultValue", PropResultCategory.Literal
		end
	end
end)
Jest.mock(SduiBuilder.PropBuilder.buildStringProp, function()
	-- upvalues: PropResultCategory (copy)
	return function()
		-- upvalues: PropResultCategory (upval)
		return "stringValue", PropResultCategory.Literal
	end
end)
Jest.mock(SduiBuilder.PropBuilder.buildNestedComponentProp, function()
	-- upvalues: PropResultCategory (copy)
	return function()
		-- upvalues: PropResultCategory (upval)
		return { componentType = "Button" }, PropResultCategory.NestedComponentConfig
	end
end)
Jest.mock(SduiBuilder.PropBuilder.buildLazyNestedComponentListProp, function()
	-- upvalues: PropResultCategory (copy)
	return function()
		-- upvalues: PropResultCategory (upval)
		return function()
			return { data = { { componentType = "Card" } } }
		end, PropResultCategory.PropSignal
	end
end)
Jest.mock(SduiBuilder.PropBuilder.buildNestedComponentListProp, function()
	-- upvalues: PropResultCategory (copy)
	return function()
		-- upvalues: PropResultCategory (upval)
		return function()
			return {
				data = { { componentType = "Button" }, { componentType = "Icon" } }
			}
		end, PropResultCategory.NestedComponentConfigListPropSignal
	end
end)
Jest.mock(SduiBuilder.PropBuilder.buildActionProp, function()
	return function()
		return function() end, nil
	end
end)
Jest.mock(SduiBuilder.SduiParsers, function()
	return {
		parseImageStringProp_ = function(p1): string
			return "parsed:" .. tostring(p1)
		end,
		parseImageSetOrImageProp_ = function(p1): string
			return "parsed:" .. tostring(p1)
		end,
		parseUDimProp_ = function(Scale): UDim
			return UDim.new(Scale, 0)
		end,
		parseUDim2Prop_ = function(XScale): UDim2
			return UDim2.new(XScale, 0, XScale, 0)
		end,
		parseVector2Prop_ = function(X): Vector2
			return Vector2.new(X, X)
		end,
		getEngineEnumParser = function(p1)
			return function(p2)
				-- upvalues: p1 (copy)
				local v1 = p1[p2]
				
				if v1 then
					return v1
				else
					error(`Invalid enum value: {p2} for {tostring(p1)}`)
				end
			end
		end
	}
end)
local BuildTablePropModule = require(SduiBuilder.PropBuilder.buildTableProp)
local GetPropBuilderModule = require(script.Parent.getPropBuilder)
local config = {
	appPage = "TestPage",
	debugName = "TestComponent",
	getTemplateForRobloxComponent = Jest.fn(),
	getPropBuilder = Jest.fn()
}
DescribeFunction("getPropBuilder", function()
	-- upvalues: ItFunction (copy), GetPropBuilderModule (copy), ExpectFunction (copy), config (copy), PropResultCategory (copy), BuildTablePropModule (copy), DescribeFunction (copy)
	ItFunction("SHOULD return lazy builder for LazyNestedComponentListProp when flag is on", function()
		-- upvalues: GetPropBuilderModule (upval), ExpectFunction (upval), config (upval), PropResultCategory (upval)
		local LazyNestedComponentListProp = GetPropBuilderModule("LazyNestedComponentListProp")
		ExpectFunction(LazyNestedComponentListProp).toBeDefined()
		local ItemList, ItemList2 = LazyNestedComponentListProp("item_list", {}, {}, {}, config, nil)
		ExpectFunction((typeof(ItemList))).toBe("function")
		ExpectFunction(ItemList2).toBe(PropResultCategory.PropSignal)
	end)
	ItFunction("SHOULD use table builders for Foundation internal notice links", function()
		-- upvalues: ExpectFunction (upval), GetPropBuilderModule (upval), BuildTablePropModule (upval)
		ExpectFunction(GetPropBuilderModule("FoundationInternalNoticeLinkProp")).toBe(BuildTablePropModule)
		ExpectFunction(GetPropBuilderModule("FoundationInternalNoticeLink")).toBe(BuildTablePropModule)
	end)
	DescribeFunction("withParser wrapper", function()
		-- upvalues: ItFunction (upval), GetPropBuilderModule (upval), ExpectFunction (upval), config (upval), PropResultCategory (upval)
		ItFunction("SHOULD return both value and category for ImageSetProp", function()
			-- upvalues: GetPropBuilderModule (upval), ExpectFunction (upval), config (upval), PropResultCategory (upval)
			local ImageSetProp = GetPropBuilderModule("ImageSetProp")
			ExpectFunction((typeof(ImageSetProp))).toBe("function")
			local Literal, Literal2 = ImageSetProp("literal", "rbxasset://image", {}, {}, config, nil)
			ExpectFunction(Literal).toBe("stringValue")
			ExpectFunction(Literal2).toBe(PropResultCategory.Literal)
		end)
	end)
	ItFunction("SHOULD error when propDescriptorName is nil", function()
		-- upvalues: ExpectFunction (upval), GetPropBuilderModule (upval)
		ExpectFunction(function()
			-- upvalues: GetPropBuilderModule (upval)
			GetPropBuilderModule(nil)
		end).toThrow("Failed to find prop builder -- missing propDescriptorName")
	end)
	DescribeFunction("names supplied by a template", function()
		-- upvalues: ItFunction (upval), ExpectFunction (upval), GetPropBuilderModule (upval)
		ItFunction("SHOULD error rather than fall back when the named builder is unregistered", function()
			-- upvalues: ExpectFunction (upval), GetPropBuilderModule (upval)
			ExpectFunction(function()
				-- upvalues: GetPropBuilderModule (upval)
				GetPropBuilderModule("NotARegisteredBuilder", true)
			end).toThrow("No prop builder registered under the name 'NotARegisteredBuilder'")
		end)
	end)
	DescribeFunction("engine enum parsers", function()
		-- upvalues: ItFunction (upval), GetPropBuilderModule (upval), ExpectFunction (upval), config (upval), PropResultCategory (upval)
		ItFunction("SHOULD parse AutomaticSizeProp from proto format to EnumItem", function()
			-- upvalues: GetPropBuilderModule (upval), ExpectFunction (upval), config (upval), PropResultCategory (upval)
			local AutomaticSizeProp = GetPropBuilderModule("AutomaticSizeProp")
			ExpectFunction(AutomaticSizeProp).toBeDefined()
			local Literal, Literal2 = AutomaticSizeProp("literal", "AUTOMATIC_SIZE_XY", {}, {}, config, nil)
			ExpectFunction((typeof(Literal))).toBe("EnumItem")
			ExpectFunction(Literal).toBe(Enum.AutomaticSize.XY)
			ExpectFunction(Literal2).toBe(PropResultCategory.Literal)
			local Literal1, _ = AutomaticSizeProp("literal", "AUTOMATIC_SIZE_X", {}, {}, config, nil)
			ExpectFunction(Literal1).toBe(Enum.AutomaticSize.X)
			local Literal3, _ = AutomaticSizeProp("literal", "AUTOMATIC_SIZE_Y", {}, {}, config, nil)
			ExpectFunction(Literal3).toBe(Enum.AutomaticSize.Y)
			local Literal4, _ = AutomaticSizeProp("literal", "AUTOMATIC_SIZE_NONE", {}, {}, config, nil)
			ExpectFunction(Literal4).toBe(Enum.AutomaticSize.None)
		end)
	end)
end)