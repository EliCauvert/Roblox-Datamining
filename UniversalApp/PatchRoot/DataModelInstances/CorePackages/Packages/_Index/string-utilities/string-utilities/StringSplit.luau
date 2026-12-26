-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local function StringSplit(Text: string, Pattern: string, A: number)
	-- upvalues: StringSplit (copy)
	if #Text == 0 then
		return if string.find(Text, Pattern) then {} else { "" }
	end
	if not A then
		A = -1
	end
	if A == 1 then
		return { Text }
	end
	if not Pattern then
		Pattern = "%s+"
	end
	local StartIndex, EndIndex = string.find(Text, Pattern)
	
	if not StartIndex then
		return { Text }
	end
	if EndIndex < 1 then
		local StartIndex1, EndIndex1 = string.find(string.sub(Text, 2), Pattern)
		StartIndex = StartIndex1 + 1
		EndIndex = EndIndex1 + 1
	end
	local Segment = string.sub(Text, 1, StartIndex - 1)
	local Segment1 = string.sub(Text, EndIndex + 1)
	
	if #Segment1 == 0 and StartIndex <= EndIndex then
		return { Segment, Segment1 }
	else
		local StringSplitResult = StringSplit(Segment1, Pattern, A - 1)
		table.insert(StringSplitResult, 1, Segment)
		
		return StringSplitResult
	end
end

return StringSplit