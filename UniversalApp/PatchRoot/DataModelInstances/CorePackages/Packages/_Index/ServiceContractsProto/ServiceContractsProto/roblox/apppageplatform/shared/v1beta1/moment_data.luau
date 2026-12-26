-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 25.1ms ]]

local ProtoModule = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local TypeRegistryModule = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local T = {}
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	return (setmetatable({
		moment_id = if p1 == nil or p1.moment_id == nil then nil else p1.moment_id,
		asset_id = if p1 == nil or p1.asset_id == nil then nil else p1.asset_id,
		creator_id = if p1 == nil or p1.creator_id == nil then nil else p1.creator_id,
		status = if p1 == nil or p1.status == nil then nil else p1.status,
		metadata = if p1 == nil or p1.metadata == nil then nil else p1.metadata
	}, Module))
end

function Module:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.moment_id ~= nil then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.moment_id)
	end
	if self.asset_id ~= nil then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.asset_id)
	end
	if self.creator_id ~= nil then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.creator_id)
	end
	if self.status ~= nil then
		local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult4, WriteTagResult2_3, self.status)
	end
	if self.metadata ~= nil then
		local EncodeResult = self.metadata:encode()
		local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult5, WriteTagResult2_4, EncodeResult, buffer.len(EncodeResult))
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
				NewModule.moment_id = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.asset_id = buffer.tostring(Buffer2)
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.creator_id = buffer.tostring(Buffer3)
			elseif Tag == 4 then
				local Buffer4
				Buffer4, A = ProtoModule.readBuffer(Buf, A)
				NewModule.status = buffer.tostring(Buffer4)
			elseif Tag == 5 then
				local Buffer5
				Buffer5, A = ProtoModule.readBuffer(Buf, A)
				NewModule.metadata = T.MomentData_MomentMetadata.decode(Buffer5)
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
	
	if self.moment_id ~= nil then
		T.momentId = self.moment_id
	end
	if self.asset_id ~= nil then
		T.assetId = self.asset_id
	end
	if self.creator_id ~= nil then
		T.creatorId = self.creator_id
	end
	if self.status ~= nil then
		T.status = self.status
	end
	if self.metadata ~= nil then
		T.metadata = self.metadata:jsonEncode()
	end
	return T
end

function Module:jsonDecode()
	-- upvalues: Module (copy), T (copy)
	local NewModule = Module.new()
	
	if self.moment_id ~= nil then
		NewModule.moment_id = self.moment_id
	end
	if self.momentId ~= nil then
		NewModule.moment_id = self.momentId
	end
	if self.asset_id ~= nil then
		NewModule.asset_id = self.asset_id
	end
	if self.assetId ~= nil then
		NewModule.asset_id = self.assetId
	end
	if self.creator_id ~= nil then
		NewModule.creator_id = self.creator_id
	end
	if self.creatorId ~= nil then
		NewModule.creator_id = self.creatorId
	end
	if self.status ~= nil then
		NewModule.status = self.status
	end
	if self.metadata ~= nil then
		NewModule.metadata = T.MomentData_MomentMetadata.jsonDecode(self.metadata)
	end
	return NewModule
end

Module.descriptor = {
	name = "MomentData",
	fullName = "roblox.apppageplatform.shared.v1beta1.MomentData"
}
T.MomentData = Module
TypeRegistryModule.default:register(T.MomentData)
local Module1 = {}
Module1.__index = Module1

function Module1.new(p1)
	-- upvalues: Module1 (copy)
	return (setmetatable({
		asset_total_duration_seconds = if p1 == nil or p1.asset_total_duration_seconds == nil then nil else p1.asset_total_duration_seconds,
		capture_type = if p1 == nil or p1.capture_type == nil then nil else p1.capture_type,
		description = if p1 == nil or p1.description == nil then nil else p1.description,
		capture_universe_id = if p1 == nil or p1.capture_universe_id == nil then nil else p1.capture_universe_id,
		capture_place_id = if p1 == nil or p1.capture_place_id == nil then nil else p1.capture_place_id,
		edits = if p1 == nil or p1.edits == nil then nil else p1.edits
	}, Module1))
end

