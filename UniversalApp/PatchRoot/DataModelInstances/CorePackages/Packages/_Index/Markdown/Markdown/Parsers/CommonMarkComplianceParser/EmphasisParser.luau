-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.0ms ]]

local _ = require(script:FindFirstAncestor("Markdown").Types)
local UtilsModule = require(script.Parent.Utils)
local Module = {
	collectDelimiterRun = function(p1, DelimiterInfo, StartIdx: number)
		-- upvalues: UtilsModule (copy)
		local Length = DelimiterInfo.length
		local NewStartIdx = StartIdx + 1
		while NewStartIdx <= #p1 do
			local DelimiterInfo1 = UtilsModule.getDelimiterInfo(p1[NewStartIdx].name)
			
			if not DelimiterInfo1 or DelimiterInfo1.char ~= DelimiterInfo.char then break end
			Length += DelimiterInfo1.length
			NewStartIdx += 1
		end
		local PrevChar = nil
		local NextChar = nil
		local v1 = p1[StartIdx]
		
		if v1 and v1.context then
			PrevChar = v1.context.prevChar
		end
		local v2 = p1[NewStartIdx - 1]
		
		if v2 and v2.context then
			NextChar = v2.context.nextChar
		end
		return {
			char = DelimiterInfo.char,
			prevChar = PrevChar,
			nextChar = NextChar,
			length = Length,
			startIdx = StartIdx,
			endIdx = NewStartIdx - 1
		}
	end
}

function Module.processEmphasisRun(p2, NewEndIdx, p3: number)
	-- upvalues: UtilsModule (copy), Module (copy)
	local DelimiterRunInfos = {}
	local NewEndIdx1: number = NewEndIdx
	local List = {}
	local NewEndIdxes = {}
	local StartIdx = 1
	while NewEndIdx1 <= p3 do
		local v3 = p2[NewEndIdx1]
		local DelimiterInfo = UtilsModule.getDelimiterInfo(v3.name)
		
		if DelimiterInfo then
			local CollectDelimiterRunResult = Module.collectDelimiterRun(p2, DelimiterInfo, NewEndIdx1)
			table.insert(List, {
				char = CollectDelimiterRunResult.char,
				runLength = CollectDelimiterRunResult.length,
				origRunLength = CollectDelimiterRunResult.length,
				canOpen = UtilsModule.canOpenEmphasis(CollectDelimiterRunResult),
				canClose = UtilsModule.canCloseEmphasis(CollectDelimiterRunResult),
				startIdx = StartIdx,
				tokenStart = CollectDelimiterRunResult.startIdx
			})
			DelimiterRunInfos[StartIdx] = {
				name = "DELIMITER_RUN",
				text = "",
				delimiterIndex = #List,
				offset = p2[CollectDelimiterRunResult.startIdx].offset
			}
			StartIdx += 1
			NewEndIdx1 = CollectDelimiterRunResult.endIdx + 1
		else
			DelimiterRunInfos[StartIdx] = v3
			
			if UtilsModule.causesLineBreak(v3) then
				table.insert(NewEndIdxes, NewEndIdx1)
			end
			StartIdx += 1
			NewEndIdx1 += 1
		end
	end
	local Flag = false
	
	for i = p3 + 1, #p2 do
		if not UtilsModule.causesLineBreak(p2[i]) then
			continue
		end
		Flag = true
		break
	end
	local List1 = {}
	
	for i, With in List do
		if With.canClose and With.runLength > 0 then
			local CountList1 = #List1
			while CountList1 >= 1 do
				local Item = List[List1[CountList1]]
				
				if Item.char == "`" and With.char ~= "`" and Item.canOpen then break end
				if Item.char == With.char and Item.canOpen and Item.runLength > 0 then
					if not UtilsModule.canDelimitersMatch(Item, With) then
						CountList1 -= 1
						continue
					end
					local Smallest = math.min(2, Item.runLength, With.runLength)
					UtilsModule.addDelimiterMatch(Item, { isOpener = true, with = With, length = Smallest })
					UtilsModule.addDelimiterMatch(With, { isOpener = false, with = Item, length = Smallest })
					Item.runLength -= Smallest
					With.runLength -= Smallest
					
					for _ = #List1, CountList1 + 1, -1 do
						table.remove(List1)
					end
					if Item.runLength == 0 then
						table.remove(List1, CountList1)
					end
					if With.runLength == 0 then break end
					CountList1 = #List1
				else
					CountList1 -= 1
				end
			end
		end
		if With.canOpen and With.runLength > 0 then
			table.insert(List1, i)
		end
	end
	local List2 = {}
	local Flag1 = nil
	
	for i, DelimiterRunInfo in DelimiterRunInfos do
		if DelimiterRunInfo.name ~= "DELIMITER_RUN" then
			table.insert(List2, DelimiterRunInfo)
			continue
		end
		local Item = List[DelimiterRunInfo.delimiterIndex]
		
		if Item.char == "`" and Item.runLength > 0 and DelimiterRunInfo.delimiterIndex == #List and not Flag and i < #DelimiterRunInfos then
			Flag1 = false
			
			for i1 = #NewEndIdxes, 1, -1 do
				local NewEndIdx2 = NewEndIdxes[i1]
				
				if Item.tokenStart < NewEndIdx2 then
					Flag1 = true
					break
				end
				if NewEndIdx2 <= Item.tokenStart then break end
			end
			if not Flag1 then
				table.insert(List2, {
					name = "EMPHASIS_START",
					text = "INLINE_CODE",
					offset = p2[Item.tokenStart].offset
				})
				continue
			end
		end
		local Matches = Item.matches
		
		if not Matches or #Matches == 0 then
			table.insert(List2, {
				name = "TEXT",
				text = string.rep(Item.char, Item.origRunLength),
				offset = DelimiterRunInfo.offset
			})
			continue
		end
		if Matches[1].isOpener then
			local NewLength = 0
			
			for _, Match in Matches do
				NewLength += Match.length
			end
			local OrigRunLengthDelta = Item.origRunLength - NewLength
			
			if OrigRunLengthDelta > 0 then
				table.insert(List2, {
					name = "TEXT",
					text = string.rep(Item.char, OrigRunLengthDelta),
					offset = DelimiterRunInfo.offset
				})
			end
			for _, Match1 in Matches do
				local Length = Match1.length
				while Length > 0 do
					local Smallest = math.min(Length, 2)
					table.insert(List2, {
						name = "EMPHASIS_START",
						text = UtilsModule.getTokenNameFromCharAndLength(Item.char, Smallest),
						offset = DelimiterRunInfo.offset
					})
					Length -= Smallest
				end
			end
		else
			local EmphasisEndInfos = {}
			
			for _, Match2 in Matches do
				local Length = Match2.length
				while Length > 0 do
					local Smallest = math.min(Length, 2)
					table.insert(EmphasisEndInfos, {
						name = "EMPHASIS_END",
						text = "",
						offset = DelimiterRunInfo.offset
					})
					Length -= Smallest
				end
			end
			for i2 = #EmphasisEndInfos, 1, -1 do
				table.insert(List2, EmphasisEndInfos[i2])
			end
			local NewLength = 0
			
			for _, Match3 in Matches do
				NewLength += Match3.length
			end
			local OrigRunLengthDelta = Item.origRunLength - NewLength
			
			if OrigRunLengthDelta > 0 then
				table.insert(List2, {
					name = "TEXT",
					text = string.rep(Item.char, OrigRunLengthDelta),
					offset = DelimiterRunInfo.offset
				})
			end
		end
	end
	return List2
end

return Module