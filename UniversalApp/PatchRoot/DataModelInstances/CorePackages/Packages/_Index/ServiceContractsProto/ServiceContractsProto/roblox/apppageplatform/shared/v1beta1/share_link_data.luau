-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 24.0ms ]]

local ProtoModule = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TypeRegistryModule = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local T = {}
local PropTypesModule = require(script.Parent.prop_types)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	return (setmetatable({
		kind = if p1 == nil or p1.kind == nil then nil else p1.kind
	}, Module))
end

function Module:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.kind ~= nil and self.kind.type == "literal" then
		local EncodeResult = self.kind.value:encode()
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module.decode(Buf)
	-- upvalues: Module (copy), ProtoModule (copy), T (copy)
	local NewModule = Module.new()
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
				NewModule.kind = {
					type = "literal",
					value = T.GenericShareLinkData_GenericShareLinkLiteralData.decode(Buffer1)
				}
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
	local T = {}
	
	if self.kind ~= nil and self.kind.type == "literal" then
		T.literal = self.kind.value:jsonEncode()
	end
	return T
end

function Module:jsonDecode()
	-- upvalues: Module (copy), T (copy)
	local NewModule = Module.new()
	
	if self.literal ~= nil then
		NewModule.kind = {
			type = "literal",
			value = T.GenericShareLinkData_GenericShareLinkLiteralData.jsonDecode(self.literal)
		}
	end
	return NewModule
end

Module.descriptor = {
	name = "GenericShareLinkData",
	fullName = "roblox.apppageplatform.shared.v1beta1.GenericShareLinkData"
}
T.GenericShareLinkData = Module
TypeRegistryModule.default:register(T.GenericShareLinkData)
local Module1 = {}
Module1.__index = Module1

function Module1.new(p1)
	-- upvalues: Module1 (copy)
	return (setmetatable({
		url = if p1 == nil or p1.url == nil then nil else p1.url,
		share_url_context = if p1 == nil or p1.share_url_context == nil then nil else p1.share_url_context
	}, Module1))
end