function Module1:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.asset_total_duration_seconds ~= nil then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.i32)
		Buf, Count = ProtoModule.writeFloat(WriteTagResult, WriteTagResult2, self.asset_total_duration_seconds)
	end
	if self.capture_type ~= nil then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult1, WriteTagResult2_1, self.capture_type)
	end
	if self.description ~= nil then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult3, WriteTagResult2_2, self.description)
	end
	if self.capture_universe_id ~= nil then
		local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult4, WriteTagResult2_3, self.capture_universe_id)
	end
	if self.capture_place_id ~= nil then
		local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult5, WriteTagResult2_4, self.capture_place_id)
	end
	if self.edits ~= nil then
		local EncodeResult = self.edits:encode()
		local WriteTagResult6, WriteTagResult2_5 = ProtoModule.writeTag(Buf, Count, 6, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult6, WriteTagResult2_5, EncodeResult, buffer.len(EncodeResult))
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module1.decode(Buf)
	-- upvalues: Module1 (copy), ProtoModule (copy), T (copy)
	local NewModule = Module1.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			if Tag == 2 then
				local Buffer1
				Buffer1, A = ProtoModule.readBuffer(Buf, A)
				NewModule.capture_type = buffer.tostring(Buffer1)
			elseif Tag == 3 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.description = buffer.tostring(Buffer2)
			elseif Tag == 4 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				NewModule.capture_universe_id = buffer.tostring(Buffer3)
			elseif Tag == 5 then
				local Buffer4
				Buffer4, A = ProtoModule.readBuffer(Buf, A)
				NewModule.capture_place_id = buffer.tostring(Buffer4)
			elseif Tag == 6 then
				local Buffer5
				Buffer5, A = ProtoModule.readBuffer(Buf, A)
				NewModule.edits = T.MomentData_MomentMetadata_MomentEdits.decode(Buffer5)
			else
				local VarInt, VarInt2 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2 + VarInt
			end
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			if Tag == 1 then
				NewModule.asset_total_duration_seconds, A = ProtoModule.readFloat(Buf, A)
			else
				local _
				_, A = ProtoModule.readFixed32(Buf, A)
			end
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
	-- upvalues: ProtoModule (copy)
	local T = {}
	
	if self.asset_total_duration_seconds ~= nil then
		T.assetTotalDurationSeconds = ProtoModule.json.serializeNumber(self.asset_total_duration_seconds)
	end
	if self.capture_type ~= nil then
		T.captureType = self.capture_type
	end
	if self.description ~= nil then
		T.description = self.description
	end
	if self.capture_universe_id ~= nil then
		T.captureUniverseId = self.capture_universe_id
	end
	if self.capture_place_id ~= nil then
		T.capturePlaceId = self.capture_place_id
	end
	if self.edits ~= nil then
		T.edits = self.edits:jsonEncode()
	end
	return T
end

function Module1:jsonDecode()
	-- upvalues: Module1 (copy), ProtoModule (copy), T (copy)
	local NewModule = Module1.new()
	
	if self.asset_total_duration_seconds ~= nil then
		NewModule.asset_total_duration_seconds = ProtoModule.json.deserializeNumber(self.asset_total_duration_seconds)
	end
	if self.assetTotalDurationSeconds ~= nil then
		NewModule.asset_total_duration_seconds = ProtoModule.json.deserializeNumber(self.assetTotalDurationSeconds)
	end
	if self.capture_type ~= nil then
		NewModule.capture_type = self.capture_type
	end
	if self.captureType ~= nil then
		NewModule.capture_type = self.captureType
	end
	if self.description ~= nil then
		NewModule.description = self.description
	end
	if self.capture_universe_id ~= nil then
		NewModule.capture_universe_id = self.capture_universe_id
	end
	if self.captureUniverseId ~= nil then
		NewModule.capture_universe_id = self.captureUniverseId
	end
	if self.capture_place_id ~= nil then
		NewModule.capture_place_id = self.capture_place_id
	end
	if self.capturePlaceId ~= nil then
		NewModule.capture_place_id = self.capturePlaceId
	end
	if self.edits ~= nil then
		NewModule.edits = T.MomentData_MomentMetadata_MomentEdits.jsonDecode(self.edits)
	end
	return NewModule
end

Module1.descriptor = {
	name = "MomentData_MomentMetadata",
	fullName = "roblox.apppageplatform.shared.v1beta1.MomentMetadata"
}
T.MomentData_MomentMetadata = Module1
TypeRegistryModule.default:register(T.MomentData_MomentMetadata)
local Module2 = {}
Module2.__index = Module2

