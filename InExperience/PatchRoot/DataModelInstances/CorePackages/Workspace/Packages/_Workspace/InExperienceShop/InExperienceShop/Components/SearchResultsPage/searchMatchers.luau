-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.6ms ]]

local _ = require(script:FindFirstAncestor("InExperienceShop").Types)

local function tokenize(Text: string)
	local List = {}
	
	for i in string.gmatch(Text, "%S+") do
		table.insert(List, i)
	end
	return List
end

local function trim(Text: string): string --[[ Line: 49 | Recovered 1 call inlined by the compiler ]]
	return string.match(Text, "^%s*(.-)%s*$") or ""
end

local function startsWith(Text: string, Pattern): boolean --[[ Line: 53 | Recovered 2 calls inlined by the compiler ]]
	return #Text >= #Pattern and string.sub(Text, 1, #Pattern) == Pattern
end

local function anyWordEquals(List, p1): boolean
	for _, Value in List do
		if Value == p1 then
			return true
		end
	end
	return false
end

local function anyWordStartsWith(List, p2): boolean
	-- upvalues: startsWith (copy)
	for _, Value in List do
		if startsWith(Value, p2) then
			return true
		end
	end
	return false
end

local function anyWordIncludes(List, Pattern): boolean
	for _, Value in List do
		if string.find(Value, Pattern, 1, true) ~= nil then
			return true
		end
	end
	return false
end

local function maxEditsFor(Count: number): number --[[ Line: 87 | Recovered 2 calls inlined by the compiler ]]
	return if Count >= 8 then 2 else 1
end

local function editDistanceWithin(Text: string, Text1: string, p3): boolean
	if Text == Text1 then
		return true
	end
	local CountText = #Text
	local CountText1 = #Text1
	
	if p3 < math.abs(CountText - CountText1) then
		return false
	end
	if CountText < CountText1 then
		local Temp: string = Text1
		Text1 = Text
		Text = Temp
		local Temp1: number = CountText1
		CountText1 = CountText
		CountText = Temp1
	end
	if CountText1 == 0 then
		return CountText <= p3
	end
	local Buffer = table.create(CountText1 + 1)
	local Buffer1 = table.create(CountText1 + 1)
	local Buffer2 = table.create(CountText1 + 1)
	
	for i = 0, CountText1 do
		Buffer1[i + 1] = i
	end
	for i = 1, CountText do
		Buffer2[1] = i
		local Index: number = i
		local ByteValue = string.byte(Text, i)
		local ByteValue1: number = if i >= 2 then string.byte(Text, i - 1) else 0
		for i1 = 1, CountText1 do
			local ByteValue2 = string.byte(Text1, i1)
			local NewBufferEntry = Buffer2[i1] + 1
			local NewBufferEntry1 = Buffer1[i1] + (if ByteValue == ByteValue2 then 0 else 1)
			local NewBufferEntry2 = Buffer1[i1 + 1] + 1
			
			if NewBufferEntry < NewBufferEntry2 then
				NewBufferEntry2 = NewBufferEntry
			end
			if NewBufferEntry1 < NewBufferEntry2 then
				NewBufferEntry2 = NewBufferEntry1
			end
			if i >= 2 and i1 >= 2 and ByteValue == string.byte(Text1, i1 - 1) and ByteValue1 == ByteValue2 then
				local NewBufferEntry3 = Buffer[i1 - 1] + 1
				
				if NewBufferEntry3 < NewBufferEntry2 then
					NewBufferEntry2 = NewBufferEntry3
				end
			end
			Buffer2[i1 + 1] = NewBufferEntry2
			
			if NewBufferEntry2 < Index then
				Index = NewBufferEntry2
			end
		end
		if p3 < Index then
			return false
		end
		local Temp2 = Buffer1
		Buffer1 = Buffer2
		Buffer2 = Buffer
		Buffer = Temp2
	end
	return Buffer1[CountText1 + 1] <= p3