function Module1:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.url ~= nil then
		local EncodeResult = self.url:encode()
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
	end
	if self.share_url_context ~= nil then
		local EncodeResult = self.share_url_context:encode()
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult1, WriteTagResult2_1, EncodeResult, buffer.len(EncodeResult))
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module1.decode(Buf)
	-- upvalues: Module1 (copy), ProtoModule (copy), PropTypesModule (copy)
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
				NewModule.url = PropTypesModule.StringProp.decode(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.share_url_context = PropTypesModule.StringProp.decode(Buffer2)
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
	
	if self.url ~= nil then
		T.url = self.url:jsonEncode()
	end
	if self.share_url_context ~= nil then
		T.shareUrlContext = self.share_url_context:jsonEncode()
	end
	return T
end

function Module1:jsonDecode()
	-- upvalues: Module1 (copy), PropTypesModule (copy)
	local NewModule = Module1.new()
	
	if self.url ~= nil then
		NewModule.url = PropTypesModule.StringProp.jsonDecode(self.url)
	end
	if self.share_url_context ~= nil then
		NewModule.share_url_context = PropTypesModule.StringProp.jsonDecode(self.share_url_context)
	end
	if self.shareUrlContext ~= nil then
		NewModule.share_url_context = PropTypesModule.StringProp.jsonDecode(self.shareUrlContext)
	end
	return NewModule
end

Module1.descriptor = {
	name = "GenericShareLinkData_GenericShareLinkLiteralData",
	fullName = "roblox.apppageplatform.shared.v1beta1.GenericShareLinkLiteralData"
}
T.GenericShareLinkData_GenericShareLinkLiteralData = Module1
TypeRegistryModule.default:register(T.GenericShareLinkData_GenericShareLinkLiteralData)
local Module2 = {}
Module2.__index = Module2

function Module2.new(p1)
	-- upvalues: Module2 (copy)
	return (setmetatable({
		kind = if p1 == nil or p1.kind == nil then nil else p1.kind
	}, Module2))
end

function Module2:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.kind ~= nil and self.kind.type == "literal" then
		local EncodeResult = self.kind.value:encode()
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module2.decode(Buf)
	-- upvalues: Module2 (copy), ProtoModule (copy), T (copy)
	local NewModule = Module2.new()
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
				NewModule.kind = {
					type = "literal",
					value = T.ShareLinkFetchData_ShareLinkFetchLiteralData.decode(Buffer1)
				}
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
	local T = {}
	
	if self.kind ~= nil and self.kind.type == "literal" then
		T.literal = self.kind.value:jsonEncode()
	end
	return T
end

function Module2:jsonDecode()
	-- upvalues: Module2 (copy), T (copy)
	local NewModule = Module2.new()
	
	if self.literal ~= nil then
		NewModule.kind = {
			type = "literal",
			value = T.ShareLinkFetchData_ShareLinkFetchLiteralData.jsonDecode(self.literal)
		}
	end
	return NewModule
end

Module2.descriptor = {
	name = "ShareLinkFetchData",
	fullName = "roblox.apppageplatform.shared.v1beta1.ShareLinkFetchData"
}
T.ShareLinkFetchData = Module2
TypeRegistryModule.default:register(T.ShareLinkFetchData)
local Module3 = {}
Module3.__index = Module3

function Module3.new(p1)
	-- upvalues: Module3 (copy)
	return (setmetatable({
		share_url_context = if p1 == nil or p1.share_url_context == nil then nil else p1.share_url_context,
		link_type = if p1 == nil or p1.link_type == nil then nil else p1.link_type,
		link_data = if p1 == nil or p1.link_data == nil then nil else p1.link_data
	}, Module3))
end

function Module3:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.share_url_context ~= nil then
		local EncodeResult = self.share_url_context:encode()
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
	end
	if self.link_type ~= nil then
		local EncodeResult = self.link_type:encode()
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult1, WriteTagResult2_1, EncodeResult, buffer.len(EncodeResult))
	end
	if self.link_data ~= nil then
		local EncodeResult = self.link_data:encode()
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult3, WriteTagResult2_2, EncodeResult, buffer.len(EncodeResult))
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module3.decode(Buf)
	-- upvalues: Module3 (copy), ProtoModule (copy), PropTypesModule (copy), T (copy)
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
				NewModule.share_url_context = PropTypesModule.StringProp.decode(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.link_type = PropTypesModule.StringProp.decode(Buffer2)
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.link_data = T.ShareLinkPayload.decode(Buffer3)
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
	
	if self.share_url_context ~= nil then
		T.shareUrlContext = self.share_url_context:jsonEncode()
	end
	if self.link_type ~= nil then
		T.linkType = self.link_type:jsonEncode()
	end
	if self.link_data ~= nil then
		T.linkData = self.link_data:jsonEncode()
	end
	return T
end

function Module3:jsonDecode()
	-- upvalues: Module3 (copy), PropTypesModule (copy), T (copy)
	local NewModule = Module3.new()
	
	if self.share_url_context ~= nil then
		NewModule.share_url_context = PropTypesModule.StringProp.jsonDecode(self.share_url_context)
	end
	if self.shareUrlContext ~= nil then
		NewModule.share_url_context = PropTypesModule.StringProp.jsonDecode(self.shareUrlContext)
	end
	if self.link_type ~= nil then
		NewModule.link_type = PropTypesModule.StringProp.jsonDecode(self.link_type)
	end
	if self.linkType ~= nil then
		NewModule.link_type = PropTypesModule.StringProp.jsonDecode(self.linkType)
	end
	if self.link_data ~= nil then
		NewModule.link_data = T.ShareLinkPayload.jsonDecode(self.link_data)
	end
	if self.linkData ~= nil then
		NewModule.link_data = T.ShareLinkPayload.jsonDecode(self.linkData)
	end
	return NewModule
end

Module3.descriptor = {
	name = "ShareLinkFetchData_ShareLinkFetchLiteralData",
	fullName = "roblox.apppageplatform.shared.v1beta1.ShareLinkFetchLiteralData"
}
T.ShareLinkFetchData_ShareLinkFetchLiteralData = Module3
TypeRegistryModule.default:register(T.ShareLinkFetchData_ShareLinkFetchLiteralData)
local Module4 = {}
Module4.__index = Module4

function Module4.new(p1)
	-- upvalues: Module4 (copy)
	return (setmetatable({
		oneof_prop = if p1 == nil or p1.oneof_prop == nil then nil else p1.oneof_prop
	}, Module4))
end

function Module4:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.oneof_prop ~= nil then
		if self.oneof_prop.type == "experience_share_link_payload" then
			local EncodeResult = self.oneof_prop.value:encode()
			local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
		elseif self.oneof_prop.type == "event_share_link_payload" then
			local EncodeResult = self.oneof_prop.value:encode()
			local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult1, WriteTagResult2_1, EncodeResult, buffer.len(EncodeResult))
		elseif self.oneof_prop.type == "landing_page_share_link_payload" then
			local EncodeResult = self.oneof_prop.value:encode()
			local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult3, WriteTagResult2_2, EncodeResult, buffer.len(EncodeResult))
		end
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module4.decode(Buf)
	-- upvalues: Module4 (copy), ProtoModule (copy), T (copy)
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
				NewModule.oneof_prop = {
					type = "experience_share_link_payload",
					value = T.ExperienceShareLinkPayload.decode(Buffer1)
				}
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.oneof_prop = {
					type = "event_share_link_payload",
					value = T.EventShareLinkPayload.decode(Buffer2)
				}
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.oneof_prop = {
					type = "landing_page_share_link_payload",
					value = T.LandingPageShareLinkPayload.decode(Buffer3)
				}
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
	
	if self.oneof_prop ~= nil then
		if self.oneof_prop.type == "experience_share_link_payload" then
			T.experienceShareLinkPayload = self.oneof_prop.value:jsonEncode()
			
			return T
		end
		if self.oneof_prop.type == "event_share_link_payload" then
			T.eventShareLinkPayload = self.oneof_prop.value:jsonEncode()
			
			return T
		end
		if self.oneof_prop.type == "landing_page_share_link_payload" then
			T.landingPageShareLinkPayload = self.oneof_prop.value:jsonEncode()
		end
	end
	return T
