-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 21.8ms ]]

local ProtoModule = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TypeRegistryModule = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local T = {}
local ClientCapabilitiesModule = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
local DisplayLocationModule = require(script.Parent.Parent.Parent.shared.v1beta1.display_location)
local TemplateEntryModule = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: DisplayLocationModule (copy), Module (copy)
	return (setmetatable({
		display_location = if p1 == nil or p1.display_location == nil then assert(DisplayLocationModule.DisplayLocation.fromNumber(0), "Enum has no 0 default") else p1.display_location,
		roblox_component_to_template_id = if p1 == nil or p1.roblox_component_to_template_id == nil then {} else p1.roblox_component_to_template_id
	}, Module))
end

function Module:encode()
	-- upvalues: DisplayLocationModule (copy), ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.display_location ~= nil and (self.display_location ~= nil and self.display_location ~= 0 or self.display_location ~= DisplayLocationModule.DisplayLocation.fromNumber(0)) then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult, WriteTagResult2, DisplayLocationModule.DisplayLocation.toNumber(self.display_location))
	end
	if self.roblox_component_to_template_id ~= nil and next(self.roblox_component_to_template_id) ~= nil then
		for i, Value in self.roblox_component_to_template_id do
			local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(buffer.create(0), 0, 1, ProtoModule.wireTypes.lengthDelimited)
			local WriteStringResult, WriteStringResult2 = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, i)
			local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(WriteStringResult, WriteStringResult2, 2, ProtoModule.wireTypes.lengthDelimited)
			local WriteStringResult1, WriteStringResult2_1 = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, Value)
			local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult4, WriteTagResult2_3, WriteStringResult1, WriteStringResult2_1)
		end
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module.decode(Buf)
	-- upvalues: Module (copy), ProtoModule (copy), DisplayLocationModule (copy), T (copy)
	local NewModule = Module.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			if Tag == 1 then
				local VarIntI32
				VarIntI32, A = ProtoModule.readVarIntI32(Buf, A)
				NewModule.display_location = DisplayLocationModule.DisplayLocation.fromNumber(VarIntI32) or VarIntI32
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 2 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				local DecodeResult = T.DisplayLocationTemplateMapping_RobloxComponentToTemplateIdEntry.decode(Buffer1)
				NewModule.roblox_component_to_template_id[DecodeResult.key or ""] = DecodeResult.value or ""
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
	-- upvalues: DisplayLocationModule (copy)
	local T = {}
	
	if self.display_location ~= nil and (self.display_location ~= nil and self.display_location ~= 0 or self.display_location ~= DisplayLocationModule.DisplayLocation.fromNumber(0)) then
		T.displayLocation = if typeof(self.display_location) == "number" then self.display_location else DisplayLocationModule.DisplayLocation.toNumber(self.display_location)
	end
	if self.roblox_component_to_template_id ~= nil and next(self.roblox_component_to_template_id) ~= nil then
		local RobloxComponentToTemplateId = {}
		
		for i, Value in self.roblox_component_to_template_id do
			RobloxComponentToTemplateId[i] = Value
		end
		T.robloxComponentToTemplateId = RobloxComponentToTemplateId
	end
	return T
end

function Module:jsonDecode()
	-- upvalues: Module (copy), DisplayLocationModule (copy)
	local NewModule = Module.new()
	
	if self.display_location ~= nil then
		NewModule.display_location = (if typeof(self.display_location) == "number" then DisplayLocationModule.DisplayLocation.fromNumber(self.display_location) else DisplayLocationModule.DisplayLocation.fromName(self.display_location)) or self.display_location
	end
	if self.displayLocation ~= nil then
		NewModule.display_location = (if typeof(self.displayLocation) == "number" then DisplayLocationModule.DisplayLocation.fromNumber(self.displayLocation) else DisplayLocationModule.DisplayLocation.fromName(self.displayLocation)) or self.displayLocation
	end
	if self.roblox_component_to_template_id ~= nil then
		local Roblox_component_to_template_id = {}
		
		for i, Value in self.roblox_component_to_template_id do
			Roblox_component_to_template_id[i] = Value
		end
		NewModule.roblox_component_to_template_id = Roblox_component_to_template_id
	end
	if self.robloxComponentToTemplateId ~= nil then
		local Roblox_component_to_template_id = {}
		
		for i1, Value1 in self.robloxComponentToTemplateId do
			Roblox_component_to_template_id[i1] = Value1
		end
		NewModule.roblox_component_to_template_id = Roblox_component_to_template_id
	end
	return NewModule
