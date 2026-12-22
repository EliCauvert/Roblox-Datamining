local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local CreateBuilderConfigModule = require(SduiBuilder.createBuilderConfig)
local GetSduiComponentRegistryModule = require(SduiBuilder.getSduiComponentRegistry)
local SduiListEntryRendererModule = require(SduiBuilder.PropBuilder.SduiListEntryRenderer)
local SduiPlaceholderConfigModule = require(SduiBuilder.SduiPlaceholderConfig)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local function template(p1, Props)
	return {
		kind = {
			type = "x",
			value = {
				shared = { component_type = `UI_COMPONENT_TYPE_{p1}` },
				props = Props
			}
		}
	}
end

local function boolProp(p1, Value)
	return {
		descriptor = { name = "BoolProp" },
		kind = { type = p1, value = Value }
	}
end

local function buildConfigs(List, p1, p2, p3)
	-- upvalues: CreateBuilderConfigModule (copy), SduiListEntryRendererModule (copy)
	local BuilderConfigModule = CreateBuilderConfigModule({
		appPage = "TestPage",
		debugName = "Test",
		getTemplateForRobloxComponent = function()
			return nil
		end,
		resolveTranslation = function()
			return nil
		end
	})
	local config = { name = "Test", appPage = "TestPage" }
	local List1 = {}
	
	for i, Template in List do
		table.insert(List1, {
			sourceMode = "literal",
			isInline = true,
			item = {},
			identifier = tostring(i),
			template = Template
		})
	end
	local t = {}
	local t1 = {}
	
	return (SduiListEntryRendererModule.buildEntryConfigs(List1, SduiListEntryRendererModule.createInputSlicer(function()
		-- upvalues: p1 (copy)
		return p1
	end, function()
		-- upvalues: t (copy)
		return t
	end, BuilderConfigModule, config), p3, BuilderConfigModule, config, nil, function()
		-- upvalues: t1 (copy)
		return t1
	end, false, p2))
end