end

function Module4:jsonDecode()
	-- upvalues: Module4 (copy), T (copy)
	local NewModule = Module4.new()
	
	if self.experience_share_link_payload ~= nil then
		NewModule.oneof_prop = {
			type = "experience_share_link_payload",
			value = T.ExperienceShareLinkPayload.jsonDecode(self.experience_share_link_payload)
		}
	end
	if self.experienceShareLinkPayload ~= nil then
		NewModule.oneof_prop = {
			type = "experience_share_link_payload",
			value = T.ExperienceShareLinkPayload.jsonDecode(self.experienceShareLinkPayload)
		}
	end
	if self.event_share_link_payload ~= nil then
		NewModule.oneof_prop = {
			type = "event_share_link_payload",
			value = T.EventShareLinkPayload.jsonDecode(self.event_share_link_payload)
		}
	end
	if self.eventShareLinkPayload ~= nil then
		NewModule.oneof_prop = {
			type = "event_share_link_payload",
			value = T.EventShareLinkPayload.jsonDecode(self.eventShareLinkPayload)
		}
	end
	if self.landing_page_share_link_payload ~= nil then
		NewModule.oneof_prop = {
			type = "landing_page_share_link_payload",
			value = T.LandingPageShareLinkPayload.jsonDecode(self.landing_page_share_link_payload)
		}
	end
	if self.landingPageShareLinkPayload ~= nil then
		NewModule.oneof_prop = {
			type = "landing_page_share_link_payload",
			value = T.LandingPageShareLinkPayload.jsonDecode(self.landingPageShareLinkPayload)
		}
	end
	return NewModule
end

Module4.descriptor = {
	name = "ShareLinkPayload",
	fullName = "roblox.apppageplatform.shared.v1beta1.ShareLinkPayload"
}
T.ShareLinkPayload = Module4
TypeRegistryModule.default:register(T.ShareLinkPayload)
local Module5 = {}
Module5.__index = Module5

function Module5.new(p1)
	-- upvalues: Module5 (copy)
	return (setmetatable({
		kind = if p1 == nil or p1.kind == nil then nil else p1.kind
	}, Module5))
end

function Module5:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.kind ~= nil and self.kind.type == "literal" then
		local EncodeResult = self.kind.value:encode()
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module5.decode(Buf)
	-- upvalues: Module5 (copy), ProtoModule (copy), T (copy)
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
				NewModule.kind = {
					type = "literal",
					value = T.ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload.decode(Buffer1)
				}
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
	
	if self.kind ~= nil and self.kind.type == "literal" then
		T.literal = self.kind.value:jsonEncode()
	end
	return T
end