end

Module.descriptor = {
	name = "DisplayLocationTemplateMapping",
	fullName = "roblox.apppageplatform.templates.v1beta1.DisplayLocationTemplateMapping"
}
T.DisplayLocationTemplateMapping = Module
TypeRegistryModule.default:register(T.DisplayLocationTemplateMapping)
local Module1 = {}
Module1.__index = Module1

function Module1.new(p1)
	-- upvalues: Module1 (copy)
	return (setmetatable({
		key = if p1 == nil or p1.key == nil then "" else p1.key,
		value = if p1 == nil or p1.value == nil then "" else p1.value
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
	if self.value ~= nil and self.value ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.value)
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
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.key = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.value = buffer.tostring(Buffer2)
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

function Module1:jsonEncode()
	local T = {}
	
	if self.key ~= nil and self.key ~= "" then
		T.key = self.key
	end
	if self.value ~= nil and self.value ~= "" then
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
	name = "DisplayLocationTemplateMapping_RobloxComponentToTemplateIdEntry",
	fullName = "roblox.apppageplatform.templates.v1beta1.RobloxComponentToTemplateIdEntry"
}
T.DisplayLocationTemplateMapping_RobloxComponentToTemplateIdEntry = Module1
TypeRegistryModule.default:register(T.DisplayLocationTemplateMapping_RobloxComponentToTemplateIdEntry)
local Module2 = {}
Module2.__index = Module2

function Module2.new(p1)
	-- upvalues: Module2 (copy)
	return (setmetatable({
		display_locations = if p1 == nil or p1.display_locations == nil then {} else p1.display_locations,
		client_capabilities = if p1 == nil or p1.client_capabilities == nil then nil else p1.client_capabilities,
		cached_component_mappings = if p1 == nil or p1.cached_component_mappings == nil then {} else p1.cached_component_mappings,
		locale = if p1 == nil or p1.locale == nil then "" else p1.locale
	}, Module2))
end

function Module2:encode()
	-- upvalues: ProtoModule (copy), DisplayLocationModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.display_locations ~= nil and #self.display_locations > 0 then
		for _, DisplayLocation in self.display_locations do
			local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.varint)
			Buf, Count = ProtoModule.writeVarInt(WriteTagResult, WriteTagResult2, DisplayLocationModule.DisplayLocation.toNumber(DisplayLocation))
		end
	end
	if self.client_capabilities ~= nil then
		local EncodeResult = self.client_capabilities:encode()
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult1, WriteTagResult2_1, EncodeResult, buffer.len(EncodeResult))
	end
	if self.cached_component_mappings ~= nil and #self.cached_component_mappings > 0 then
		for _, CachedComponentMapping in self.cached_component_mappings do
			local EncodeResult = CachedComponentMapping:encode()
			local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult3, WriteTagResult2_2, EncodeResult, buffer.len(EncodeResult))
		end
	end
	if self.locale ~= nil and self.locale ~= "" then
		local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult4, WriteTagResult2_3, self.locale)
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module2.decode(Buf)
	-- upvalues: Module2 (copy), ProtoModule (copy), DisplayLocationModule (copy), ClientCapabilitiesModule (copy), T (copy)
	local NewModule = Module2.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			if Tag == 1 then
				local VarIntI32
				VarIntI32, A = ProtoModule.readVarIntI32(Buf, A)
				table.insert(NewModule.display_locations, DisplayLocationModule.DisplayLocation.fromNumber(VarIntI32) or VarIntI32)
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 2 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.client_capabilities = ClientCapabilitiesModule.ClientCapabilities.decode(Buffer1)
			elseif Tag == 3 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.cached_component_mappings, T.DisplayLocationTemplateMapping.decode(Buffer2))
			elseif Tag == 4 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.locale = buffer.tostring(Buffer3)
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

