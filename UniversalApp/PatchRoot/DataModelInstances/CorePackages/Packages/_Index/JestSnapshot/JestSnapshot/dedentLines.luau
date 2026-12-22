local _ = require(script.Parent.Parent.LuauPolyfill)
local getIndentationLength = nil
local dedentLine = nil
local hasUnmatchedDoubleQuoteMarks = nil
local isFirstLineOfTag = nil
local dedentStartTag = nil
local Callback = nil

getIndentationLength = function(Text: string): number
	local Match: string? = string.match(Text, "^[ ]+")
	
	return if Match == nil then 0 else Match:len() - Match:len() % 2
end

dedentLine = function(Text: string): string
	-- upvalues: getIndentationLength (ref)
	return Text:sub(getIndentationLength(Text) + 1)
end

hasUnmatchedDoubleQuoteMarks = function(Text: string): boolean
	local Count = 0
	local FoundAt: number? = string.find(Text, "\"")
	while FoundAt do
		if FoundAt == 1 or string.sub(Text, FoundAt - 1, FoundAt - 1) ~= "\\" then
			Count += 1
		end
		FoundAt = string.find(Text, "\"", FoundAt + 1)
	end
	return Count % 2 ~= 0
end

isFirstLineOfTag = function(Text: string): boolean
	return string.find(Text, "^[ ]*<") ~= nil
end

dedentStartTag = function(p1, List): boolean
	-- upvalues: dedentLine (ref), hasUnmatchedDoubleQuoteMarks (ref), isFirstLineOfTag (ref), Callback (ref)
	local Text1: string = p1[#List + 1]
	table.insert(List, dedentLine(Text1))
	
	if string.find(Text1, ">") then
		return true
	end
	while #List < #p1 do
		local Text: string = p1[#List + 1]
		
		if hasUnmatchedDoubleQuoteMarks(Text) then
			return false
		end
		if not isFirstLineOfTag(Text) then
			table.insert(List, dedentLine(Text))
			
			if string.find(Text, ">") then
				return true
			end
		elseif not Callback(p1, List) then
			return false
		end
	end
	return false
end

Callback = function(p2, List): boolean
	-- upvalues: dedentStartTag (ref), getIndentationLength (ref), isFirstLineOfTag (ref), dedentLine (ref)
	local v1 = p2[#List + 1]
	
	if not dedentStartTag(p2, List) then
		return false
	end
	if string.find(p2[#List], "/>") then
		return true
	end
	local Flag = false
	local List1 = {}
	table.insert(List1, getIndentationLength(v1))
	while #List1 > 0 and #List < #p2 do
		local Text: string = p2[#List + 1]
		
		if isFirstLineOfTag(Text) then
			if string.find(Text, "</") then
				table.insert(List, dedentLine(Text))
				table.remove(List1)
			else
				if not dedentStartTag(p2, List) then
					return false
				end
				if not string.find(p2[#List], "/>") then
					table.insert(List1, getIndentationLength(Text))
				end
			end
			Flag = false
		else
			if Flag then
				return false
			end
			table.insert(List, Text:sub(List1[#List1] + 3))
			Flag = true
		end
	end
	return #List1 == 0
end

return function(p3)
	-- upvalues: hasUnmatchedDoubleQuoteMarks (ref), isFirstLineOfTag (ref), Callback (ref), dedentLine (ref)
	local List = {}
	while #List < #p3 do
		local v2 = p3[#List + 1]
		
		if hasUnmatchedDoubleQuoteMarks(v2) then
			return nil
		end
		if not isFirstLineOfTag(v2) then
			table.insert(List, dedentLine(v2))
		elseif not Callback(p3, List) then
			return nil
		end
	end
	return List
end