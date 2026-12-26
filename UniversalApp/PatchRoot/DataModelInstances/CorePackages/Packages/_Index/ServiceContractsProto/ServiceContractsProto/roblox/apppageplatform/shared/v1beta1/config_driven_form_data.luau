-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local ProtoModule = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TypeRegistryModule = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local StructModule = require(script.Parent.Parent.Parent.Parent.Parent.google.protobuf.struct)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	return (setmetatable({
		saved = if p1 == nil or p1.saved == nil then nil else p1.saved,
		catalogs = if p1 == nil or p1.catalogs == nil then nil else p1.catalogs,
		capabilities = if p1 == nil or p1.capabilities == nil then nil else p1.capabilities
	}, Module))
end

function Module:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.saved ~= nil then
		local EncodeResult = self.saved:encode()
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
	end
	if self.catalogs ~= nil then
		local EncodeResult = self.catalogs:encode()
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult1, WriteTagResult2_1, EncodeResult, buffer.len(EncodeResult))
	end
	if self.capabilities ~= nil then
		local EncodeResult = self.capabilities:encode()
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult3, WriteTagResult2_2, EncodeResult, buffer.len(EncodeResult))
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module.decode(Buf)
	-- upvalues: Module (copy), ProtoModule (copy), StructModule (copy)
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
				NewModule.saved = StructModule.Struct.decode(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.catalogs = StructModule.Struct.decode(Buffer2)
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.capabilities = StructModule.Struct.decode(Buffer3)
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
	
	if self.saved ~= nil then
		T.saved = self.saved:jsonEncode()
	end
	if self.catalogs ~= nil then
		T.catalogs = self.catalogs:jsonEncode()
	end
	if self.capabilities ~= nil then
		T.capabilities = self.capabilities:jsonEncode()
	end
	return T
end

function Module:jsonDecode()
	-- upvalues: Module (copy), StructModule (copy)
	local NewModule = Module.new()
	
	if self.saved ~= nil then
		NewModule.saved = StructModule.Struct.jsonDecode(self.saved)
	end
	if self.catalogs ~= nil then
		NewModule.catalogs = StructModule.Struct.jsonDecode(self.catalogs)
	end
	if self.capabilities ~= nil then
		NewModule.capabilities = StructModule.Struct.jsonDecode(self.capabilities)
	end
	return NewModule
end

Module.descriptor = {
	name = "ConfigDrivenFormInputData",
	fullName = "roblox.apppageplatform.shared.v1beta1.ConfigDrivenFormInputData"
}
local Data = { ConfigDrivenFormInputData = Module }
TypeRegistryModule.default:register(Data.ConfigDrivenFormInputData)

return {
	ConfigDrivenFormInputData = Data.ConfigDrivenFormInputData
}