function Module2:jsonEncode()
	-- upvalues: DisplayLocationModule (copy)
	local T = {}
	
	if self.display_locations ~= nil and #self.display_locations > 0 then
		local DisplayLocations = {}
		
		for _, DisplayLocation in self.display_locations do
			table.insert(DisplayLocations, if typeof(DisplayLocation) == "number" then DisplayLocation else DisplayLocationModule.DisplayLocation.toNumber(DisplayLocation))
		end
		T.displayLocations = DisplayLocations
	end
	if self.client_capabilities ~= nil then
		T.clientCapabilities = self.client_capabilities:jsonEncode()
	end
	if self.cached_component_mappings ~= nil and #self.cached_component_mappings > 0 then
		local CachedComponentMappings = {}
		
		for _, CachedComponentMapping in self.cached_component_mappings do
			table.insert(CachedComponentMappings, CachedComponentMapping:jsonEncode())
		end
		T.cachedComponentMappings = CachedComponentMappings
	end
	if self.locale ~= nil and self.locale ~= "" then
		T.locale = self.locale
	end
	return T
end

function Module2:jsonDecode()
	-- upvalues: Module2 (copy), DisplayLocationModule (copy), ClientCapabilitiesModule (copy), T (copy)
	local NewModule = Module2.new()
	
	if self.display_locations ~= nil then
		local Display_locations = {}
		
		for _, DisplayLocation in self.display_locations do
			table.insert(Display_locations, (if typeof(DisplayLocation) == "number" then DisplayLocationModule.DisplayLocation.fromNumber(DisplayLocation) else DisplayLocationModule.DisplayLocation.fromName(DisplayLocation)) or DisplayLocation)
		end
		NewModule.display_locations = Display_locations
	end
	if self.displayLocations ~= nil then
		local Display_locations = {}
		
		for _, DisplayLocation1 in self.displayLocations do
			table.insert(Display_locations, (if typeof(DisplayLocation1) == "number" then DisplayLocationModule.DisplayLocation.fromNumber(DisplayLocation1) else DisplayLocationModule.DisplayLocation.fromName(DisplayLocation1)) or DisplayLocation1)
		end
		NewModule.display_locations = Display_locations
	end
	if self.client_capabilities ~= nil then
		NewModule.client_capabilities = ClientCapabilitiesModule.ClientCapabilities.jsonDecode(self.client_capabilities)
	end
	if self.clientCapabilities ~= nil then
		NewModule.client_capabilities = ClientCapabilitiesModule.ClientCapabilities.jsonDecode(self.clientCapabilities)
	end
	if self.cached_component_mappings ~= nil then
		local Cached_component_mappings = {}
		
		for _, CachedComponentMapping in self.cached_component_mappings do
			table.insert(Cached_component_mappings, T.DisplayLocationTemplateMapping.jsonDecode(CachedComponentMapping))
		end
		NewModule.cached_component_mappings = Cached_component_mappings
	end
	if self.cachedComponentMappings ~= nil then
		local Cached_component_mappings = {}
		
		for _, CachedComponentMapping1 in self.cachedComponentMappings do
			table.insert(Cached_component_mappings, T.DisplayLocationTemplateMapping.jsonDecode(CachedComponentMapping1))
		end
		NewModule.cached_component_mappings = Cached_component_mappings
	end
	if self.locale ~= nil then
		NewModule.locale = self.locale
	end
	return NewModule
end