function Module2.new(p1)
	-- upvalues: Module2 (copy)
	return (setmetatable({
		music = if p1 == nil or p1.music == nil then nil else p1.music,
		trim = if p1 == nil or p1.trim == nil then nil else p1.trim,
		text_overlays = if p1 == nil or p1.text_overlays == nil then {} else p1.text_overlays
	}, Module2))
end

function Module2:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.music ~= nil then
		local EncodeResult = self.music:encode()
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, EncodeResult, buffer.len(EncodeResult))
	end
	if self.trim ~= nil then
		local EncodeResult = self.trim:encode()
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult1, WriteTagResult2_1, EncodeResult, buffer.len(EncodeResult))
	end
	if self.text_overlays ~= nil and #self.text_overlays > 0 then
		for _, TextOverlay in self.text_overlays do
			local EncodeResult = TextOverlay:encode()
			local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.lengthDelimited)
			Buf, Count = ProtoModule.writeBuffer(WriteTagResult3, WriteTagResult2_2, EncodeResult, buffer.len(EncodeResult))
		end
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
				NewModule.music = T.MomentData_MomentMetadata_MomentEdits_MusicEdit.decode(Buffer1)
			elseif Tag == 2 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.trim = T.MomentData_MomentMetadata_MomentEdits_TrimEdit.decode(Buffer2)
			elseif Tag == 3 then
				local Buffer3
				Buffer3, A = ProtoModule.readBuffer(Buf, A)
				table.insert(NewModule.text_overlays, T.MomentData_MomentMetadata_MomentEdits_TextOverlay.decode(Buffer3))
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
	
	if self.music ~= nil then
		T.music = self.music:jsonEncode()
	end
	if self.trim ~= nil then
		T.trim = self.trim:jsonEncode()
	end
	if self.text_overlays ~= nil and #self.text_overlays > 0 then
		local TextOverlays = {}
		
		for _, TextOverlay in self.text_overlays do
			table.insert(TextOverlays, TextOverlay:jsonEncode())
		end
		T.textOverlays = TextOverlays
	end
	return T
end

function Module2:jsonDecode()
	-- upvalues: Module2 (copy), T (copy)
	local NewModule = Module2.new()
	
	if self.music ~= nil then
		NewModule.music = T.MomentData_MomentMetadata_MomentEdits_MusicEdit.jsonDecode(self.music)
	end
	if self.trim ~= nil then
		NewModule.trim = T.MomentData_MomentMetadata_MomentEdits_TrimEdit.jsonDecode(self.trim)
	end
	if self.text_overlays ~= nil then
		local Text_overlays = {}
		
		for _, TextOverlay in self.text_overlays do
			table.insert(Text_overlays, T.MomentData_MomentMetadata_MomentEdits_TextOverlay.jsonDecode(TextOverlay))
		end
		NewModule.text_overlays = Text_overlays
	end
	if self.textOverlays ~= nil then
		local Text_overlays = {}
		
		for _, TextOverlay1 in self.textOverlays do
			table.insert(Text_overlays, T.MomentData_MomentMetadata_MomentEdits_TextOverlay.jsonDecode(TextOverlay1))
		end
		NewModule.text_overlays = Text_overlays
	end
	return NewModule
end

Module2.descriptor = {
	name = "MomentData_MomentMetadata_MomentEdits",
	fullName = "roblox.apppageplatform.shared.v1beta1.MomentEdits"
}
T.MomentData_MomentMetadata_MomentEdits = Module2
TypeRegistryModule.default:register(T.MomentData_MomentMetadata_MomentEdits)
local Module3 = {}
Module3.__index = Module3

function Module3.new(p1)
	-- upvalues: Module3 (copy)
	return (setmetatable({
		asset_id = if p1 == nil or p1.asset_id == nil then nil else p1.asset_id,
		start_time_seconds = if p1 == nil or p1.start_time_seconds == nil then nil else p1.start_time_seconds
	}, Module3))
end

