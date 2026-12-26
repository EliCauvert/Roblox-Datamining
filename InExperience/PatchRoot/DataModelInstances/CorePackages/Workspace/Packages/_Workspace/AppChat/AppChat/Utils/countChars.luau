-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Character = utf8.char(8205)

return function(Text: string): number
	-- upvalues: Character (copy)
	if utf8.len(Text) == nil then
		return #Text
	end
	local NewLargest = 0
	
	for i, Value in utf8.graphemes(Text) do
		local Count = 0
		
		for _, Value1 in string.split(string.sub(Text, i, Value), Character) do
			if Value1 ~= "" then
				Count += 1
			end
		end
		NewLargest += math.max(Count, 1)
	end
	return NewLargest
end