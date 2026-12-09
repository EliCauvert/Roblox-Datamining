local CommonMarkModule = require(script:FindFirstAncestor("Markdown").Parent.CommonMark)
local ByteFunction = string.byte
local FindFunction = string.find
local GsubFunction = string.gsub
local MatchFunction = string.match
local RepFunction = string.rep
local SplitFunction = string.split

local function cellCount(p1): number
	-- upvalues: MatchFunction (copy), GsubFunction (copy)
	local _, v1 = GsubFunction(GsubFunction(GsubFunction(GsubFunction(MatchFunction(p1, "^%s*(.-)%s*$") or "", "^|", ""), "|$", ""), "\\|", ""), "|", "")
	
	return v1 + 1
end

local function _(p1): boolean
	-- upvalues: FindFunction (copy)
	return FindFunction(p1, "%S") == nil
end

local function isDelimiterRow(p1): boolean
	-- upvalues: FindFunction (copy), MatchFunction (copy), GsubFunction (copy)
	if not FindFunction(p1, "|", 1, true) then
		return false
	end
	for i in string.gmatch(GsubFunction(GsubFunction(MatchFunction(p1, "^%s*(.-)%s*$") or "", "^|", ""), "|$", "") .. "|", "([^|]*)|") do
		if not MatchFunction(i, "^%s*:?%-+:?%s*$") then
			return false
		end
	end
	return true
end

local _ = function(p2, p3): boolean
	-- upvalues: FindFunction (copy), cellCount (copy)
	return FindFunction(p2, "^[%s|:%-]*$") ~= nil and (if FindFunction(p2, "%S") == nil then cellCount(p2) <= p3 else FindFunction(p2, "|", 1, true) ~= nil and cellCount(p2) <= p3)
end

local _ = function(p2): string
	-- upvalues: RepFunction (copy)
	return "|" .. RepFunction(" --- |", p2)
end

local _ = function(p2, p3: number): boolean
	-- upvalues: ByteFunction (copy), FindFunction (copy)
	return ByteFunction(p2[p3], 1) == 124 and (p3 == 1 or FindFunction(p2[p3 - 1], "%S") == nil)
end

local self = setmetatable({}, { __mode = "k" })

local _ = function(Tbl)
	-- upvalues: self (copy)
	local SelfEntry = self[Tbl]
	
	if SelfEntry == nil then
		local Copy = table.clone(Tbl)
		Copy.includeSourceSpans = "BLOCKS"
		SelfEntry = table.freeze(Copy)
		self[Tbl] = SelfEntry
	end
	return SelfEntry
end

local function endsInParagraph(p2, LineIndex, LineIndex1, Tbl): boolean
	-- upvalues: CommonMarkModule (copy), self (copy)
	local ParseFunction = CommonMarkModule.parse
	local SelfEntry = self[Tbl]
	
	if SelfEntry == nil then
		local Copy = table.clone(Tbl)
		Copy.includeSourceSpans = "BLOCKS"
		SelfEntry = table.freeze(Copy)
		self[Tbl] = SelfEntry
	end
	local LastChild = ParseFunction(p2, SelfEntry):getLastChild()
	
	if LastChild == nil or LastChild.kind ~= "Paragraph" then
		return false
	else
		local SourceSpans = LastChild:getSourceSpans()
		
		return #SourceSpans == LineIndex1 - LineIndex + 1 and SourceSpans[1]:getLineIndex() == LineIndex and SourceSpans[#SourceSpans]:getLineIndex() == LineIndex1
	end
end

local _ = function(p2, Count): number
	-- upvalues: ByteFunction (copy)
	local Count1: number = Count
	while Count1 > 1 and ByteFunction(p2, Count1 - 1) ~= 10 do
		Count1 -= 1
	end
	return Count1
end

local _ = function(p3): boolean
	-- upvalues: ByteFunction (copy)
	local Count = #p3 + 1
	while Count > 1 and ByteFunction(p3, Count - 1) ~= 10 do
		Count -= 1
	end
	if ByteFunction(p3, Count) == 124 then
		return true
	end
	local v1 = false
	
	if Count > 1 then
		local CountDelta = Count - 1
		while CountDelta > 1 and ByteFunction(p3, CountDelta - 1) ~= 10 do
			CountDelta -= 1
		end
		v1 = ByteFunction(p3, CountDelta) == 124
	end
	return v1
end

return {
	complete = function(p4, p5)
		-- upvalues: FindFunction (copy), GsubFunction (copy), ByteFunction (copy), SplitFunction (copy), cellCount (copy), isDelimiterRow (copy), endsInParagraph (copy), RepFunction (copy)
		local v2 = if FindFunction(p4, "\r", 1, true) == nil then p4 else GsubFunction(p4, "\r\n?", "\n")
		local Count = #v2 + 1
		while Count > 1 and ByteFunction(v2, Count - 1) ~= 10 do
			Count -= 1
		end
		local Flag = nil
		if ByteFunction(v2, Count) == 124 then
			Flag = true
		else
			Flag = false
			
			if Count > 1 then
				local CountDelta = Count - 1
				while CountDelta > 1 and ByteFunction(v2, CountDelta - 1) ~= 10 do
					CountDelta -= 1
				end
				Flag = ByteFunction(v2, CountDelta) == 124
			end
		end
		if not Flag then
			return p4
		end
		local List = SplitFunction(v2, "\n")
		local CountList = #List
		
		if CountList >= 2 then
			local CountListDelta = CountList - 1
			
			if ByteFunction(List[CountListDelta], 1) == 124 and (CountListDelta == 1 or FindFunction(List[CountListDelta - 1], "%S") == nil) then
				local CellCountResult = cellCount(List[CountList - 1])
				local Entry = List[CountList]
				local NoS = FindFunction(Entry, "%S") == nil
				local CountListDelta1: number = if NoS then CountList - 2 else CountList - 1
				
				if FindFunction(Entry, "^[%s|:%-]*$") ~= nil and (if FindFunction(Entry, "%S") == nil then CellCountResult >= cellCount(Entry) else FindFunction(Entry, "|", 1, true) ~= nil and CellCountResult >= cellCount(Entry)) and (not isDelimiterRow(Entry) or cellCount(Entry) ~= CellCountResult) and endsInParagraph(v2, CountList - 2, CountListDelta1, p5) then
					List[CountList] = "|" .. RepFunction(" --- |", CellCountResult)
					
					return table.concat(List, "\n")
				else
					return p4
				end
			end
		end
		local IsCountListMatch: boolean = ByteFunction(List[CountList], 1) == 124 and (CountList == 1 or FindFunction(List[CountList - 1], "%S") == nil)
		
		return if IsCountListMatch and endsInParagraph(v2, CountList - 1, CountList - 1, p5) then v2 .. "\n" .. ("|" .. RepFunction(" --- |", (cellCount(List[CountList])))) else p4
	end
}