function Module3:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.asset_id ~= nil then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.asset_id)
	end
	if self.start_time_seconds ~= nil then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.i32)
		Buf, Count = ProtoModule.writeFloat(WriteTagResult1, WriteTagResult2_1, self.start_time_seconds)
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module3.decode(Buf)
	-- upvalues: Module3 (copy), ProtoModule (copy)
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
				NewModule.asset_id = buffer.tostring(Buffer1)
			else
				local VarInt, VarInt2 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2 + VarInt
			end
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			if Tag == 2 then
				NewModule.start_time_seconds, A = ProtoModule.readFloat(Buf, A)
			else
				local _
				_, A = ProtoModule.readFixed32(Buf, A)
			end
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
	-- upvalues: ProtoModule (copy)
	local T = {}
	
	if self.asset_id ~= nil then
		T.assetId = self.asset_id
	end
	if self.start_time_seconds ~= nil then
		T.startTimeSeconds = ProtoModule.json.serializeNumber(self.start_time_seconds)
	end
	return T
end

function Module3:jsonDecode()
	-- upvalues: Module3 (copy), ProtoModule (copy)
	local NewModule = Module3.new()
	
	if self.asset_id ~= nil then
		NewModule.asset_id = self.asset_id
	end
	if self.assetId ~= nil then
		NewModule.asset_id = self.assetId
	end
	if self.start_time_seconds ~= nil then
		NewModule.start_time_seconds = ProtoModule.json.deserializeNumber(self.start_time_seconds)
	end
	if self.startTimeSeconds ~= nil then
		NewModule.start_time_seconds = ProtoModule.json.deserializeNumber(self.startTimeSeconds)
	end
	return NewModule
end

Module3.descriptor = {
	name = "MomentData_MomentMetadata_MomentEdits_MusicEdit",
	fullName = "roblox.apppageplatform.shared.v1beta1.MusicEdit"
}
T.MomentData_MomentMetadata_MomentEdits_MusicEdit = Module3
TypeRegistryModule.default:register(T.MomentData_MomentMetadata_MomentEdits_MusicEdit)
local Module4 = {}
Module4.__index = Module4

function Module4.new(p1)
	-- upvalues: Module4 (copy)
	return (setmetatable({
		start_time_seconds = if p1 == nil or p1.start_time_seconds == nil then nil else p1.start_time_seconds,
		end_time_seconds = if p1 == nil or p1.end_time_seconds == nil then nil else p1.end_time_seconds
	}, Module4))
end

function Module4:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.start_time_seconds ~= nil then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.i32)
		Buf, Count = ProtoModule.writeFloat(WriteTagResult, WriteTagResult2, self.start_time_seconds)
	end
	if self.end_time_seconds ~= nil then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.i32)
		Buf, Count = ProtoModule.writeFloat(WriteTagResult1, WriteTagResult2_1, self.end_time_seconds)
	end
	local Buf1 = buffer.create(Count)
	buffer.copy(Buf1, 0, Buf, 0, Count)
	
	return Buf1
end

function Module4.decode(Buf)
	-- upvalues: Module4 (copy), ProtoModule (copy)
	local NewModule = Module4.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			local _
			_, A = ProtoModule.readVarInt(Buf, A)
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			local VarInt, VarInt2 = ProtoModule.readVarInt(Buf, A)
			A = VarInt2 + VarInt
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			if Tag == 1 then
				NewModule.start_time_seconds, A = ProtoModule.readFloat(Buf, A)
			elseif Tag == 2 then
				NewModule.end_time_seconds, A = ProtoModule.readFloat(Buf, A)
			else
				local _
				_, A = ProtoModule.readFixed32(Buf, A)
			end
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
	-- upvalues: ProtoModule (copy)
	local T = {}
	
	if self.start_time_seconds ~= nil then
		T.startTimeSeconds = ProtoModule.json.serializeNumber(self.start_time_seconds)
	end
	if self.end_time_seconds ~= nil then
		T.endTimeSeconds = ProtoModule.json.serializeNumber(self.end_time_seconds)
	end
	return T
end

function Module4:jsonDecode()
	-- upvalues: Module4 (copy), ProtoModule (copy)
	local NewModule = Module4.new()
	
	if self.start_time_seconds ~= nil then
		NewModule.start_time_seconds = ProtoModule.json.deserializeNumber(self.start_time_seconds)
	end
	if self.startTimeSeconds ~= nil then
		NewModule.start_time_seconds = ProtoModule.json.deserializeNumber(self.startTimeSeconds)
	end
	if self.end_time_seconds ~= nil then
		NewModule.end_time_seconds = ProtoModule.json.deserializeNumber(self.end_time_seconds)
	end
	if self.endTimeSeconds ~= nil then
		NewModule.end_time_seconds = ProtoModule.json.deserializeNumber(self.endTimeSeconds)
	end
	return NewModule
