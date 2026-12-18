local function _(p1): number
	local Total = 0
	
	for _, value in utf8.codes(p1) do
		Total += if value > 65535 then 2 else 1
	end
	return Total
end

local function getByteOffsetFromUtf16(p2, Total)
	local Total1 = 1
	
	for i, value in utf8.codes(p2) do
		if Total1 == Total then
			return i
		end
		Total1 += if value > 65535 then 2 else 1
	end
	return if Total1 == Total then #p2 + 1 else nil
end

return function(p3, Text: string, Total: number, p4, p5)
	-- upvalues: getByteOffsetFromUtf16 (copy)
	local P5 = p4 or 500
	local P6 = p5 or 100000
	local v1 = #Text - #p3
	
	if v1 < P5 or Total < 1 then
		return nil
	end
	local function _(p6: number)
		-- upvalues: Text (copy), v1 (copy), p3 (copy)
		return if p6 >= 1 and string.sub(Text, 1, p6 - 1) .. string.sub(Text, p6 + v1) == p3 then p6 else nil
	end
	
	local _ = function(StartIndex: number): string
		-- upvalues: Text (copy), v1 (copy)
		return (string.sub(Text, StartIndex, StartIndex + v1 - 1))
	end
	
	local ByteOffsetFromUtf = getByteOffsetFromUtf16(Text, Total) or 0
	local StartIndex1 = if ByteOffsetFromUtf >= 1 and string.sub(Text, 1, ByteOffsetFromUtf - 1) .. string.sub(Text, ByteOffsetFromUtf + v1) == p3 then ByteOffsetFromUtf else nil
	local TotalDelta = Total - v1
	local StartIndex = (if TotalDelta >= 1 and string.sub(Text, 1, TotalDelta - 1) .. string.sub(Text, TotalDelta + v1) == p3 then TotalDelta else nil) or StartIndex1
	
	if StartIndex == nil then
		return nil
	end
	local Segment = string.sub(Text, StartIndex, StartIndex + v1 - 1)
	
	if StartIndex1 ~= nil and string.sub(Text, StartIndex1, StartIndex1 + v1 - 1) ~= Segment then
		return nil
	end
	local Length = utf8.len(Segment)
	
	if Length ~= nil and Length >= P5 then
		local Total1 = 0
		
		for _, value in utf8.codes(Segment) do
			Total1 += if value > 65535 then 2 else 1
		end
		if P6 >= Total1 then
			return { pastedText = Segment, cursorPosition = StartIndex }
		end
	end
	return nil
end