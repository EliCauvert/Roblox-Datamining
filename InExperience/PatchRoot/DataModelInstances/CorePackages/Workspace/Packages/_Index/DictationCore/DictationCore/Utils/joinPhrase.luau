-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local function isSpaceByte(ByteValue: number): boolean --[[ Line: 10 | Recovered 5 calls inlined by the compiler ]]
	return ByteValue == 32 or ByteValue ~= nil and (ByteValue >= 9 and ByteValue <= 13)
end

local function isBlank(Text: string): boolean --[[ Line: 14 | Recovered 2 calls inlined by the compiler ]]
	return string.find(Text, "%S") == nil
end

local function trim(Text: string): string
	-- upvalues: isSpaceByte (copy), isBlank (copy)
	local ByteValue = string.byte(Text, 1)
	
	if not isSpaceByte(ByteValue) then
		local ByteValue1 = string.byte(Text, -1)
		
		if not isSpaceByte(ByteValue1) then
			return Text
		end
	end
	return if isBlank(Text) then "" else string.match(Text, "^%s*(.*%S)") or ""
end

return function(Text1: string, Text: string): string
	-- upvalues: isSpaceByte (copy), isBlank (copy)
	local ByteValue = string.byte(Text, 1)
	local Flag = false
	local Match = nil
	
	if isSpaceByte(ByteValue) then
		Flag = true
	else
		local ByteValue1 = string.byte(Text, -1)
		
		if isSpaceByte(ByteValue1) then
			Flag = true
		else
			Match = Text
		end
	end
	if Flag then
		local IsBlank: boolean = isBlank(Text)
		Match = if IsBlank then "" else string.match(Text, "^%s*(.*%S)") or ""
	end
	if Match == "" then
		return Text1
	end
	if Text1 ~= "" then
		local ByteValue2 = string.byte(Text1, -1)
		
		if not isSpaceByte(ByteValue2) then
			return Text1 .. " " .. Match
		end
	end
	return Text1 .. Match
end