end

Module4.descriptor = {
	name = "MomentData_MomentMetadata_MomentEdits_TrimEdit",
	fullName = "roblox.apppageplatform.shared.v1beta1.TrimEdit"
}
T.MomentData_MomentMetadata_MomentEdits_TrimEdit = Module4
TypeRegistryModule.default:register(T.MomentData_MomentMetadata_MomentEdits_TrimEdit)
local Module5 = {}
Module5.__index = Module5

function Module5.new(p1)
	-- upvalues: Module5 (copy)
	return (setmetatable({
		position = if p1 == nil or p1.position == nil then {} else p1.position,
		rotation = if p1 == nil or p1.rotation == nil then nil else p1.rotation,
		scale = if p1 == nil or p1.scale == nil then nil else p1.scale,
		text = if p1 == nil or p1.text == nil then nil else p1.text,
		style = if p1 == nil or p1.style == nil then nil else p1.style,
		z_index = if p1 == nil or p1.z_index == nil then nil else p1.z_index
	}, Module5))
end

function Module5:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.position ~= nil and #self.position > 0 then
		local Buf1 = buffer.create(0)
		local A = 0
		
		for _, Value in self.position do
			Buf1, A = ProtoModule.writeFloat(Buf1, A, Value)
		end
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult, WriteTagResult2, Buf1, A)
	end
	if self.rotation ~= nil then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.i32)
		Buf, Count = ProtoModule.writeFloat(WriteTagResult1, WriteTagResult2_1, self.rotation)
	end
	if self.scale ~= nil then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.i32)
		Buf, Count = ProtoModule.writeFloat(WriteTagResult3, WriteTagResult2_2, self.scale)
	end
	if self.text ~= nil then
		local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult4, WriteTagResult2_3, self.text)
	end
	if self.style ~= nil then
		local EncodeResult = self.style:encode()
		local WriteTagResult5, WriteTagResult2_4 = ProtoModule.writeTag(Buf, Count, 5, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult5, WriteTagResult2_4, EncodeResult, buffer.len(EncodeResult))
	end
	if self.z_index ~= nil then
		local WriteTagResult6, WriteTagResult2_5 = ProtoModule.writeTag(Buf, Count, 6, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult6, WriteTagResult2_5, self.z_index)
	end
	local Buf2 = buffer.create(Count)
	buffer.copy(Buf2, 0, Buf, 0, Count)
	
	return Buf2
end

function Module5.decode(Buf)
	-- upvalues: Module5 (copy), ProtoModule (copy), T (copy)
	local NewModule = Module5.new()
	local A = 0
	while A < buffer.len(Buf) do
		local Tag, Tag2
		Tag, Tag2, A = ProtoModule.readTag(Buf, A)
		
		if Tag2 == ProtoModule.wireTypes.varint then
			if Tag == 6 then
				NewModule.z_index, A = ProtoModule.readVarIntI32(Buf, A)
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		else
			if Tag2 == ProtoModule.wireTypes.lengthDelimited then
				if Tag == 1 then
					local VarInt
					VarInt, A = ProtoModule.readVarInt(Buf, A)
					local NewVarInt = A + VarInt
					while A < NewVarInt do
						local Float
						Float, A = ProtoModule.readFloat(Buf, A)
						table.insert(NewModule.position, Float)
					end
				elseif Tag == 4 then
					local Buffer1
					Buffer1, A = ProtoModule.readBuffer(Buf, A)
					NewModule.text = buffer.tostring(Buffer1)
				elseif Tag == 5 then
					local Buffer2
					Buffer2, A = ProtoModule.readBuffer(Buf, A)
					NewModule.style = T.MomentData_MomentMetadata_MomentEdits_TextOverlay_Style.decode(Buffer2)
				else
					local VarInt1, VarInt2 = ProtoModule.readVarInt(Buf, A)
					A = VarInt2 + VarInt1
				end
			elseif Tag2 == ProtoModule.wireTypes.i32 then
				if Tag == 1 then
					local Float1
					Float1, A = ProtoModule.readFloat(Buf, A)
					table.insert(NewModule.position, Float1)
				elseif Tag == 2 then
					NewModule.rotation, A = ProtoModule.readFloat(Buf, A)
				elseif Tag == 3 then
					NewModule.scale, A = ProtoModule.readFloat(Buf, A)
				else
					local _
					_, A = ProtoModule.readFixed32(Buf, A)
				end
			elseif Tag2 == ProtoModule.wireTypes.i64 then
				local _
				_, A = ProtoModule.readFixed64(Buf, A)
			else
				error("Unsupported wire type: " .. Tag2)
			end
		end
	end
	return NewModule
