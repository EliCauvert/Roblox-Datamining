-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.7ms ]]

local CommonMarkModule = require(script:FindFirstAncestor("Markdown").Parent.CommonMark)
local ByteFunction = string.byte
local FindFunction = string.find
local GsubFunction = string.gsub
local MatchFunction = string.match
local RepFunction = string.rep
local SplitFunction = string.split

local function cellCount(p1): number
	-- upvalues: MatchFunction (copy), GsubFunction (copy)
	local _, A = GsubFunction(GsubFunction(GsubFunction(GsubFunction(MatchFunction(p1, "^%s*(.-)%s*$") or "", "^|", ""), "|$", ""), "\\|", ""), "|", "")
	
	return A + 1
end

local function isBlank(p1): boolean --[[ Line: 28 | Recovered 6 calls inlined by the compiler ]]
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

local function couldBecomeDelimiterRow(p2, p3): boolean --[[ Line: 47 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FindFunction (copy), cellCount (copy), isBlank (copy)
	return FindFunction(p2, "^[%s|:%-]*$") ~= nil and (if isBlank(p2) then cellCount(p2) <= p3 else FindFunction(p2, "|", 1, true) ~= nil and cellCount(p2) <= p3)
end

local function delimiterRow(p2): string --[[ Line: 53 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: RepFunction (copy)
	return "|" .. RepFunction(" --- |", p2)
end

local function startsHeader(p2, Count: number): boolean --[[ Line: 57 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ByteFunction (copy), FindFunction (copy), isBlank (copy)
	return ByteFunction(p2[Count], 1) == 124 and (Count == 1 or isBlank(p2[Count - 1]))
end

local Meta = setmetatable({}, { __mode = "k" })

local function withBlockSpans(Tbl) --[[ Line: 64 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Meta (copy)
	local Entry = Meta[Tbl]
	
	if Entry == nil then
		local Copy = table.clone(Tbl)
		Copy.includeSourceSpans = "BLOCKS"
		Entry = table.freeze(Copy)
		Meta[Tbl] = Entry
	end
	return Entry
end

local function endsInParagraph(p2, LineIndex, LineIndex1, p3): boolean
	-- upvalues: CommonMarkModule (copy), Meta (copy), withBlockSpans (copy)
	local ParseFunction = CommonMarkModule.parse
	local LastChild = ParseFunction(p2, withBlockSpans(p3)):getLastChild()
	
	if LastChild == nil or LastChild.kind ~= "Paragraph" then
		return false
	else
		local SourceSpans = LastChild:getSourceSpans()
		
		return #SourceSpans == LineIndex1 - LineIndex + 1 and SourceSpans[1]:getLineIndex() == LineIndex and SourceSpans[#SourceSpans]:getLineIndex() == LineIndex1
	end
end

local function lineStart(p2, p3): number --[[ Line: 94 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ByteFunction (copy)
	local A: number = p3
	while A > 1 and ByteFunction(p2, A - 1) ~= 10 do
		A -= 1
	end
	return A
end

local function endsNearPipe(p4): boolean
	-- upvalues: ByteFunction (copy), lineStart (copy)
	local A = #p4 + 1
	while A > 1 and ByteFunction(p4, A - 1) ~= 10 do
		A -= 1
	end
	if ByteFunction(p4, A) == 124 then
		return true
	end
	local Enabled = false
	
	if A > 1 then
		Enabled = ByteFunction(p4, lineStart(p4, A - 1)) == 124
	end
	return Enabled
end

return {
	complete = function(p5, p6)
		-- upvalues: FindFunction (copy), GsubFunction (copy), ByteFunction (copy), SplitFunction (copy), cellCount (copy), isDelimiterRow (copy), endsInParagraph (copy), RepFunction (copy), lineStart (copy), isBlank (copy), delimiterRow (copy), startsHeader (copy), couldBecomeDelimiterRow (copy)
		local v1 = if FindFunction(p5, "\r", 1, true) == nil then p5 else GsubFunction(p5, "\r\n?", "\n")
		local A = #v1 + 1
		while A > 1 and ByteFunction(v1, A - 1) ~= 10 do
			A -= 1
		end
		local Flag = nil
		if ByteFunction(v1, A) == 124 then
			Flag = true
		else
			Flag = false
			
			if A > 1 then
				Flag = ByteFunction(v1, lineStart(v1, A - 1)) == 124
			end
		end
		if not Flag then
			return p5
		end
		local List = SplitFunction(v1, "\n")
		local CountList = #List
		
		if CountList >= 2 then
			local CountListDelta = CountList - 1
			
			if startsHeader(List, CountListDelta) then
				local CellCountResult = cellCount(List[CountList - 1])
				local Item = List[CountList]
				local IsBlank: boolean = isBlank(Item)
				local CountListDelta1: number = if IsBlank then CountList - 2 else CountList - 1
				
				if couldBecomeDelimiterRow(Item, CellCountResult) and (not isDelimiterRow(Item) or cellCount(Item) ~= CellCountResult) and endsInParagraph(v1, CountList - 2, CountListDelta1, p6) then
					List[CountList] = delimiterRow(CellCountResult)
					
					return table.concat(List, "\n")
				else
					return p5
				end
			end
		end
		local StartsHeaderResult: boolean = startsHeader(List, CountList)
		
		return if StartsHeaderResult and endsInParagraph(v1, CountList - 1, CountList - 1, p6) then v1 .. "\n" .. delimiterRow(cellCount(List[CountList])) else p5
	end
}