function Module5:jsonDecode()
	-- upvalues: Module5 (copy), T (copy)
	local NewModule = Module5.new()
	
	if self.literal ~= nil then
		NewModule.kind = {
			type = "literal",
			value = T.ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload.jsonDecode(self.literal)
		}
	end
	return NewModule
end

Module5.descriptor = {
	name = "ExperienceShareLinkPayload",
	fullName = "roblox.apppageplatform.shared.v1beta1.ExperienceShareLinkPayload"
}
T.ExperienceShareLinkPayload = Module5
TypeRegistryModule.default:register(T.ExperienceShareLinkPayload)
local Module6 = {}
Module6.__index = Module6

function Module6.new(p1)
	-- upvalues: Module6 (copy)
	return (setmetatable({
		universe_id = if p1 == nil or p1.universe_id == nil then nil else p1.universe_id
	}, Module6))
end

function Module6:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.universe_id ~= nil then
		local EncodeResult = self.universe_id:encode()
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module6.decode(Buf)
	-- upvalues: Module6 (copy), ProtoModule (copy), PropTypesModule (copy)
	local NewModule = Module6.new()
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
				NewModule.universe_id = PropTypesModule.StringProp.decode(Buffer1)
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

function Module6:jsonEncode()
	local T = {}
	
	if self.universe_id ~= nil then
		T.universeId = self.universe_id:jsonEncode()
	end
	return T
end

function Module6:jsonDecode()
	-- upvalues: Module6 (copy), PropTypesModule (copy)
	local NewModule = Module6.new()
	
	if self.universe_id ~= nil then
		NewModule.universe_id = PropTypesModule.StringProp.jsonDecode(self.universe_id)
	end
	if self.universeId ~= nil then
		NewModule.universe_id = PropTypesModule.StringProp.jsonDecode(self.universeId)
	end
	return NewModule
end

Module6.descriptor = {
	name = "ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload",
	fullName = "roblox.apppageplatform.shared.v1beta1.ExperienceShareLinkLiteralPayload"
}
T.ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload = Module6
TypeRegistryModule.default:register(T.ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload)
local Module7 = {}
Module7.__index = Module7

function Module7.new(p1)
	-- upvalues: Module7 (copy)
	return (setmetatable({
		kind = if p1 == nil or p1.kind == nil then nil else p1.kind
	}, Module7))
end

function Module7:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.kind ~= nil and self.kind.type == "literal" then
		local EncodeResult = self.kind.value:encode()
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module7.decode(Buf)
	-- upvalues: Module7 (copy), ProtoModule (copy), T (copy)
	local NewModule = Module7.new()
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
				NewModule.kind = {
					type = "literal",
					value = T.EventShareLinkPayload_EventShareLinkLiteralPayload.decode(Buffer1)
				}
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

function Module7:jsonEncode()
	local T = {}
	
	if self.kind ~= nil and self.kind.type == "literal" then
		T.literal = self.kind.value:jsonEncode()
	end
	return T
end

function Module7:jsonDecode()
	-- upvalues: Module7 (copy), T (copy)
	local NewModule = Module7.new()
	
	if self.literal ~= nil then
		NewModule.kind = {
			type = "literal",
			value = T.EventShareLinkPayload_EventShareLinkLiteralPayload.jsonDecode(self.literal)
		}
	end
	return NewModule
end

Module7.descriptor = {
	name = "EventShareLinkPayload",
	fullName = "roblox.apppageplatform.shared.v1beta1.EventShareLinkPayload"
}
T.EventShareLinkPayload = Module7
TypeRegistryModule.default:register(T.EventShareLinkPayload)
local Module8 = {}
Module8.__index = Module8

function Module8.new(p1)
	-- upvalues: Module8 (copy)
	return (setmetatable({
		event_id = if p1 == nil or p1.event_id == nil then nil else p1.event_id
	}, Module8))
end

function Module8:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.event_id ~= nil then
		local EncodeResult = self.event_id:encode()
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module8.decode(Buf)
	-- upvalues: Module8 (copy), ProtoModule (copy), PropTypesModule (copy)
	local NewModule = Module8.new()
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
				NewModule.event_id = PropTypesModule.StringProp.decode(Buffer1)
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

function Module8:jsonEncode()
	local T = {}
	
	if self.event_id ~= nil then
		T.eventId = self.event_id:jsonEncode()
	end
	return T
end

