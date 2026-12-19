local function _(Text: string, p1): string
	return (string.match(Text, if p1 then "^<%s*/%s*([%w]+)" else "^<%s*([%w]+)"))
end

local _ = function(Text: string, p1): boolean
	return p1 == "br" or string.match(Text, "/%s*>$") ~= nil
end

local function removeLastMatchingTag(List, Match)
	for i = #List, 1, -1 do
		if List[i] == Match then
			table.remove(List, i)
			break
		end
	end
end

local _ = function(List, p1): string
	local Joined = table.concat(List)
	
	for i = #p1, 1, -1 do
		Joined ..= `</{p1[i]}>`
	end
	return Joined
end

local _ = function(List1, List, p2)
	local Joined = table.concat(List)
	
	for i = #p2, 1, -1 do
		Joined ..= `</{p2[i]}>`
	end
	if Joined ~= List1[#List1] then
		table.insert(List1, Joined)
	end
end

return function(Text: string, p3, p4)
	-- upvalues: removeLastMatchingTag (copy)
	if Text == nil or Text == "" then
		return { Text or "" }
	end
	local Segment = if p3 == nil or p3 == "" then " " else p3
	local List = {}
	local List1 = {}
	local List2 = {}
	local Flag = false
	local StartIndex = 1
	local CountText = #Text
	local CountSegment = #Segment
	while StartIndex <= CountText do
		local Flag1 = false
		
		if string.sub(Text, StartIndex, StartIndex + CountSegment - 1) == Segment then
			if Flag then
				local Joined1 = table.concat(List1)
				
				for i1 = #List2, 1, -1 do
					Joined1 ..= `</{List2[i1]}>`
				end
				if Joined1 ~= List[#List] then
					table.insert(List, Joined1)
				end
				Flag = false
			end
			table.insert(List1, Segment)
			StartIndex += CountSegment
			Flag1 = true
		elseif p4 and string.sub(Text, StartIndex, StartIndex) == "<" then
			local FoundAt: number? = string.find(Text, ">", StartIndex, true)
			
			if FoundAt then
				local Segment1 = string.sub(Text, StartIndex, FoundAt)
				table.insert(List1, Segment1)
				local IsSegmentMatch = string.sub(Segment1, 1, 2) == "</"
				local Match: string? = string.match(Segment1, if IsSegmentMatch then "^<%s*/%s*([%w]+)" else "^<%s*([%w]+)")
				
				if Match then
					if IsSegmentMatch then
						removeLastMatchingTag(List2, Match)
					elseif Match ~= "br" and string.match(Segment1, "/%s*>$") == nil then
						table.insert(List2, Match)
					end
				end
				StartIndex = FoundAt + 1
				Flag1 = true
			end
		end
		if Flag1 then continue end
		table.insert(List1, (string.sub(Text, StartIndex, StartIndex)))
		Flag = true
		StartIndex += 1
	end
	local Joined = table.concat(List1)
	
	for i = #List2, 1, -1 do
		Joined ..= `</{List2[i]}>`
	end
	if Joined ~= List[#List] then
		table.insert(List, Joined)
	end
	return List
end