Module2.descriptor = {
	name = "GetTemplatesRequest",
	fullName = "roblox.apppageplatform.templates.v1beta1.GetTemplatesRequest"
}
T.GetTemplatesRequest = Module2
TypeRegistryModule.default:register(T.GetTemplatesRequest)
local Module3 = {}
Module3.__index = Module3

function Module3.new(p1)
	-- upvalues: Module3 (copy)
	return (setmetatable({
		templates = if p1 == nil or p1.templates == nil then {} else p1.templates,
		component_mappings = if p1 == nil or p1.component_mappings == nil then {} else p1.component_mappings,
		valid_cached_component_mappings = if p1 == nil or p1.valid_cached_component_mappings == nil then {} else p1.valid_cached_component_mappings,
		localized_literals = if p1 == nil or p1.localized_literals == nil then {} else p1.localized_literals
	}, Module3))
end

function Module3:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.templates ~= nil and next(self.templates) ~= nil then
		for i, Template in self.templates do
			local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(buffer.create(0), 0, 1, ProtoModule.wireTypes.lengthDelimited)
			local WriteStringResult, WriteStringResult2 = ProtoModule.writeString(WriteTagResult, WriteTagResult2, i)
			local EncodeResult = Template:encode()
			local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(WriteStringResult, WriteStringResult2, 2, ProtoModule.wireTypes.lengthDelimited)
			local WriteBufferResult, WriteBufferResult2 = ProtoModule.writeBuffer(WriteTagResult1, WriteTagResult2_1, EncodeResult, buffer.len(EncodeResult))
			local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult3, WriteTagResult2_2, WriteBufferResult, WriteBufferResult2)
		end
	end
	if self.component_mappings ~= nil and #self.component_mappings > 0 then
		for _, ComponentMapping in self.component_mappings do
			local EncodeResult = ComponentMapping:encode()
			local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult4, WriteTagResult2_3, EncodeResult, buffer.len(EncodeResult))
		end
	end
	if self.valid_cached_component_mappings ~= nil and #self.valid_cached_component_mappings > 0 then
		for _, ValidCachedComponentMapping in self.valid_cached_component_mappings do
			local EncodeResult = ValidCachedComponentMapping:encode()
			local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult5, WriteTagResult2_4, EncodeResult, buffer.len(EncodeResult))
		end
	end
	if self.localized_literals ~= nil and next(self.localized_literals) ~= nil then
		for i1, LocalizedLiteral in self.localized_literals do
			local WriteTagResult6, WriteTagResult2_5 = ProtoModule.writeTag(buffer.create(0), 0, 1, ProtoModule.wireTypes.lengthDelimited)
			local WriteStringResult1, WriteStringResult2_1 = ProtoModule.writeString(WriteTagResult6, WriteTagResult2_5, i1)
			local WriteTagResult7, WriteTagResult2_6 = ProtoModule.writeTag(WriteStringResult1, WriteStringResult2_1, 2, ProtoModule.wireTypes.lengthDelimited)
			local WriteStringResult3, WriteStringResult2_2 = ProtoModule.writeString(WriteTagResult7, WriteTagResult2_6, LocalizedLiteral)
			local WriteTagResult8, WriteTagResult2_7 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult8, WriteTagResult2_7, WriteStringResult3, WriteStringResult2_2)
		end
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module3.decode(Buf)
	-- upvalues: Module3 (copy), ProtoModule (copy), T (copy), TemplateEntryModule (copy)
	local NewModule = Module3.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				local DecodeResult = T.GetTemplatesResponse_TemplatesEntry.decode(Buffer1)
				local NewResult = TemplateEntryModule.TemplateEntry.new()
				NewModule.templates[DecodeResult.key or ""] = DecodeResult.value or NewResult
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.component_mappings, T.DisplayLocationTemplateMapping.decode(Buffer2))
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.valid_cached_component_mappings, T.DisplayLocationTemplateMapping.decode(Buffer3))
			elseif Tag == 4 then
				local Buffer4
				Buffer4, A = ProtoModule.readBuffer(Buf, A)
				local DecodeResult = T.GetTemplatesResponse_LocalizedLiteralsEntry.decode(Buffer4)
				NewModule.localized_literals[DecodeResult.key or ""] = DecodeResult.value or ""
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

