local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local SduiUsageTelemetryModule = require(script.Parent.Parent.Generated.SduiUsageTelemetry)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local BeforeEachFunction = JestGlobalsModule.beforeEach
local AfterEach = JestGlobalsModule.afterEach
local Tbl = {}
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)
local v1 = nil

local function _(EventName)
	-- upvalues: Tbl (copy)
	for _, value in Tbl do
		if value.eventName == EventName then
			return value
		end
	end
	return nil
end

local SduiUsageRecorderModule = nil
local Callback1 = nil
SduiUsageRecorderModule = require(SduiBuilder.Analytics.SduiUsageRecorder)

local _ = function(p1, p2)
	-- upvalues: DefaultHostFlagsModule (copy), Jest (copy), SduiUsageRecorderModule (ref), SduiBuilder (copy), v1 (ref), Callback (copy), Parent (copy), Callback1 (ref)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FIntDiscoverySduiTypeUsageHundredthsPercent = if p1 then 10000 else 0
	DefaultHostFlagsModuleResult.FIntDiscoverySduiParamUsageHundredthsPercent = if p2 then 10000 else 0
	Jest.isolateModules(function()
		-- upvalues: SduiUsageRecorderModule (upval), SduiBuilder (upval), v1 (upval), Callback (upval), DefaultHostFlagsModuleResult (copy), Parent (upval), Callback1 (upval)
		SduiUsageRecorderModule = require(SduiBuilder.Analytics.SduiUsageRecorder)
		v1 = Callback({ flags = DefaultHostFlagsModuleResult }, require(Parent.Host.RuntimeHost))
		Callback1 = require(SduiBuilder.Analytics.recordTemplateUsage)
	end)
end

local function flush()
	-- upvalues: SduiUsageRecorderModule (ref), v1 (ref), Tbl (copy)
	SduiUsageRecorderModule.scheduleFlush()
	v1.advance(1)
	table.clear(Tbl)
	
	for _, value in v1.recorded.telemetry do
		table.insert(Tbl, {
			eventName = value.config.eventName,
			customFields = assert(assert(value.data, "telemetry call has data").customFields, "telemetry data has customFields")
		})
	end
end

