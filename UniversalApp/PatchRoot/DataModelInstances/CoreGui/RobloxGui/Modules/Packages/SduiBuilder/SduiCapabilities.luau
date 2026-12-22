local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local SduiBuilderErrorsModule = require(SduiBuilder.Generated.SduiBuilderErrors)
local SduiCapabilityFlagsModule = require(SduiBuilder.SduiCapabilityFlags)
local ResolveRuntimeFlagValuesModule = require(SduiBuilder.resolveRuntimeFlagValues)
local HostScopedModule = require(Parent.Host.hostScoped)
local ReadFlagByNameModule = require(Parent.PlatformFlags.readFlagByName)

local function asWireValues(ACTIONTYPE, Callback)
	local List = {}
	
	for _, value in ACTIONTYPE do
		table.insert(List, Callback(value))
	end
	return List
end

local function asCapability(p1)
	return p1
end

local function asUiComponentType(p1)
	return p1
end

local function asActionType(p1)
	return p1
end

local function _(p1)
	-- upvalues: SduiBuilderErrorsModule (copy)
	SduiBuilderErrorsModule.report("capability", p1)
end

local function resolveNamesToNumbers(List)
	-- upvalues: Parent (copy), SduiBuilderErrorsModule (copy)
	if #List == 0 then
		return {}
	end
	local Capability = require(Parent.ServiceContractsProto).apppageplatform.shared.capability.Capability
	local List1 = {}
	
	for _, value in List do
		local FromNameResult = Capability.fromName(value)
		
		if FromNameResult == nil then
			SduiBuilderErrorsModule.report("capability", `SduiCapabilities: unknown capability name {value}`)
		else
			table.insert(List1, (Capability.toNumber(FromNameResult)))
		end
	end
	return List1
end

local config = {
	isEnabled = function(p1): boolean
		-- upvalues: SduiCapabilityFlagsModule (copy)
		return SduiCapabilityFlagsModule()[p1] == true
	end,
	getEnabledCapabilities = function()
		-- upvalues: SduiCapabilityFlagsModule (copy)
		local List = {}
		
		for i, value in SduiCapabilityFlagsModule() do
			if value then
				table.insert(List, i)
			end
		end
		return List
	end,
	createQueryValue = function(EnabledCapabilities): string?
		-- upvalues: resolveNamesToNumbers (copy)
		local ResolveNamesToNumbersResult = resolveNamesToNumbers(EnabledCapabilities)
		
		if #ResolveNamesToNumbersResult == 0 then
			return nil
		end
		table.sort(ResolveNamesToNumbersResult)
		local List = {}
		
		for _, value in ResolveNamesToNumbersResult do
			table.insert(List, (tostring(value)))
		end
		return table.concat(List, ",")
	end
}

function config.addToQueryParameters(p1, List)
	-- upvalues: config (copy)
	local List1 = {}
	
	for _, value in List do
		if config.isEnabled(value) then
			table.insert(List1, value)
		end
	end
	local QueryValue = config.createQueryValue(List1)
	
	if QueryValue ~= nil then
		p1.enabledCapabilities = QueryValue
	end
end

function config.getEnabledCapabilityNumbers(EnabledCapabilities)
	-- upvalues: config (copy), resolveNamesToNumbers (copy)
	local List = {}
	
	for _, enabledCapability in EnabledCapabilities do
		if config.isEnabled(enabledCapability) then
			table.insert(List, enabledCapability)
		end
	end
	local ResolveNamesToNumbersResult = resolveNamesToNumbers(List)
	table.sort(ResolveNamesToNumbersResult)
	
	return ResolveNamesToNumbersResult
end

function config.getEnabledCapabilityNumbersWithoutExtendedMarker()
	-- upvalues: config (copy)
	local List = {}
	
	for _, value in config.getEnabledCapabilities() do
		if value ~= "CAPABILITY_SUPPORTS_EXTENDED_CLIENT_CAPABILITIES" then
			table.insert(List, value)
		end
	end
	return config.getEnabledCapabilityNumbers(List)
end

function config.addAllToQueryParameters(p2)
	-- upvalues: config (copy)
	local QueryValue = config.createQueryValue(config.getEnabledCapabilities())
	
	if QueryValue ~= nil then
		p2.enabledCapabilities = QueryValue
	end
end

local SduiBuilderRuntimeFlagsReport = HostScopedModule("SduiBuilder.runtimeFlagsReport", function(_)
	local config = {
		didReportRuntimeFlags = false,
		dispose = function() end
	}
	
	function config.dispose()
		-- upvalues: config (copy)
		config.didReportRuntimeFlags = false
	end
	
	return config
end)