function Module3:jsonEncode()
	local T = {}
	
	if self.templates ~= nil and next(self.templates) ~= nil then
		local Templates = {}
		
		for i, Template in self.templates do
			Templates[i] = Template:jsonEncode()
		end
		T.templates = Templates
	end
	if self.component_mappings ~= nil and #self.component_mappings > 0 then
		local ComponentMappings = {}
		
		for _, ComponentMapping in self.component_mappings do
			table.insert(ComponentMappings, ComponentMapping:jsonEncode())
		end
		T.componentMappings = ComponentMappings
	end
	if self.valid_cached_component_mappings ~= nil and #self.valid_cached_component_mappings > 0 then
		local ValidCachedComponentMappings = {}
		
		for _, ValidCachedComponentMapping in self.valid_cached_component_mappings do
			table.insert(ValidCachedComponentMappings, ValidCachedComponentMapping:jsonEncode())
		end
		T.validCachedComponentMappings = ValidCachedComponentMappings
	end
	if self.localized_literals ~= nil and next(self.localized_literals) ~= nil then
		local LocalizedLiterals = {}
		
		for i1, LocalizedLiteral in self.localized_literals do
			LocalizedLiterals[i1] = LocalizedLiteral
		end
		T.localizedLiterals = LocalizedLiterals
	end
	return T
end

function Module3:jsonDecode()
	-- upvalues: Module3 (copy), TemplateEntryModule (copy), T (copy)
	local NewModule = Module3.new()
	
	if self.templates ~= nil then
		local Templates = {}
		
		for i, Template in self.templates do
			Templates[i] = TemplateEntryModule.TemplateEntry.jsonDecode(Template)
		end
		NewModule.templates = Templates
	end
	if self.component_mappings ~= nil then
		local Component_mappings = {}
		
		for _, ComponentMapping in self.component_mappings do
			table.insert(Component_mappings, T.DisplayLocationTemplateMapping.jsonDecode(ComponentMapping))
		end
		NewModule.component_mappings = Component_mappings
	end
	if self.componentMappings ~= nil then
		local Component_mappings = {}
		
		for _, ComponentMapping1 in self.componentMappings do
			table.insert(Component_mappings, T.DisplayLocationTemplateMapping.jsonDecode(ComponentMapping1))
		end
		NewModule.component_mappings = Component_mappings
	end
	if self.valid_cached_component_mappings ~= nil then
		local Valid_cached_component_mappings = {}
		
		for _, ValidCachedComponentMapping in self.valid_cached_component_mappings do
			table.insert(Valid_cached_component_mappings, T.DisplayLocationTemplateMapping.jsonDecode(ValidCachedComponentMapping))
		end
		NewModule.valid_cached_component_mappings = Valid_cached_component_mappings
	end
	if self.validCachedComponentMappings ~= nil then
		local Valid_cached_component_mappings = {}
		
		for _, ValidCachedComponentMapping1 in self.validCachedComponentMappings do
			table.insert(Valid_cached_component_mappings, T.DisplayLocationTemplateMapping.jsonDecode(ValidCachedComponentMapping1))
		end
		NewModule.valid_cached_component_mappings = Valid_cached_component_mappings
	end
	if self.localized_literals ~= nil then
		local Localized_literals = {}
		
		for i1, LocalizedLiteral in self.localized_literals do
			Localized_literals[i1] = LocalizedLiteral
		end
		NewModule.localized_literals = Localized_literals
	end
	if self.localizedLiterals ~= nil then
		local Localized_literals = {}
		
		for i2, LocalizedLiteral1 in self.localizedLiterals do
			Localized_literals[i2] = LocalizedLiteral1
		end
		NewModule.localized_literals = Localized_literals
	end
	return NewModule
