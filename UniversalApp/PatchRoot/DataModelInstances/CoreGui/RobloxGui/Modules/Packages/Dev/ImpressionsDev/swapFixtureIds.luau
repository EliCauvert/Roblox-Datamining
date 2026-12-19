local function _(Text: string): boolean
	return Text == "id" or string.match(Text, "Id$") ~= nil
end

local function readString(Text: string, Count: number)
	local StartIndex = Count + 1
	while StartIndex <= #Text do
		local Segment = string.sub(Text, StartIndex, StartIndex)
		
		if Segment == "\\" then
			StartIndex += 2
		else
			if Segment == "\"" then
				return string.sub(Text, Count + 1, StartIndex - 1), StartIndex + 1
			end
			StartIndex += 1
		end
	end
	error(`swapFixtureIds: unterminated string at {Count}`)
end

local _ = function(Text: string): string
	local Number: number? = tonumber(Text)
	
	return if Number == nil or not string.match(Text, "^%d+$") then `{Text}-swap` else tostring(Number + 1000000)
end

local function walk(Text: string, Callback, Callback1): string
	-- upvalues: readString (copy)
	local List = {}
	local StartIndex = 1
	local v1 = nil
	while StartIndex <= #Text do
		local Segment = string.sub(Text, StartIndex, StartIndex)
		
		if Segment == "\"" then
			local String1, String2 = readString(Text, StartIndex)
			local HasMatch = string.match(Text, "^%s*:", String2) ~= nil
			table.insert(List, `"{Callback(String1, HasMatch, if HasMatch then nil else v7)}"`)
			
			if HasMatch then
				v1 = String1
			end
			StartIndex = String2
		elseif string.match(Segment, "[%-%d]") then
			local Match: string? = string.match(Text, "^%-?[%d%.eE%+%-]+", StartIndex)
			table.insert(List, Callback1(Match, v1))
			StartIndex += #Match
		else
			if Segment == "{" or Segment == "}" then
				v1 = nil
			end
			table.insert(List, Segment)
			StartIndex += 1
		end
	end
	return table.concat(List)
end

return function(p1)
	-- upvalues: walk (copy)
	local SwapNames = {}
	local SwapNames1 = {}
	walk(p1, function(Text1: string, p2, Text: string): string
		-- upvalues: SwapNames (copy)
		if not p2 and Text ~= nil and (Text == "id" or string.match(Text, "Id$") ~= nil) then
			local Number: number? = tonumber(Text1)
			SwapNames[Text1] = if Number == nil or not string.match(Text1, "^%d+$") then `{Text1}-swap` else tostring(Number + 1000000)
		end
		return Text1
	end, function(Text1: string, Text: string): string
		-- upvalues: SwapNames1 (copy)
		if Text ~= nil and ((Text == "id" or string.match(Text, "Id$") ~= nil) and string.match(Text1, "^%d+$")) then
			local Number: number? = tonumber(Text1)
			SwapNames1[Text1] = if Number == nil or not string.match(Text1, "^%d+$") then `{Text1}-swap` else tostring(Number + 1000000)
		end
		return Text1
	end)
	
	return walk(p1, function(Text: string, p2)
		-- upvalues: SwapNames (copy), SwapNames1 (copy)
		if p2 and (Text == "id" or string.match(Text, "Id$") ~= nil) then
			return Text
		else
			return SwapNames[Text] or ((if p2 then SwapNames1[Text] else nil) or Text)
		end
	end, function(p2, Text: string)
		-- upvalues: SwapNames1 (copy)
		if Text == nil or (Text ~= "id" and string.match(Text, "Id$") == nil or SwapNames1[p2] == nil) then
			return p2
		else
			return SwapNames1[p2]
		end
	end)
end