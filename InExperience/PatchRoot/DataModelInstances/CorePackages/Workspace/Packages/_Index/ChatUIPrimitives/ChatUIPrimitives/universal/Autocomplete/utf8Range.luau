-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local function slice(Text: string, A: number, B: number): string?
	local Length = utf8.len(Text)
	
	if Length == nil then
		return nil
	elseif B < A then
		return ""
	elseif A < 1 or Length < B then
		return nil
	else
		local OffsetResult = utf8.offset(Text, A)
		
		if OffsetResult == nil then
			return nil
		else
			local OffsetResult1 = utf8.offset(Text, B + 1)
			
			return if OffsetResult1 == nil then string.sub(Text, OffsetResult) else string.sub(Text, OffsetResult, OffsetResult1 - 1)
		end
	end
end

return {
	splice = function(Text: string, A: number, B: number, Text1)
		local Length = utf8.len(Text)
		local Length1 = utf8.len(Text1)
		
		if Length == nil or Length1 == nil then
			return nil, nil
		elseif A < 1 or B < A or Length < B then
			return nil, nil
		else
			local OffsetResult = utf8.offset(Text, A)
			
			if OffsetResult == nil then
				return nil, nil
			else
				local OffsetResult1 = utf8.offset(Text, B + 1)
				
				return string.sub(Text, 1, OffsetResult - 1) .. Text1 .. (if OffsetResult1 == nil then "" else string.sub(Text, OffsetResult1)), A + Length1
			end
		end
	end,
	slice = slice,
	charAt = function(p1, p2)
		-- upvalues: slice (copy)
		return (slice(p1, p2, p2))
	end
}