end

function Module5:jsonEncode()
	-- upvalues: ProtoModule (copy)
	local T = {}
	
	if self.position ~= nil and #self.position > 0 then
		local Position = {}
		
		for _, Value in self.position do
			table.insert(Position, ProtoModule.json.serializeNumber(Value))
		end
		T.position = Position
	end
	if self.rotation ~= nil then
		T.rotation = ProtoModule.json.serializeNumber(self.rotation)
	end
	if self.scale ~= nil then
		T.scale = ProtoModule.json.serializeNumber(self.scale)
	end
	if self.text ~= nil then
		T.text = self.text
	end
	if self.style ~= nil then
		T.style = self.style:jsonEncode()
	end
	if self.z_index ~= nil then
		T.zIndex = self.z_index
	end
	return T
end

function Module5:jsonDecode()
	-- upvalues: Module5 (copy), ProtoModule (copy), T (copy)
	local NewModule = Module5.new()
	
	if self.position ~= nil then
		local Position = {}
		
		for _, Value in self.position do
			table.insert(Position, ProtoModule.json.deserializeNumber(Value))
		end
		NewModule.position = Position
	end
	if self.rotation ~= nil then
		NewModule.rotation = ProtoModule.json.deserializeNumber(self.rotation)
	end
	if self.scale ~= nil then
		NewModule.scale = ProtoModule.json.deserializeNumber(self.scale)
	end
	if self.text ~= nil then
		NewModule.text = self.text
	end
	if self.style ~= nil then
		NewModule.style = T.MomentData_MomentMetadata_MomentEdits_TextOverlay_Style.jsonDecode(self.style)
	end
	if self.z_index ~= nil then
		NewModule.z_index = self.z_index
	end
	if self.zIndex ~= nil then
		NewModule.z_index = self.zIndex
	end
	return NewModule
end

Module5.descriptor = {
	name = "MomentData_MomentMetadata_MomentEdits_TextOverlay",
	fullName = "roblox.apppageplatform.shared.v1beta1.TextOverlay"
}
T.MomentData_MomentMetadata_MomentEdits_TextOverlay = Module5
TypeRegistryModule.default:register(T.MomentData_MomentMetadata_MomentEdits_TextOverlay)
local Module6 = {}
Module6.__index = Module6

function Module6.new(p1)
	-- upvalues: Module6 (copy)
	return (setmetatable({
		font = if p1 == nil or p1.font == nil then nil else p1.font,
		font_color = if p1 == nil or p1.font_color == nil then {} else p1.font_color,
		font_size = if p1 == nil or p1.font_size == nil then nil else p1.font_size,
		text_x_alignment = if p1 == nil or p1.text_x_alignment == nil then nil else p1.text_x_alignment
	}, Module6))
end

function Module6:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.font ~= nil then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult, WriteTagResult2, self.font)
	end
	if self.font_color ~= nil and #self.font_color > 0 then
		local Buf1 = buffer.create(0)
		local A = 0
		
		for _, Value in self.font_color do
			Buf1, A = ProtoModule.writeFloat(Buf1, A, Value)
		end
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeBuffer(WriteTagResult1, WriteTagResult2_1, Buf1, A)
	end
	if self.font_size ~= nil then
		local WriteTagResult3, WriteTagResult2_2 = ProtoModule.writeTag(Buf, Count, 3, ProtoModule.wireTypes.i32)
		Buf, Count = ProtoModule.writeFloat(WriteTagResult3, WriteTagResult2_2, self.font_size)
	end
	if self.text_x_alignment ~= nil then
		local WriteTagResult4, WriteTagResult2_3 = ProtoModule.writeTag(Buf, Count, 4, ProtoModule.wireTypes.lengthDelimited)
		Buf, Count = ProtoModule.writeString(WriteTagResult4, WriteTagResult2_3, self.text_x_alignment)
	end
	local Buf2 = buffer.create(Count)
	buffer.copy(Buf2, 0, Buf, 0, Count)
	
	return Buf2
