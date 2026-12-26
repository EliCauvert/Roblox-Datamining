-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local SduiCapabilityFlagsModule = require(SduiCoreSystem.ClientBinding.SduiCapabilityFlags)
local ResolveRuntimeFlagValuesModule = require(SduiCoreSystem.ClientBinding.resolveRuntimeFlagValues)
local FFlagSduiDefineUnreadRuntimeFlags = require(Parent.SharedFlags).FFlagSduiDefineUnreadRuntimeFlags

local function resolveNamesToNumbers(List)
	-- upvalues: Parent (copy)
	if #List == 0 then
		return {}
	end
	local Capability = require(Parent.ServiceContractsProto).apppageplatform.shared.capability.Capability
	local Numbers = {}
	
	for _, Value in List do
		local FromNameResult = Capability.fromName(Value)
		
		if FromNameResult == nil then
			warn(`SduiCapabilities: unknown capability name {Value}`)
		else
			table.insert(Numbers, Capability.toNumber(FromNameResult))
		end
	end
	return Numbers
end

local Module = {
	isEnabled = function(p1): boolean
		-- upvalues: SduiCapabilityFlagsModule (copy)
		return SduiCapabilityFlagsModule[p1] == true
	end,
	getEnabledCapabilities = function()
		-- upvalues: SduiCapabilityFlagsModule (copy)
		local List = {}
		
		for i, Value in SduiCapabilityFlagsModule do
			if Value then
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
		local Buffer = table.create(#ResolveNamesToNumbersResult)
		
		for _, Value in ResolveNamesToNumbersResult do
			table.insert(Buffer, (tostring(Value)))
		end
		return table.concat(Buffer, ",")
	end
}

function Module.addToQueryParams(p1, List)
	-- upvalues: Module (copy)
	local List1 = {}
	
	for _, Value in List do
		if Module.isEnabled(Value) then
			table.insert(List1, Value)
		end
	end
	local QueryValue = Module.createQueryValue(List1)
	
	if QueryValue ~= nil then
		p1.enabledCapabilities = QueryValue
	end
end

function Module.getEnabledCapabilityNumbers(EnabledCapabilities)
	-- upvalues: Module (copy), resolveNamesToNumbers (copy)
	local List = {}
	
	for _, EnabledCapability in EnabledCapabilities do
		if Module.isEnabled(EnabledCapability) then
			table.insert(List, EnabledCapability)
		end
	end
	local ResolveNamesToNumbersResult = resolveNamesToNumbers(List)
	table.sort(ResolveNamesToNumbersResult)
	
	return ResolveNamesToNumbersResult
end

function Module.getEnabledCapabilityNumbersWithoutExtendedMarker()
	-- upvalues: Module (copy)
	local List = {}
	
	for _, Value in Module.getEnabledCapabilities() do
		if Value ~= "CAPABILITY_SUPPORTS_EXTENDED_CLIENT_CAPABILITIES" then
			table.insert(List, Value)
		end
	end
	return Module.getEnabledCapabilityNumbers(List)
end

function Module.addAllToQueryParams(p2)
	-- upvalues: Module (copy)
	local QueryValue = Module.createQueryValue(Module.getEnabledCapabilities())
	
	if QueryValue ~= nil then
		p2.enabledCapabilities = QueryValue
	end
end

local function resolveRuntimeSupportNumbers(RegisteredActionTypes, ActionType, Str)
	-- upvalues: SduiCoreSystem (copy)
	local ProtoVariableMapperModule = require(SduiCoreSystem.ClientBinding.ProtoVariableMapper)
	local List = {}
	
	for _, RegisteredActionType in RegisteredActionTypes do
		local MapLuaEnumFormatToProtoResult = ProtoVariableMapperModule.mapLuaEnumFormatToProto(RegisteredActionType, Str, ActionType)
		
		if MapLuaEnumFormatToProtoResult ~= nil then
			local Number = ActionType.toNumber(MapLuaEnumFormatToProtoResult)
			
			if Number ~= 0 then
				table.insert(List, Number)
			end
		end
	end
	table.sort(List)
	
	return List
end

local Flag = false

local function readRuntimeFlag(p2)
	local Success, Result = pcall(game.GetFastFlag, game, p2)
	
	if Success and type(Result) == "boolean" then
		return true, Result
	else
		return pcall(game.DefineFastFlag, game, p2, false)
	end
end

local function getRuntimeFlagValues()
	-- upvalues: ResolveRuntimeFlagValuesModule (copy), FFlagSduiDefineUnreadRuntimeFlags (copy), readRuntimeFlag (copy), Flag (ref)
	local ResolveRuntimeFlagValuesModuleResult, ResolveRuntimeFlagValuesModuleResult2, ResolveRuntimeFlagValuesModuleResult3 = ResolveRuntimeFlagValuesModule(if FFlagSduiDefineUnreadRuntimeFlags then readRuntimeFlag else function(p2)
		return pcall(game.GetFastFlag, game, p2)
	end)
	
	if not Flag and ResolveRuntimeFlagValuesModuleResult2 + ResolveRuntimeFlagValuesModuleResult3 > 0 then
		Flag = true
		warn(`SduiCapabilities: ignored {ResolveRuntimeFlagValuesModuleResult2} invalid runtime flag names and {ResolveRuntimeFlagValuesModuleResult3} unreadable flags`)
	end
	return ResolveRuntimeFlagValuesModuleResult
end

local function getRuntimeSupportFields()
	-- upvalues: Parent (copy), resolveRuntimeSupportNumbers (copy), SduiCoreSystem (copy), getRuntimeFlagValues (copy)
	local Shared = require(Parent.ServiceContractsProto).apppageplatform.shared
	
	return {
		registered_ui_component_types = resolveRuntimeSupportNumbers(require(SduiCoreSystem.getSduiComponentRegistry)().getRegisteredComponentTypes(), Shared.ui_component_type.UiComponentType, "UI_COMPONENT_TYPE_"),
		registered_action_types = resolveRuntimeSupportNumbers(require(SduiCoreSystem.getSduiActionHandlerRegistry)().getRegisteredActionTypes(), Shared.actions.ActionType, "ACTION_TYPE_"),
		runtime_flag_values = getRuntimeFlagValues()
	}
end

function Module.buildClientCapabilities()
	-- upvalues: Parent (copy), Module (copy), getRuntimeSupportFields (copy)
	local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
	local ClientCapabilities = ServiceContractsProtoModule.apppageplatform.shared.client_capabilities.ClientCapabilities
	local Config = {
		enabled_capabilities = Module.getEnabledCapabilityNumbers(Module.getEnabledCapabilities()),
		platform = ServiceContractsProtoModule.apppageplatform.shared.client_capabilities.Platform.toNumber("PLATFORM_APP")
	}
	
	for i, Value in getRuntimeSupportFields() do
		Config[i] = Value
	end
	return ClientCapabilities.new(Config)
end

return Module