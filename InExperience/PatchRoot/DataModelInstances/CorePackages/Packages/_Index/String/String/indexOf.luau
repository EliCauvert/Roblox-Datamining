-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Text = "([" .. ("$%^()-[].?"):gsub("(.)", "%%%1") .. "])"

return function(Text1: string, Text2: string, A: number)
	-- upvalues: Text (copy)
	local CountText1 = #Text1
	local B = if A == nil then 1 elseif A < 1 then 1 else A
	
	if #Text2 == 0 then
		return if CountText1 < B then CountText1 else B
	end
	if CountText1 < B then
		return -1
	end
	local _1 = Text2:gsub(Text, "%%%1")
	local Count_1 = #_1
	
	for i = B, CountText1 do
		if string.sub(Text1, i, i + Count_1 - 1) == _1 then
			return i
		end
	end
	return -1
end