end

function Module6.decode(Buf)
	-- upvalues: Module6 (copy), ProtoModule (copy)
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
				NewModule.font = buffer.tostring(Buffer1)
			elseif Tag == 2 then
				local VarInt
				VarInt, A = ProtoModule.readVarInt(Buf, A)
				local NewVarInt = A + VarInt
				while A < NewVarInt do
					local Float
					Float, A = ProtoModule.readFloat(Buf, A)
					table.insert(NewModule.font_color, Float)
				end
			elseif Tag == 4 then
				local Buffer2
				Buffer2, A = ProtoModule.readBuffer(Buf, A)
				NewModule.text_x_alignment = buffer.tostring(Buffer2)
			else
				local VarInt1, VarInt2 = ProtoModule.readVarInt(Buf, A)
				A = VarInt2 + VarInt1
			end
		elseif Tag2 == ProtoModule.wireTypes.i32 then
			if Tag == 2 then
				local Float1
				Float1, A = ProtoModule.readFloat(Buf, A)
				table.insert(NewModule.font_color, Float1)
			elseif Tag == 3 then
				NewModule.font_size, A = ProtoModule.readFloat(Buf, A)
			else
				local _
				_, A = ProtoModule.readFixed32(Buf, A)
			end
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
	-- upvalues: ProtoModule (copy)
	local T = {}
	
	if self.font ~= nil then
		T.font = self.font
	end
	if self.font_color ~= nil and #self.font_color > 0 then
		local FontColor = {}
		
		for _, Value in self.font_color do
			table.insert(FontColor, ProtoModule.json.serializeNumber(Value))
		end
		T.fontColor = FontColor
	end
	if self.font_size ~= nil then
		T.fontSize = ProtoModule.json.serializeNumber(self.font_size)
	end
	if self.text_x_alignment ~= nil then
		T.textXAlignment = self.text_x_alignment
	end
	return T
end

function Module6:jsonDecode()
	-- upvalues: Module6 (copy), ProtoModule (copy)
	local NewModule = Module6.new()
	
	if self.font ~= nil then
		NewModule.font = self.font
	end
	if self.font_color ~= nil then
		local Font_color = {}
		
		for _, Value in self.font_color do
			table.insert(Font_color, ProtoModule.json.deserializeNumber(Value))
		end
		NewModule.font_color = Font_color
	end
	if self.fontColor ~= nil then
		local Font_color = {}
		
		for _, Value1 in self.fontColor do
			table.insert(Font_color, ProtoModule.json.deserializeNumber(Value1))
		end
		NewModule.font_color = Font_color
	end
	if self.font_size ~= nil then
		NewModule.font_size = ProtoModule.json.deserializeNumber(self.font_size)
	end
	if self.fontSize ~= nil then
		NewModule.font_size = ProtoModule.json.deserializeNumber(self.fontSize)
	end
	if self.text_x_alignment ~= nil then
		NewModule.text_x_alignment = self.text_x_alignment
	end
	if self.textXAlignment ~= nil then
		NewModule.text_x_alignment = self.textXAlignment
	end
	return NewModule
end

Module6.descriptor = {
	name = "MomentData_MomentMetadata_MomentEdits_TextOverlay_Style",
	fullName = "roblox.apppageplatform.shared.v1beta1.Style"
}
T.MomentData_MomentMetadata_MomentEdits_TextOverlay_Style = Module6
TypeRegistryModule.default:register(T.MomentData_MomentMetadata_MomentEdits_TextOverlay_Style)

return {
	MomentData = T.MomentData,
	MomentData_MomentMetadata = T.MomentData_MomentMetadata,
	MomentData_MomentMetadata_MomentEdits = T.MomentData_MomentMetadata_MomentEdits,
	MomentData_MomentMetadata_MomentEdits_MusicEdit = T.MomentData_MomentMetadata_MomentEdits_MusicEdit,
	MomentData_MomentMetadata_MomentEdits_TrimEdit = T.MomentData_MomentMetadata_MomentEdits_TrimEdit,
	MomentData_MomentMetadata_MomentEdits_TextOverlay = T.MomentData_MomentMetadata_MomentEdits_TextOverlay,
	MomentData_MomentMetadata_MomentEdits_TextOverlay_Style = T.MomentData_MomentMetadata_MomentEdits_TextOverlay_Style
}