end

local function anyWordWithinEditDistance(List, p4, p5): boolean
	-- upvalues: editDistanceWithin (copy)
	for _, Value in List do
		if editDistanceWithin(p4, Value, p5) then
			return true
		end
	end
	return false
end

local function anyWordHasFuzzyPrefix(List, Pattern, p6): boolean
	-- upvalues: editDistanceWithin (copy)
	local CountPattern = #Pattern
	
	for _, Value in List do
		if CountPattern <= #Value and editDistanceWithin(Pattern, string.sub(Value, 1, CountPattern), p6) then
			return true
		end
	end
	return false
end

local function scoreToken(Text: string, List, Pattern, Count: number): number
	-- upvalues: anyWordHasFuzzyPrefix (copy), anyWordIncludes (copy), editDistanceWithin (copy), startsWith (copy), maxEditsFor (copy)
	if Text == Pattern then
		return 100
	end
	local Flag = false
	
	for _, Value in List do
		if Value == Pattern then
			Flag = true
			break
		end
	end
	if Flag then
		return 50
	end
	local Flag1 = false
	
	for _, Value1 in List do
		if startsWith(Value1, Pattern) then
			Flag1 = true
			break
		end
	end
	if Flag1 then
		return 20
	end
	if #Pattern >= 5 and anyWordHasFuzzyPrefix(List, Pattern, maxEditsFor(#Pattern)) then
		return 8
	end
	if #Pattern > 1 and string.find(Text, Pattern, 1, true) ~= nil then
		return 5
	end
	if #Pattern == 1 and Count > 1 and anyWordIncludes(List, Pattern) then
		return 5
	end
	if #Pattern >= 4 then
		local MaxEditsForResult: number = maxEditsFor(#Pattern)
		local Flag2 = false
		
		for _, Value2 in List do
			if editDistanceWithin(Pattern, Value2, MaxEditsForResult) then
				Flag2 = true
				break
			end
		end
		if Flag2 then
			return 12
		end
	end
	return 0
end

return {
	substringMatch = function(List, Text: string, A: number)
		if A <= 0 then
			return {}
		end
		if Text == "" then
			return {}
		end
		local Lowered = string.lower(Text)
		local List1 = {}
		
		for _, Value in List do
			if string.find(string.lower(Value.name), Lowered, 1, true) ~= nil then
				table.insert(List1, Value)
				
				if A <= #List1 then break end
			end
		end
		return List1
	end,
	fuzzyMatch = function(Items, Str: string, A: number)
		-- upvalues: scoreToken (copy), trim (copy)
		if A <= 0 then
			return {}
		end
		local Lowered = string.lower(trim(Str))
		
		if Lowered == "" then
			return Items
		end
		local List = {}
		
		for i in string.gmatch(Lowered, "%S+") do
			table.insert(List, i)
		end
		local CountList = #List
		local List1 = {}
		local Flag = nil
		
		for Index, Item in Items do
			local Lowered1 = string.lower(Item.name)
			local List2 = {}
			
			for i1 in string.gmatch(Lowered1, "%S+") do
				table.insert(List2, i1)
			end
			local Score = 0
			Flag = false
			
			for _, Value in List do
				local ScoreTokenResult: number = scoreToken(Lowered1, List2, Value, CountList)
				
				if ScoreTokenResult == 0 then
					Flag = true
					break
				else
					Score += ScoreTokenResult
				end
			end
			if not Flag then
				table.insert(List1, { item = Item, score = Score, index = Index })
			end
		end
		table.sort(List1, function(A, B): boolean
			return if A.score == B.score then A.index < B.index else B.score < A.score
		end)
		local Smallest = math.min(A, #List1)
		local Buffer = table.create(Smallest)
		
		for i2 = 1, Smallest do
			Buffer[i2] = List1[i2].item
		end
		return Buffer
	end
}