DescribeFunction("recordTemplateUsage", function()
	-- upvalues: BeforeEachFunction (copy), DefaultHostFlagsModule (copy), Jest (copy), SduiUsageRecorderModule (ref), SduiBuilder (copy), v1 (ref), Callback (copy), Parent (copy), Callback1 (ref), Tbl (copy), ItFunction (copy), flush (copy), ExpectFunction (copy), SduiUsageTelemetryModule (copy)
	BeforeEachFunction(function()
		-- upvalues: DefaultHostFlagsModule (upval), Jest (upval), SduiUsageRecorderModule (upval), SduiBuilder (upval), v1 (upval), Callback (upval), Parent (upval), Callback1 (upval), Tbl (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FIntDiscoverySduiTypeUsageHundredthsPercent = 10000
		DefaultHostFlagsModuleResult.FIntDiscoverySduiParamUsageHundredthsPercent = 10000
		Jest.isolateModules(function()
			-- upvalues: SduiUsageRecorderModule (upval), SduiBuilder (upval), v1 (upval), Callback (upval), DefaultHostFlagsModuleResult (copy), Parent (upval), Callback1 (upval)
			SduiUsageRecorderModule = require(SduiBuilder.Analytics.SduiUsageRecorder)
			v1 = Callback({ flags = DefaultHostFlagsModuleResult }, require(Parent.Host.RuntimeHost))
			Callback1 = require(SduiBuilder.Analytics.recordTemplateUsage)
		end)
		table.clear(Tbl)
	end)
	
	local function makeTemplate(Component_type, Props)
		return {
			kind = {
				value = {
					shared = { component_type = Component_type },
					props = Props
				}
			}
		}
	end
	
	local function makeActionProp(Action_type, Action_params)
		return {
			descriptor = { name = "ActionProp" },
			kind = {
				type = "value",
				value = {
					kind = {
						type = "some_action_variant",
						value = { action_type = Action_type, action_params = Action_params }
					}
				}
			}
		}
	end
	
	local function makeConditionalOption(Action_type, Action_params)
		return {
			kind = {
				type = "value",
				value = {
					kind = {
						type = "some_action_variant",
						value = { action_type = Action_type, action_params = Action_params }
					}
				}
			}
		}
	end
	
	local function makeConditionalActionProp(Options)
		return {
			descriptor = { name = "ActionProp" },
			kind = { type = "conditional", value = { options = Options } }
		}
	end
	
	ItFunction("SHOULD emit both events with version=v2 for a component template with regular props", function()
		-- upvalues: Callback1 (upval), makeTemplate (copy), flush (upval), ExpectFunction (upval), Tbl (upval)
		Callback1("page", (makeTemplate("UI_COMPONENT_TYPE_GAME_TILE", {
			title_text = { descriptor = { name = "StringProp" } },
			image = { descriptor = { name = "StringProp" } }
		})))
		flush()
		ExpectFunction(#Tbl).toBe(2)
		local v2 = nil
		
		for _, value in Tbl do
			if value.eventName == "sdui_type_usage" then
				v2 = value
				break
			end
		end
		assert(v2 ~= nil, "typeEvent should exist")
		ExpectFunction(v2.customFields.page).toBe("page")
		ExpectFunction(v2.customFields.version).toBe("v2")
		ExpectFunction(v2.customFields.components).toBe("GameTile")
		ExpectFunction(v2.customFields.actions).toBe("")
		local v3 = nil
		
		for _, value1 in Tbl do
			if value1.eventName == "sdui_param_usage" then
				v3 = value1
				break
			end
		end
		assert(v3 ~= nil, "paramEvent should exist")
		ExpectFunction(v3.customFields.props).toBe("GameTile.image,GameTile.title_text")
		ExpectFunction(v3.customFields.actionParams).toBe("")
	end)
	ItFunction("SHOULD also record action types and action params from ActionProp entries in the template", function()
		-- upvalues: Callback1 (upval), makeTemplate (copy), makeActionProp (copy), flush (upval), ExpectFunction (upval), Tbl (upval)
		Callback1("page", (makeTemplate("UI_COMPONENT_TYPE_GAME_TILE", {
			on_activated = makeActionProp("ACTION_TYPE_OPEN_GAME_DETAILS", { pageId = {}, source = {} })
		})))
		flush()
		ExpectFunction(#Tbl).toBe(2)
		local v4 = nil
		
		for _, value in Tbl do
			if value.eventName == "sdui_type_usage" then
				v4 = value
				break
			end
		end
		assert(v4 ~= nil, "typeEvent should exist")
		ExpectFunction(v4.customFields.components).toBe("GameTile")
		ExpectFunction(v4.customFields.actions).toBe("OpenGameDetails")
		local v5 = nil
		
		for _, value1 in Tbl do
			if value1.eventName == "sdui_param_usage" then
				v5 = value1
				break
			end
		end
		assert(v5 ~= nil, "paramEvent should exist")
		ExpectFunction(v5.customFields.props).toBe("GameTile.on_activated")
		ExpectFunction(v5.customFields.actionParams).toBe("OpenGameDetails.pageId,OpenGameDetails.source")
	end)
	ItFunction("SHOULD only emit sdui_param_usage when typeSampling is off but paramSampling is on", function()
		-- upvalues: DefaultHostFlagsModule (upval), Jest (upval), SduiUsageRecorderModule (upval), SduiBuilder (upval), v1 (upval), Callback (upval), Parent (upval), Callback1 (upval), makeTemplate (copy), flush (upval), ExpectFunction (upval), Tbl (upval), SduiUsageTelemetryModule (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FIntDiscoverySduiTypeUsageHundredthsPercent = 0
		DefaultHostFlagsModuleResult.FIntDiscoverySduiParamUsageHundredthsPercent = 10000
		Jest.isolateModules(function()
			-- upvalues: SduiUsageRecorderModule (upval), SduiBuilder (upval), v1 (upval), Callback (upval), DefaultHostFlagsModuleResult (copy), Parent (upval), Callback1 (upval)
			SduiUsageRecorderModule = require(SduiBuilder.Analytics.SduiUsageRecorder)
			v1 = Callback({ flags = DefaultHostFlagsModuleResult }, require(Parent.Host.RuntimeHost))
			Callback1 = require(SduiBuilder.Analytics.recordTemplateUsage)
		end)
		Callback1("page", (makeTemplate("UI_COMPONENT_TYPE_GAME_TILE", { title_text = { descriptor = { name = "StringProp" } } })))
		flush()
		ExpectFunction(#Tbl).toBe(1)
		ExpectFunction(Tbl[1].eventName).toBe(SduiUsageTelemetryModule.eventNames.sdui_param_usage)
		ExpectFunction(Tbl[1].customFields.props).toBe("GameTile.title_text")
	end)
	ItFunction("SHOULD be a no-op for nil template, missing kind.value, or unknown component types", function()
		-- upvalues: Callback1 (upval), makeTemplate (copy), flush (upval), ExpectFunction (upval), Tbl (upval)
		Callback1("page", nil)
		Callback1("page", { kind = { value = nil } })
		Callback1("page", (makeTemplate("UI_COMPONENT_TYPE_DOES_NOT_EXIST", nil)))
		flush()
		ExpectFunction(#Tbl).toBe(0)
	end)
	ItFunction("SHOULD dedupe across repeated calls (e.g. shared templates across surfaces)", function()
		-- upvalues: Callback1 (upval), makeTemplate (copy), flush (upval), ExpectFunction (upval), Tbl (upval)
		Callback1("page", (makeTemplate("UI_COMPONENT_TYPE_GAME_TILE", { title_text = { descriptor = { name = "StringProp" } } })))
		Callback1("page", (makeTemplate("UI_COMPONENT_TYPE_GAME_TILE", { title_text = { descriptor = { name = "StringProp" } } })))
		flush()
		ExpectFunction(#Tbl).toBe(2)
		local v6 = nil
		
		for _, value in Tbl do
			if value.eventName == "sdui_type_usage" then
				v6 = value
				break
			end
		end
		assert(v6 ~= nil, "typeEvent should exist")
		ExpectFunction(v6.customFields.components).toBe("GameTile")
		local v7 = nil
		
		for _, value1 in Tbl do
			if value1.eventName == "sdui_param_usage" then
				v7 = value1
				break
			end
		end
		assert(v7 ~= nil, "paramEvent should exist")
		ExpectFunction(v7.customFields.props).toBe("GameTile.title_text")
	end)
	ItFunction("SHOULD record the action when the ActionProp arrives wrapped in oneof_prop", function()
		-- upvalues: makeActionProp (copy), Callback1 (upval), makeTemplate (copy), flush (upval), Tbl (upval), ExpectFunction (upval)
		Callback1("page", (makeTemplate("UI_COMPONENT_TYPE_GAME_TILE", {
			on_activated = {
				oneof_prop = { value = makeActionProp("ACTION_TYPE_LINK", { url = {} }) }
			}
		})))
		flush()
		local v8 = nil
		
		for _, value in Tbl do
			if value.eventName == "sdui_type_usage" then
				v8 = value
				break
			end
		end
		assert(v8 ~= nil, "typeEvent should exist")
		ExpectFunction(v8.customFields.actions).toBe("Link")
		local v9 = nil
		
		for _, value1 in Tbl do
			if value1.eventName == "sdui_param_usage" then
				v9 = value1
				break
			end
		end
		assert(v9 ~= nil, "paramEvent should exist")
		ExpectFunction(v9.customFields.actionParams).toBe("Link.url")
	end)
	ItFunction("SHOULD record both branches of a conditional ActionProp", function()
		-- upvalues: Callback1 (upval), makeTemplate (copy), makeConditionalActionProp (copy), makeConditionalOption (copy), flush (upval), Tbl (upval), ExpectFunction (upval)
		Callback1("page", (makeTemplate("UI_COMPONENT_TYPE_GAME_TILE", {
			on_activated = makeConditionalActionProp({
				makeConditionalOption("ACTION_TYPE_OPEN_PROFILE", { profile_id = {} }),
				(makeConditionalOption("ACTION_TYPE_OPEN_SOCIAL_LINK", { social_link_url = {} }))
			})
		})))
		flush()
		local v10 = nil
		
		for _, value in Tbl do
			if value.eventName == "sdui_type_usage" then
				v10 = value
				break
			end
		end
		assert(v10 ~= nil, "typeEvent should exist")
		ExpectFunction(v10.customFields.actions).toBe("OpenProfile,OpenSocialLink")
		local v11 = nil
		
		for _, value1 in Tbl do
			if value1.eventName == "sdui_param_usage" then
				v11 = value1
				break
			end
		end
		assert(v11 ~= nil, "paramEvent should exist")
		ExpectFunction(v11.customFields.actionParams).toBe("OpenProfile.profile_id,OpenSocialLink.social_link_url")
	end)
	ItFunction("SHOULD recurse into action_params to record nested ActionProp sub-actions", function()
		-- upvalues: makeActionProp (copy), Callback1 (upval), makeTemplate (copy), flush (upval), Tbl (upval), ExpectFunction (upval)
		Callback1("page", (makeTemplate("UI_COMPONENT_TYPE_GAME_TILE", {
			on_activated = makeActionProp("ACTION_TYPE_OPEN_GAME_DETAILS", {
				pageId = {},
				successAction = makeActionProp("ACTION_TYPE_LINK", { url = {} })
			})
		})))
		flush()
		local v12 = nil
		
		for _, value in Tbl do
			if value.eventName == "sdui_type_usage" then
				v12 = value
				break
			end
		end
		assert(v12 ~= nil, "typeEvent should exist")
		ExpectFunction(v12.customFields.actions).toBe("Link,OpenGameDetails")
		local v13 = nil
		
		for _, value1 in Tbl do
			if value1.eventName == "sdui_param_usage" then
				v13 = value1
				break
			end
		end
		assert(v13 ~= nil, "paramEvent should exist")
		ExpectFunction(v13.customFields.actionParams).toBe("Link.url,OpenGameDetails.pageId,OpenGameDetails.successAction")
	end)
end)