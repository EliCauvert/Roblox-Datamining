-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local ProtoModule = require(script.Parent.Parent.Parent.proto)
local TypeRegistryModule = require(script.Parent.Parent.Parent.proto.typeRegistry)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy)
	return (setmetatable({
		seconds = if p1 == nil or p1.seconds == nil then 0 else p1.seconds,
		nanos = if p1 == nil or p1.nanos == nil then 0 else p1.nanos
	}, Module))
end

function Module:encode()
	-- upvalues: ProtoModule (copy)
	local Buf = buffer.create(0)
	local Count = 0
	
	if self.seconds ~= nil and self.seconds ~= 0 then
		local WriteTagResult, WriteTagResult2 = ProtoModule.writeTag(Buf, Count, 1, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult, WriteTagResult2, self.seconds)
	end
	if self.nanos ~= nil and self.nanos ~= 0 then
		local WriteTagResult1, WriteTagResult2_1 = ProtoModule.writeTag(Buf, Count, 2, ProtoModule.wireTypes.varint)
		Buf, Count = ProtoModule.writeVarInt(WriteTagResult1, WriteTagResult2_1, self.nanos)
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
			if Tag == 1 then
				NewModule.seconds, A = ProtoModule.readVarIntI64(Buf, A)
			elseif Tag == 2 then
				NewModule.nanos, A = ProtoModule.readVarIntI32(Buf, A)
			else
				local _
				_, A = ProtoModule.readVarInt(Buf, A)
			end
		elseif Tag2 == ProtoModule.wireTypes.lengthDelimited then
			local VarInt, VarInt2 = ProtoModule.readVarInt(Buf, A)
			A = VarInt2 + VarInt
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

local function serializeFractionalNanos(Nanos: number): string
	if Nanos % 1000000 == 0 then
		return string.format(".%03d", Nanos)
	elseif Nanos % 1000 == 0 then
		return string.format(".%06d", Nanos)
	else
		return string.format(".%09d", Nanos)
	end
end

local function deserializeFractionalNanos(p1)
	local InvalidNanosStringReceivedCouldnTTurnIntoANumber = assert(tonumber(p1), "Invalid nanos string received, couldn't turn into a number")
	
	for i = #p1 + 1, 9 do
		InvalidNanosStringReceivedCouldnTTurnIntoANumber += 10 ^ (i - 1)
	end
	return InvalidNanosStringReceivedCouldnTTurnIntoANumber
end

function Module:jsonEncode(): string
	-- upvalues: serializeFractionalNanos (copy)
	if self.seconds > 253402300799 then
		error("Invalid timestamp provided: years after 9999 are not supported")
	end
	if self.seconds < -62135596800 then
		error("Invalid timestamp provided: years before 0001 are not supported")
	end
	local DateInfo = os.date("!*t", self.seconds or 0)
	
	if DateInfo == nil then
		error("Invalid timestamp provided: exceeded supported timestamp range on this platform")
	end
	return string.format("%04d-%02d-%02dT%02d:%02d:%02d%sZ", DateInfo.year, DateInfo.month, DateInfo.day, DateInfo.hour, DateInfo.min, DateInfo.sec, if self.nanos == 0 then "" else serializeFractionalNanos(self.nanos))
end

function Module.jsonDecode(Text: string)
	-- upvalues: Module (copy)
	local Match, Match2, Match3, Match4, Match5, Match6, Match7 = string.match(Text, "^([0-9]+)-([0-9]+)-([0-9]+)T([0-9]+):([0-9]+):([0-9]+)(.*)Z$")
	
	if Match == nil or Match2 == nil or Match3 == nil or Match4 == nil or Match5 == nil or Match6 == nil or Match7 == nil then
		error("Invalid timestamp provided")
	end
	local InvalidNanosStringReceivedCouldnTTurnIntoANumber = 0
	
	if #Match7 ~= 0 then
		local Match1: string? = string.match(Match7, "^%.([0-9]+)$")
		
		if Match1 == nil then
			error("Invalid nanoseconds provided in timestamp: `" .. Match7 .. "`")
		end
		InvalidNanosStringReceivedCouldnTTurnIntoANumber = assert(tonumber(Match1), "Invalid nanos string received, couldn't turn into a number")
		
		for i = #Match1 + 1, 9 do
			InvalidNanosStringReceivedCouldnTTurnIntoANumber += 10 ^ (i - 1)
		end
	end
	return Module.new({
		seconds = os.time({
			year = assert(tonumber(Match), "Invalid formatted year"),
			month = assert(tonumber(Match2), "Invalid formatted month"),
			day = assert(tonumber(Match3), "Invalid formatted day"),
			hour = assert(tonumber(Match4), "Invalid formatted hour"),
			min = assert(tonumber(Match5), "Invalid formatted min"),
			sec = assert(tonumber(Match6), "Invalid formatted sec")
		}),
		nanos = InvalidNanosStringReceivedCouldnTTurnIntoANumber
	})
end

Module.descriptor = {
	name = "Timestamp",
	fullName = "google.protobuf.Timestamp"
}
local Data = { Timestamp = Module }
TypeRegistryModule.default:register(Data.Timestamp)

return { Timestamp = Data.Timestamp }