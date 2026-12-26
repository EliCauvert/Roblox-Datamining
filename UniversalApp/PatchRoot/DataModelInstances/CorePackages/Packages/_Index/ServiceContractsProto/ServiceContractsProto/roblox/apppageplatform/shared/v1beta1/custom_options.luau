-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local ProtoModule = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TypeRegistryModule = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	return (setmetatable({
		name = if p1 == nil or p1.name == nil then "" else p1.name,
		description = if p1 == nil or p1.description == nil then "" else p1.description
	}, Module))
end

function Module:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.name ~= nil and self.name ~= "" then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.name)
	end
	if self.description ~= nil and self.description ~= "" then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.description)
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module.decode(Buf)
	-- upvalues: Module (copy), ProtoModule (copy)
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
				NewModule.name = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.description = buffer.tostring(Buffer2)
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
	
	if self.name ~= nil and self.name ~= "" then
		T.name = self.name
	end
	if self.description ~= nil and self.description ~= "" then
		T.description = self.description
	end
	return T
end

function Module:jsonDecode()
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	
	if self.name ~= nil then
		NewModule.name = self.name
	end
	if self.description ~= nil then
		NewModule.description = self.description
	end
	return NewModule
end

Module.descriptor = {
	name = "ClientSideHydrationField",
	fullName = "roblox.apppageplatform.shared.v1beta1.ClientSideHydrationField"
}
local Data = { ClientSideHydrationField = Module }
TypeRegistryModule.default:register(Data.ClientSideHydrationField)

return { ClientSideHydrationField = Data.ClientSideHydrationField }