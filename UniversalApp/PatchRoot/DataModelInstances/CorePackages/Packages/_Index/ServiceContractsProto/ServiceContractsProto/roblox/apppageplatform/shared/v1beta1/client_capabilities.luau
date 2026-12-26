-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.8ms ]]

local ProtoModule = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TypeRegistryModule = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local T = {}
local ActionsModule = require(script.Parent.actions)
local CapabilityModule = require(script.Parent.capability)
local UiComponentTypeModule = require(script.Parent.ui_component_type)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: T (copy), Module (copy)
	return (setmetatable({
		enabled_capabilities = if p1 == nil or p1.enabled_capabilities == nil then {} else p1.enabled_capabilities,
		proto_version = if p1 == nil or p1.proto_version == nil then "" else p1.proto_version,
		platform = if p1 == nil or p1.platform == nil then assert(T.Platform.fromNumber(0), "Enum has no 0 default") else p1.platform,
		registered_ui_component_types = if p1 == nil or p1.registered_ui_component_types == nil then {} else p1.registered_ui_component_types,
		registered_action_types = if p1 == nil or p1.registered_action_types == nil then {} else p1.registered_action_types,
		runtime_flag_values = if p1 == nil or p1.runtime_flag_values == nil then {} else p1.runtime_flag_values
	}, Module))
end