end

Module3.descriptor = {
	name = "GetTemplatesResponse",
	fullName = "roblox.apppageplatform.templates.v1beta1.GetTemplatesResponse"
}
T.GetTemplatesResponse = Module3
TypeRegistryModule.default:register(T.GetTemplatesResponse)
local Module4 = {}
Module4.__index = Module4

function Module4.new(p1)
	-- upvalues: Module4 (copy)
	return (setmetatable({
		key = if p1 == nil or p1.key == nil then "" else p1.key,
		value = if p1 == nil or p1.value == nil then nil else p1.value
	}, Module4))
end

function Module4:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.key ~= nil and self.key ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.key)
	end
	if self.value ~= nil then
		local EncodeResult = self.value:encode()
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult1, WriteTagResult2_1, EncodeResult, buffer.len(EncodeResult))
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module4.decode(Buf)
	-- upvalues: Module4 (copy), ProtoModule (copy), TemplateEntryModule (copy)
	local NewModule = Module4.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.key = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.value = TemplateEntryModule.TemplateEntry.decode(Buffer2)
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

function Module4:jsonEncode()
	local T = {}
	
	if self.key ~= nil and self.key ~= "" then
		T.key = self.key
	end
	if self.value ~= nil then
		T.value = self.value:jsonEncode()
	end
	return T
end

function Module4:jsonDecode()
	-- upvalues: Module4 (copy), TemplateEntryModule (copy)
	local NewModule = Module4.new()
	
	if self.key ~= nil then
		NewModule.key = self.key
	end
	if self.value ~= nil then
		NewModule.value = TemplateEntryModule.TemplateEntry.jsonDecode(self.value)
	end
	return NewModule
end

Module4.descriptor = {
	name = "GetTemplatesResponse_TemplatesEntry",
	fullName = "roblox.apppageplatform.templates.v1beta1.TemplatesEntry"
}
T.GetTemplatesResponse_TemplatesEntry = Module4
TypeRegistryModule.default:register(T.GetTemplatesResponse_TemplatesEntry)
local Module5 = {}
Module5.__index = Module5

function Module5.new(p1)
	-- upvalues: Module5 (copy)
	return (setmetatable({
		key = if p1 == nil or p1.key == nil then "" else p1.key,
		value = if p1 == nil or p1.value == nil then "" else p1.value
	}, Module5))
end

function Module5:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.key ~= nil and self.key ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.key)
	end
	if self.value ~= nil and self.value ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.value)
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module5.decode(Buf)
	-- upvalues: Module5 (copy), ProtoModule (copy)
	local NewModule = Module5.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 1 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.key = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.value = buffer.tostring(Buffer2)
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

function Module5:jsonEncode()
	local T = {}
	
	if self.key ~= nil and self.key ~= "" then
		T.key = self.key
	end
	if self.value ~= nil and self.value ~= "" then
		T.value = self.value
	end
	return T
end

function Module5:jsonDecode()
	-- upvalues: Module5 (copy)
	local NewModule = Module5.new()
	
	if self.key ~= nil then
		NewModule.key = self.key
	end
	if self.value ~= nil then
		NewModule.value = self.value
	end
	return NewModule
end

Module5.descriptor = {
	name = "GetTemplatesResponse_LocalizedLiteralsEntry",
	fullName = "roblox.apppageplatform.templates.v1beta1.LocalizedLiteralsEntry"
}
T.GetTemplatesResponse_LocalizedLiteralsEntry = Module5
TypeRegistryModule.default:register(T.GetTemplatesResponse_LocalizedLiteralsEntry)

return {
	DisplayLocationTemplateMapping = T.DisplayLocationTemplateMapping,
	GetTemplatesRequest = T.GetTemplatesRequest,
	GetTemplatesResponse = T.GetTemplatesResponse
}