DescribeFunction("placeholder configs", function()
	-- upvalues: JestGlobalsModule (copy), GetSduiComponentRegistryModule (copy), template (copy), boolProp (copy), ItFunction (copy), buildConfigs (copy), SduiPlaceholderConfigModule (copy), ExpectFunction (copy)
	JestGlobalsModule.beforeEach(function()
		-- upvalues: GetSduiComponentRegistryModule (upval)
		GetSduiComponentRegistryModule().registerAll({
			PlaceholderTile = { placeholder = true },
			PlaceholderWrapper = { placeholder = { placeholderProp = "isPlaceholder" } }
		})
	end)
	local GAMETILE = template("GAME_TILE")
	local PLACEHOLDERTILE = template("PLACEHOLDER_TILE")
	
	local function _(p4)
		-- upvalues: template (upval), boolProp (upval)
		return (template("PLACEHOLDER_WRAPPER", { is_placeholder = boolProp("literal", p4) }))
	end
	
	ItFunction("SHOULD mark by the registered rule, count the real items", function()
		-- upvalues: buildConfigs (upval), GAMETILE (copy), template (upval), boolProp (upval), PLACEHOLDERTILE (copy), SduiPlaceholderConfigModule (upval), ExpectFunction (upval)
		local Configs = buildConfigs({
			GAMETILE,
			template("PLACEHOLDER_WRAPPER", { is_placeholder = boolProp("literal", false) }),
			PLACEHOLDERTILE,
			template("PLACEHOLDER_WRAPPER", { is_placeholder = boolProp("literal", true) }),
			PLACEHOLDERTILE
		}, {}, false)
		local List = {}
		
		for _, config in Configs do
			table.insert(List, SduiPlaceholderConfigModule.isPlaceholderConfig(config))
		end
		ExpectFunction(List).toEqual({
			false,
			false,
			true,
			true,
			true
		})
		ExpectFunction(SduiPlaceholderConfigModule.realItemCount(Configs)).toBe(2)
		ExpectFunction(SduiPlaceholderConfigModule.realItemCount({ Configs[3], Configs[1], Configs[4] })).toBe(2)
		ExpectFunction(SduiPlaceholderConfigModule.realItemCount({ Configs[3] })).toBe(0)
	end)
	ItFunction("SHOULD classify a deferred item without materializing it, and follow the input on a rebuild", function()
		-- upvalues: template (upval), boolProp (upval), buildConfigs (upval), GAMETILE (copy), ExpectFunction (upval), SduiPlaceholderConfigModule (upval)
		local PLACEHOLDERWRAPPER = template("PLACEHOLDER_WRAPPER", {
			is_placeholder = boolProp("binding_path", "is_placeholder")
		})
		local Configs = buildConfigs({ GAMETILE, PLACEHOLDERWRAPPER }, { is_placeholder = true }, true)
		ExpectFunction(SduiPlaceholderConfigModule.isPlaceholderConfig(Configs[2])).toBe(true)
		ExpectFunction((rawget(Configs[2], "componentType"))).toBeNil()
		ExpectFunction(SduiPlaceholderConfigModule.realItemCount(Configs)).toBe(1)
		local Configs1 = buildConfigs({ GAMETILE, PLACEHOLDERWRAPPER }, { is_placeholder = false }, true)
		ExpectFunction(SduiPlaceholderConfigModule.isPlaceholderConfig(Configs1[2])).toBe(false)
		ExpectFunction(SduiPlaceholderConfigModule.realItemCount(Configs1)).toBe(2)
	end)
end)
DescribeFunction("deferred item list fields", function()
	-- upvalues: ItFunction (copy), buildConfigs (copy), template (copy), ExpectFunction (copy)
	ItFunction("SHOULD answer nil for the list fields the list builder leaves unset, and stay deferred", function()
		-- upvalues: buildConfigs (upval), template (upval), ExpectFunction (upval)
		local Config = buildConfigs({ (template("GAME_TILE")) }, {}, true)[1]
		ExpectFunction(Config.isBlank).toBe(false)
		ExpectFunction(Config.realIndex).toBeNil()
		ExpectFunction(Config.spanOverride).toBeNil()
		ExpectFunction((rawget(Config, "componentType"))).toBeNil()
	end)
end)
DescribeFunction("a page fills trailing placeholders", function()
	-- upvalues: JestGlobalsModule (copy), GetSduiComponentRegistryModule (copy), template (copy), boolProp (copy), ItFunction (copy), buildConfigs (copy), ExpectFunction (copy), SduiPlaceholderConfigModule (copy)
	JestGlobalsModule.beforeEach(function()
		-- upvalues: GetSduiComponentRegistryModule (upval)
		GetSduiComponentRegistryModule().registerAll({
			PlaceholderWrapper = { placeholder = { placeholderProp = "isPlaceholder" } }
		})
	end)
	local PLACEHOLDERWRAPPER = template("PLACEHOLDER_WRAPPER", {
		is_placeholder = boolProp("binding_path", "is_placeholder")
	})
	
	for _, value in { false, true } do
		ItFunction(`SHOULD rebuild the mark of a filled index the renderer reuses (deferred: {value})`, function()
			-- upvalues: buildConfigs (upval), PLACEHOLDERWRAPPER (copy), value (copy), ExpectFunction (upval), SduiPlaceholderConfigModule (upval)
			local Configs = buildConfigs({ PLACEHOLDERWRAPPER, PLACEHOLDERWRAPPER }, { is_placeholder = true }, value)
			ExpectFunction(SduiPlaceholderConfigModule.realItemCount(Configs)).toBe(0)
			local Configs1 = buildConfigs({ PLACEHOLDERWRAPPER, PLACEHOLDERWRAPPER }, { is_placeholder = false }, value, Configs)
			ExpectFunction(SduiPlaceholderConfigModule.isPlaceholderConfig(Configs1[1])).toBe(false)
			ExpectFunction(SduiPlaceholderConfigModule.isPlaceholderConfig(Configs1[2])).toBe(false)
			ExpectFunction(SduiPlaceholderConfigModule.realItemCount(Configs1)).toBe(2)
		end)
	end
end)