function Module:encode()
	-- upvalues: ProtoModule (copy), CapabilityModule (copy), T (copy), UiComponentTypeModule (copy), ActionsModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.enabled_capabilities ~= nil and #self.enabled_capabilities > 0 then
		for _, EnabledCapability in self.enabled_capabilities do
			local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.varint)
			Buf, Count = ProtoModule.writeVarInt(WriteTagResult, WriteTagResult2, CapabilityModule.Capability.toNumber(EnabledCapability))
		end
	end
	if self.proto_version ~= nil and self.proto_version ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.proto_version)
	end
	if self.platform ~= nil and (self.platform ~= nil and self.platform ~= 0 or self.platform ~= T.Platform.fromNumber(0)) then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult3, WriteTagResult2_2, T.Platform.toNumber(self.platform))
	end
	if self.registered_ui_component_types ~= nil and #self.registered_ui_component_types > 0 then
		for _, RegisteredUiComponentType in self.registered_ui_component_types do
			local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.varint)
			Buf, Count = ProtoModule.writeVarInt(WriteTagResult4, WriteTagResult2_3, UiComponentTypeModule.UiComponentType.toNumber(RegisteredUiComponentType))
		end
	end
	if self.registered_action_types ~= nil and #self.registered_action_types > 0 then
		for _, RegisteredActionType in self.registered_action_types do
			local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.varint)
			Buf, Count = ProtoModule.writeVarInt(WriteTagResult5, WriteTagResult2_4, ActionsModule.ActionType.toNumber(RegisteredActionType))
		end
	end
	if self.runtime_flag_values ~= nil and next(self.runtime_flag_values) ~= nil then
		for i, RuntimeFlagValue in self.runtime_flag_values do
			local WriteTagResult6, WriteTagResult2_5 = ProtoModule.writeTag(buffer.create(0), 0, 1, ProtoModule.wireTypes.lengthDelimited)
			local WriteStringResult, WriteStringResult2 = ProtoModule.writeString(WriteTagResult6, WriteTagResult2_5, i)
			local WriteTagResult7, WriteTagResult2_6 = ProtoModule.writeTag(WriteStringResult, WriteStringResult2, 2, ProtoModule.wireTypes.varint)
			local WriteVarIntResult, WriteVarIntResult2 = ProtoModule.writeVarInt(WriteTagResult7, WriteTagResult2_6, if RuntimeFlagValue then 1 else 0)
			local WriteTagResult8, WriteTagResult2_7 = ProtoModule.writeTag(Buf, Count, 7, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult8, WriteTagResult2_7, WriteVarIntResult, WriteVarIntResult2)
		end
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module.decode(Buf)
	-- upvalues: Module (copy), ProtoModule (copy), CapabilityModule (copy), T (copy), UiComponentTypeModule (copy), ActionsModule (copy)
	local NewModule = Module.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			if Tag == 1 then
				local VarIntI32
				VarIntI32, A = ProtoModule.readVarIntI32(Buf, A)
				table.insert(NewModule.enabled_capabilities, CapabilityModule.Capability.fromNumber(VarIntI32) or VarIntI32)
			elseif Tag == 3 then
				local VarIntI32_1
				VarIntI32_1, A = ProtoModule.readVarIntI32(Buf, A)
				NewModule.platform = T.Platform.fromNumber(VarIntI32_1) or VarIntI32_1
			elseif Tag == 4 then
				local VarIntI32_2
				VarIntI32_2, A = ProtoModule.readVarIntI32(Buf, A)
				table.insert(NewModule.registered_ui_component_types, UiComponentTypeModule.UiComponentType.fromNumber(VarIntI32_2) or VarIntI32_2)
			elseif Tag == 5 then
				local VarIntI32_3
				VarIntI32_3, A = ProtoModule.readVarIntI32(Buf, A)
				table.insert(NewModule.registered_action_types, ActionsModule.ActionType.fromNumber(VarIntI32_3) or VarIntI32_3)
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 2 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.proto_version = buffer.tostring(Buffer1)
			elseif Tag == 7 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				local DecodeResult = T.ClientCapabilities_RuntimeFlagValuesEntry.decode(Buffer2)
				NewModule.runtime_flag_values[DecodeResult.key or ""] = DecodeResult.value or false
			else
				local VarInt, VarInt2 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2 + VarInt
			end
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			local _
			_, A = ProtoModule.readFixed32(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.i64 then
			local _
			_, A = ProtoModule.readFixed64(Buf, A)
		else
			error("Unsupported wire type: " .. Tag2)
		end
	end
	return NewModule
end

function Module:jsonEncode()
	-- upvalues: CapabilityModule (copy), T (copy), UiComponentTypeModule (copy), ActionsModule (copy)
	local T1 = {}
	
	if self.enabled_capabilities ~= nil and #self.enabled_capabilities > 0 then
		local EnabledCapabilities = {}
		
		for _, EnabledCapability in self.enabled_capabilities do
			table.insert(EnabledCapabilities, if typeof(EnabledCapability) == "number" then EnabledCapability else CapabilityModule.Capability.toNumber(EnabledCapability))
		end
		T1.enabledCapabilities = EnabledCapabilities
	end
	if self.proto_version ~= nil and self.proto_version ~= "" then
		T1.protoVersion = self.proto_version
	end
	if self.platform ~= nil and (self.platform ~= nil and self.platform ~= 0 or self.platform ~= T.Platform.fromNumber(0)) then
		T1.platform = if typeof(self.platform) == "number" then self.platform else T.Platform.toNumber(self.platform)
	end
	if self.registered_ui_component_types ~= nil and #self.registered_ui_component_types > 0 then
		local RegisteredUiComponentTypes = {}
		
		for _, RegisteredUiComponentType in self.registered_ui_component_types do
			table.insert(RegisteredUiComponentTypes, if typeof(RegisteredUiComponentType) == "number" then RegisteredUiComponentType else UiComponentTypeModule.UiComponentType.toNumber(RegisteredUiComponentType))
		end
		T1.registeredUiComponentTypes = RegisteredUiComponentTypes
	end
	if self.registered_action_types ~= nil and #self.registered_action_types > 0 then
		local RegisteredActionTypes = {}
		
		for _, RegisteredActionType in self.registered_action_types do
			table.insert(RegisteredActionTypes, if typeof(RegisteredActionType) == "number" then RegisteredActionType else ActionsModule.ActionType.toNumber(RegisteredActionType))
		end
		T1.registeredActionTypes = RegisteredActionTypes
	end
	if self.runtime_flag_values ~= nil and next(self.runtime_flag_values) ~= nil then
		local RuntimeFlagValues = {}
		
		for i, RuntimeFlagValue in self.runtime_flag_values do
			RuntimeFlagValues[i] = RuntimeFlagValue
		end
		T1.runtimeFlagValues = RuntimeFlagValues
	end
	return T1
end

function Module:jsonDecode()
	-- upvalues: Module (copy), CapabilityModule (copy), T (copy), UiComponentTypeModule (copy), ActionsModule (copy)
	local NewModule = Module.new()
	
	if self.enabled_capabilities ~= nil then
		local Enabled_capabilities = {}
		
		for _, EnabledCapability in self.enabled_capabilities do
			table.insert(Enabled_capabilities, (if typeof(EnabledCapability) == "number" then CapabilityModule.Capability.fromNumber(EnabledCapability) else CapabilityModule.Capability.fromName(EnabledCapability)) or EnabledCapability)
		end
		NewModule.enabled_capabilities = Enabled_capabilities
	end
	if self.enabledCapabilities ~= nil then
		local Enabled_capabilities = {}
		
		for _, EnabledCapability1 in self.enabledCapabilities do
			table.insert(Enabled_capabilities, (if typeof(EnabledCapability1) == "number" then CapabilityModule.Capability.fromNumber(EnabledCapability1) else CapabilityModule.Capability.fromName(EnabledCapability1)) or EnabledCapability1)
		end
		NewModule.enabled_capabilities = Enabled_capabilities
	end
	if self.proto_version ~= nil then
		NewModule.proto_version = self.proto_version
	end
	if self.protoVersion ~= nil then
		NewModule.proto_version = self.protoVersion
	end
	if self.platform ~= nil then
		NewModule.platform = (if typeof(self.platform) == "number" then T.Platform.fromNumber(self.platform) else T.Platform.fromName(self.platform)) or self.platform
	end
	if self.registered_ui_component_types ~= nil then
		local Registered_ui_component_types = {}
		
		for _, RegisteredUiComponentType in self.registered_ui_component_types do
			table.insert(Registered_ui_component_types, (if typeof(RegisteredUiComponentType) == "number" then UiComponentTypeModule.UiComponentType.fromNumber(RegisteredUiComponentType) else UiComponentTypeModule.UiComponentType.fromName(RegisteredUiComponentType)) or RegisteredUiComponentType)
		end
		NewModule.registered_ui_component_types = Registered_ui_component_types
	end
	if self.registeredUiComponentTypes ~= nil then
		local Registered_ui_component_types = {}
		
		for _, RegisteredUiComponentType1 in self.registeredUiComponentTypes do
			table.insert(Registered_ui_component_types, (if typeof(RegisteredUiComponentType1) == "number" then UiComponentTypeModule.UiComponentType.fromNumber(RegisteredUiComponentType1) else UiComponentTypeModule.UiComponentType.fromName(RegisteredUiComponentType1)) or RegisteredUiComponentType1)
		end
		NewModule.registered_ui_component_types = Registered_ui_component_types
	end
	if self.registered_action_types ~= nil then
		local Registered_action_types = {}
		
		for _, RegisteredActionType in self.registered_action_types do
			table.insert(Registered_action_types, (if typeof(RegisteredActionType) == "number" then ActionsModule.ActionType.fromNumber(RegisteredActionType) else ActionsModule.ActionType.fromName(RegisteredActionType)) or RegisteredActionType)
		end
		NewModule.registered_action_types = Registered_action_types
	end
	if self.registeredActionTypes ~= nil then
		local Registered_action_types = {}
		
		for _, RegisteredActionType1 in self.registeredActionTypes do
			table.insert(Registered_action_types, (if typeof(RegisteredActionType1) == "number" then ActionsModule.ActionType.fromNumber(RegisteredActionType1) else ActionsModule.ActionType.fromName(RegisteredActionType1)) or RegisteredActionType1)
		end
		NewModule.registered_action_types = Registered_action_types
	end
	if self.runtime_flag_values ~= nil then
		local Runtime_flag_values = {}
		
		for i, RuntimeFlagValue in self.runtime_flag_values do
			Runtime_flag_values[i] = RuntimeFlagValue
		end
		NewModule.runtime_flag_values = Runtime_flag_values
	end
	if self.runtimeFlagValues ~= nil then
		local Runtime_flag_values = {}
		
		for i1, RuntimeFlagValue1 in self.runtimeFlagValues do
			Runtime_flag_values[i1] = RuntimeFlagValue1
		end
		NewModule.runtime_flag_values = Runtime_flag_values
	end
	return NewModule
end

Module.descriptor = {
	name = "ClientCapabilities",
	fullName = "roblox.apppageplatform.shared.v1beta1.ClientCapabilities"
}
T.ClientCapabilities = Module
TypeRegistryModule.default:register(T.ClientCapabilities)
local Module1 = {}
Module1.__index = Module1

function Module1.new(p1)
	-- upvalues: Module1 (copy)
	return (setmetatable({
		key = if p1 == nil or p1.key == nil then "" else p1.key,
		value = p1 ~= nil and p1.value ~= nil and p1.value
	}, Module1))
end

function Module1:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.key ~= nil and self.key ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.key)
	end
	if self.value then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult1, WriteTagResult2_1, if self.value then 1 else 0)
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module1.decode(Buf)
	-- upvalues: Module1 (copy), ProtoModule (copy)
	local NewModule = Module1.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			if Tag == 2 then
				local VarInt
				VarInt, A = ProtoModule.readVarInt(Buf, A)
				NewModule.value = VarInt ~= 0
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.key = buffer.tostring(Buffer1)
			else
				local VarInt1, VarInt2 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2 + VarInt1
			end
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			local _
			_, A = ProtoModule.readFixed32(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.i64 then
			local _
			_, A = ProtoModule.readFixed64(Buf, A)
		else
			error("Unsupported wire type: " .. Tag2)
		end
	end
	return NewModule
end

function Module1:jsonEncode()
	local T = {}
	
	if self.key ~= nil and self.key ~= "" then
		T.key = self.key
	end
	if self.value then
		T.value = self.value
	end
	return T
end

function Module1:jsonDecode()
	-- upvalues: Module1 (copy)
	local NewModule = Module1.new()
	
	if self.key ~= nil then
		NewModule.key = self.key
	end
	if self.value ~= nil then
		NewModule.value = self.value
	end
	return NewModule
end

Module1.descriptor = {
	name = "ClientCapabilities_RuntimeFlagValuesEntry",
	fullName = "roblox.apppageplatform.shared.v1beta1.RuntimeFlagValuesEntry"
}
T.ClientCapabilities_RuntimeFlagValuesEntry = Module1
TypeRegistryModule.default:register(T.ClientCapabilities_RuntimeFlagValuesEntry)
T.Platform = {
	fromNumber = function(p1)
		return if p1 == 0 then "PLATFORM_INVALID" elseif p1 == 1 then "PLATFORM_WEB" elseif p1 == 2 then "PLATFORM_APP" else nil
	end,
	toNumber = function(p1)
		return if p1 == "PLATFORM_INVALID" then 0 elseif p1 == "PLATFORM_WEB" then 1 elseif p1 == "PLATFORM_APP" then 2 else p1
	end,
	fromName = function(p1)
		return if p1 == "PLATFORM_INVALID" then "PLATFORM_INVALID" elseif p1 == "PLATFORM_WEB" then "PLATFORM_WEB" elseif p1 == "PLATFORM_APP" then "PLATFORM_APP" else nil
	end
}

return {
	ClientCapabilities = T.ClientCapabilities,
	Platform = T.Platform
}