local function resolveRuntimeSupportNumbers(KeysResult, ActionType, p2)
	-- upvalues: SduiBuilder (copy)
	local ProtoVariableMapperModule = require(SduiBuilder.ProtoVariableMapper)
	local List = {}
	
	for _, value in KeysResult do
		local MapLuaEnumFormatToProtoResult = ProtoVariableMapperModule.mapLuaEnumFormatToProto(value, p2, ActionType)
		local NoMapLuaEnumFormatToProtoResult = MapLuaEnumFormatToProtoResult == nil
		local Number = nil
		
		if not NoMapLuaEnumFormatToProtoResult then
			Number = ActionType.toNumber(MapLuaEnumFormatToProtoResult)
			NoMapLuaEnumFormatToProtoResult = Number == 0
		end
		if not NoMapLuaEnumFormatToProtoResult then
			table.insert(List, Number)
		end
	end
	table.sort(List)
	
	return List
end

local _ = function()
	-- upvalues: ResolveRuntimeFlagValuesModule (copy), ReadFlagByNameModule (copy), SduiBuilderRuntimeFlagsReport (copy), SduiBuilderErrorsModule (copy)
	local ResolveRuntimeFlagValuesModuleResult, ResolveRuntimeFlagValuesModuleResult2, ResolveRuntimeFlagValuesModuleResult3 = ResolveRuntimeFlagValuesModule(ReadFlagByNameModule)
	local GetResult = SduiBuilderRuntimeFlagsReport.get()
	
	if not GetResult.didReportRuntimeFlags and ResolveRuntimeFlagValuesModuleResult2 + ResolveRuntimeFlagValuesModuleResult3 > 0 then
		GetResult.didReportRuntimeFlags = true
		SduiBuilderErrorsModule.report("capability", `SduiCapabilities: ignored {ResolveRuntimeFlagValuesModuleResult2} invalid runtime flag names and {ResolveRuntimeFlagValuesModuleResult3} unreadable flags`)
	end
	return ResolveRuntimeFlagValuesModuleResult
end

local function getRuntimeSupportFields()
	-- upvalues: Parent (copy), asWireValues (copy), resolveRuntimeSupportNumbers (copy), SduiBuilder (copy), asUiComponentType (copy), asActionType (copy), ResolveRuntimeFlagValuesModule (copy), ReadFlagByNameModule (copy), SduiBuilderRuntimeFlagsReport (copy), SduiBuilderErrorsModule (copy)
	local Shared = require(Parent.ServiceContractsProto).apppageplatform.shared
	local config = {
		registered_ui_component_types = asWireValues(resolveRuntimeSupportNumbers(require(SduiBuilder.getSduiComponentRegistry)().keys(), Shared.ui_component_type.UiComponentType, "UI_COMPONENT_TYPE_"), asUiComponentType),
		registered_action_types = asWireValues(resolveRuntimeSupportNumbers(require(SduiBuilder.getSduiActionHandlerRegistry)().keys(), Shared.actions.ActionType, "ACTION_TYPE_"), asActionType)
	}
	local ResolveRuntimeFlagValuesModuleResult, ResolveRuntimeFlagValuesModuleResult2, ResolveRuntimeFlagValuesModuleResult3 = ResolveRuntimeFlagValuesModule(ReadFlagByNameModule)
	local GetResult = SduiBuilderRuntimeFlagsReport.get()
	
	if not GetResult.didReportRuntimeFlags and ResolveRuntimeFlagValuesModuleResult2 + ResolveRuntimeFlagValuesModuleResult3 > 0 then
		GetResult.didReportRuntimeFlags = true
		SduiBuilderErrorsModule.report("capability", `SduiCapabilities: ignored {ResolveRuntimeFlagValuesModuleResult2} invalid runtime flag names and {ResolveRuntimeFlagValuesModuleResult3} unreadable flags`)
	end
	config.runtime_flag_values = ResolveRuntimeFlagValuesModuleResult
	
	return config
end

function config.buildClientCapabilities()
	-- upvalues: Parent (copy), getRuntimeSupportFields (copy), asWireValues (copy), config (copy), asCapability (copy)
	local ClientCapabilities = require(Parent.ServiceContractsProto).apppageplatform.shared.client_capabilities
	local ClientCapabilities1 = ClientCapabilities.ClientCapabilities
	local Platform = ClientCapabilities.Platform
	local RuntimeSupportFields = getRuntimeSupportFields()
	
	return ClientCapabilities1.new({
		enabled_capabilities = asWireValues(config.getEnabledCapabilityNumbers(config.getEnabledCapabilities()), asCapability),
		platform = Platform.toNumber("PLATFORM_APP"),
		registered_ui_component_types = RuntimeSupportFields.registered_ui_component_types,
		registered_action_types = RuntimeSupportFields.registered_action_types,
		runtime_flag_values = RuntimeSupportFields.runtime_flag_values
	})
end

return table.freeze(config)