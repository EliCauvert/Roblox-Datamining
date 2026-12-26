-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local function readVarint(Buf, Offset: number)
	local NewBits = 0
	local A = 1
	
	for _ = 1, 10 do
		if buffer.len(Buf) <= Offset then
			error("MomentScene protobuf ended inside a varint")
		end
		local ByteValue = buffer.readu8(Buf, Offset)
		Offset += 1
		NewBits += bit32.band(ByteValue, 127) * A
		
		if ByteValue < 128 then
			return NewBits, Offset
		end
		A *= 128
	end
	error("MomentScene protobuf contains an invalid varint")
end

local function readLengthDelimited(Buf, p1)
	-- upvalues: readVarint (copy)
	local Varint, Varint2 = readVarint(Buf, p1)
	local NewVarint = Varint2 + Varint
	
	if Varint < 0 or buffer.len(Buf) < NewVarint then
		error("MomentScene protobuf contains an invalid byte field")
	end
	return buffer.readstring(Buf, Varint2, Varint), NewVarint
end

local function skipField(Buf, p1: number, p2): number
	-- upvalues: readVarint (copy), readLengthDelimited (copy)
	if p2 == 0 then
		local _
		_, p1 = readVarint(Buf, p1)
		
		return p1
	end
	if p2 == 1 then
		p1 += 8
	else
		if p2 == 2 then
			local _
			_, p1 = readLengthDelimited(Buf, p1)
			
			return p1
		end
		if p2 == 5 then
			p1 += 4
		else
			error(`MomentScene protobuf uses unsupported wire type {p2}`)
		end
	end
	if buffer.len(Buf) < p1 then
		error("MomentScene protobuf ended inside a fixed-width field")
	end
	return p1
end

return function(Buf)
	-- upvalues: readVarint (copy), readLengthDelimited (copy), skipField (copy)
	local T = {}
	local v1 = 0
	while v1 < buffer.len(Buf) do
		local Varint, Varint2 = readVarint(Buf, v1)
		local FlooredVarint = math.floor(Varint / 8)
		local VarintRemainder = Varint % 8
		
		if FlooredVarint == 0 then
			error("MomentScene protobuf contains field number zero")
		end
		if FlooredVarint == 1 or FlooredVarint == 5 then
			if VarintRemainder ~= 2 then
				error(`MomentScene protobuf field {FlooredVarint} has the wrong wire type`)
			end
			local LengthDelimited
			LengthDelimited, v12 = readLengthDelimited(Buf, Varint2)
			
			if FlooredVarint == 1 then
				T.camera_metadata = LengthDelimited
			else
				T.emote_name = LengthDelimited
			end
		elseif FlooredVarint >= 2 and FlooredVarint <= 4 then
			if VarintRemainder ~= 0 then
				error(`MomentScene protobuf field {FlooredVarint} has the wrong wire type`)
			end
			local Varint1
			Varint1, v12 = readVarint(Buf, Varint2)
			
			if FlooredVarint == 2 then
				T.outfit_id = Varint1
			elseif FlooredVarint == 3 then
				T.emote_asset_id = Varint1
			else
				T.background_asset_id = Varint1
			end
		else
			v1 = skipField(Buf, Varint2, VarintRemainder)
		end
	end
	return T
end