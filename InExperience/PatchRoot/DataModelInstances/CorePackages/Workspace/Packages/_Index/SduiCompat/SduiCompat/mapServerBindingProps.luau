-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local T = {}

local function isPascalCase(Text: string): boolean --[[ Line: 7 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T (copy)
	if T[Text] then
		return true
	end
	if typeof(Text) ~= "string" then
		return false
	end
	local Segment: string = Text:sub(1, 1)
	local IsSegmentMatch = Segment == Segment:upper()
	
	if IsSegmentMatch then
		T[Text] = true
	end
	return IsSegmentMatch
end

return function(List1, p1)
	-- upvalues: T (copy), isPascalCase (copy)
	local v1 = nil
	local List = nil
	
	for i, Value in List1 do
		local v2 = p1[i]
		
		if v2 ~= nil then
			v1 = v1 or {}
			v1[v2] = Value
			continue
		end
		local IsPascalCase: boolean = isPascalCase(i)
		if IsPascalCase then
			List = List or {}
			table.insert(List, i)
		end
	end
	return v1, List
end