function Module8:jsonDecode()
	-- upvalues: Module8 (copy), PropTypesModule (copy)
	local NewModule = Module8.new()
	
	if self.event_id ~= nil then
		NewModule.event_id = PropTypesModule.StringProp.jsonDecode(self.event_id)
	end
	if self.eventId ~= nil then
		NewModule.event_id = PropTypesModule.StringProp.jsonDecode(self.eventId)
	end
	return NewModule
end

Module8.descriptor = {
	name = "EventShareLinkPayload_EventShareLinkLiteralPayload",
	fullName = "roblox.apppageplatform.shared.v1beta1.EventShareLinkLiteralPayload"
}
T.EventShareLinkPayload_EventShareLinkLiteralPayload = Module8
TypeRegistryModule.default:register(T.EventShareLinkPayload_EventShareLinkLiteralPayload)
local Module9 = {}
Module9.__index = Module9

function Module9.new(p1)
	-- upvalues: Module9 (copy)
	return (setmetatable({
		kind = if p1 == nil or p1.kind == nil then nil else p1.kind
	}, Module9))
end

function Module9:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.kind ~= nil and self.kind.type == "literal" then
		local EncodeResult = self.kind.value:encode()
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module9.decode(Buf)
	-- upvalues: Module9 (copy), ProtoModule (copy), T (copy)
	local NewModule = Module9.new()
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
				NewModule.kind = {
					type = "literal",
					value = T.LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload.decode(Buffer1)
				}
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

function Module9:jsonEncode()
	local T = {}
	
	if self.kind ~= nil and self.kind.type == "literal" then
		T.literal = self.kind.value:jsonEncode()
	end
	return T
end

function Module9:jsonDecode()
	-- upvalues: Module9 (copy), T (copy)
	local NewModule = Module9.new()
	
	if self.literal ~= nil then
		NewModule.kind = {
			type = "literal",
			value = T.LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload.jsonDecode(self.literal)
		}
	end
	return NewModule
end

Module9.descriptor = {
	name = "LandingPageShareLinkPayload",
	fullName = "roblox.apppageplatform.shared.v1beta1.LandingPageShareLinkPayload"
}
T.LandingPageShareLinkPayload = Module9
TypeRegistryModule.default:register(T.LandingPageShareLinkPayload)
local Module10 = {}
Module10.__index = Module10

function Module10.new(p1)
	-- upvalues: Module10 (copy)
	return (setmetatable({
		page = if p1 == nil or p1.page == nil then nil else p1.page
	}, Module10))
end

function Module10:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.page ~= nil then
		local EncodeResult = self.page:encode()
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module10.decode(Buf)
	-- upvalues: Module10 (copy), ProtoModule (copy), PropTypesModule (copy)
	local NewModule = Module10.new()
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
				NewModule.page = PropTypesModule.StringProp.decode(Buffer1)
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

function Module10:jsonEncode()
	local T = {}
	
	if self.page ~= nil then
		T.page = self.page:jsonEncode()
	end
	return T
end

function Module10:jsonDecode()
	-- upvalues: Module10 (copy), PropTypesModule (copy)
	local NewModule = Module10.new()
	
	if self.page ~= nil then
		NewModule.page = PropTypesModule.StringProp.jsonDecode(self.page)
	end
	return NewModule
end

Module10.descriptor = {
	name = "LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload",
	fullName = "roblox.apppageplatform.shared.v1beta1.LandingPageShareLinkLiteralPayload"
}
T.LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload = Module10
TypeRegistryModule.default:register(T.LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload)

return {
	GenericShareLinkData = T.GenericShareLinkData,
	GenericShareLinkData_GenericShareLinkLiteralData = T.GenericShareLinkData_GenericShareLinkLiteralData,
	ShareLinkFetchData = T.ShareLinkFetchData,
	ShareLinkFetchData_ShareLinkFetchLiteralData = T.ShareLinkFetchData_ShareLinkFetchLiteralData,
	ShareLinkPayload = T.ShareLinkPayload,
	ExperienceShareLinkPayload = T.ExperienceShareLinkPayload,
	ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload = T.ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload,
	EventShareLinkPayload = T.EventShareLinkPayload,
	EventShareLinkPayload_EventShareLinkLiteralPayload = T.EventShareLinkPayload_EventShareLinkLiteralPayload,
	LandingPageShareLinkPayload = T.LandingPageShareLinkPayload,
	LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload = T.LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload
}