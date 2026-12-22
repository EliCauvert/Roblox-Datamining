local Parent = script.Parent
local Array = require(Parent.Parent.LuauPolyfill).Array
local CleanupSemanticModule = require(Parent.CleanupSemantic)
local DIFFDELETE = CleanupSemanticModule.DIFF_DELETE
local DIFFEQUAL = CleanupSemanticModule.DIFF_EQUAL
local DIFFINSERT = CleanupSemanticModule.DIFF_INSERT
local _ = require(Parent.types)

local function _(Text: string, p1): string
	return Text:gsub("%s+$", function(p2)
		-- upvalues: p1 (copy)
		return p1(p2)
	end)
end

local function printDiffLine(Text: string, p1, Callback, Text1, Callback1, EmptyFirstOrLastLinePlaceholder)
	return if #Text == 0 then if Text1 == " " then if p1 and #EmptyFirstOrLastLinePlaceholder ~= 0 then Callback(Text1 .. " " .. EmptyFirstOrLastLinePlaceholder) else "" else Callback(Text1) else Callback(Text1 .. " " .. Text:gsub("%s+$", function(p2)
		-- upvalues: Callback1 (copy)
		return Callback1(p2)
	end))
end

local function printDeleteLine(p1, p2, p3)
	-- upvalues: printDiffLine (copy)
	return printDiffLine(p1, p2, p3.aColor, p3.aIndicator, p3.changeLineTrailingSpaceColor, p3.emptyFirstOrLastLinePlaceholder)
end

local function printInsertLine(p1, p2, p3)
	-- upvalues: printDiffLine (copy)
	return printDiffLine(p1, p2, p3.bColor, p3.bIndicator, p3.changeLineTrailingSpaceColor, p3.emptyFirstOrLastLinePlaceholder)
end

local function printCommonLine(p1, p2, p3)
	-- upvalues: printDiffLine (copy)
	return printDiffLine(p1, p2, p3.commonColor, p3.commonIndicator, p3.commonLineTrailingSpaceColor, p3.emptyFirstOrLastLinePlaceholder)
end

local _ = function(p1: number, p2: number, p3: number, p4: number, p5)
	return p5.patchColor(string.format("@@ -%d,%d +%d,%d @@", p1 + 1, p2 - p1, p3 + 1, p4 - p3))
end

return {
	joinAlignedDiffsNoExpand = function(p1, p2): string
		-- upvalues: DIFFEQUAL (copy), printCommonLine (copy), printDeleteLine (copy), printInsertLine (copy), DIFFDELETE (copy), DIFFINSERT (copy)
		local CountP21 = #p1
		local ContextLines: number = p2.contextLines
		local NewContextLines = ContextLines + ContextLines
		local Total: number = CountP21
		local Flag = false
		local Count = 0
		local Count1 = 0
		while Count1 ~= CountP21 do
			local Count2: number = Count1
			while Count1 ~= CountP21 and p1[Count1 + 1][1] == DIFFEQUAL do
				Count1 += 1
			end
			if Count2 ~= Count1 then
				if Count2 == 0 then
					if ContextLines < Count1 then
						Total -= Count1 - ContextLines
						Flag = true
					end
				elseif Count1 == CountP21 then
					local CountDelta = Count1 - Count2
					
					if ContextLines < CountDelta then
						Total -= CountDelta - ContextLines
						Flag = true
					end
				else
					local CountDelta1 = Count1 - Count2
					
					if NewContextLines < CountDelta1 then
						Total -= CountDelta1 - NewContextLines
						Count += 1
					end
				end
			end
			while Count1 ~= CountP21 and p1[Count1 + 1][1] ~= DIFFEQUAL do
				Count1 += 1
			end
		end
		local IsNotCountMatch: boolean = Count ~= 0 or Flag
		
		if Count == 0 then
			if Flag then
				Total += 1
			end
		else
			Total += Count + 1
		end
		local TotalDelta = Total - 1
		local List = {}
		local Count3 = 0
		
		if IsNotCountMatch then
			table.insert(List, "")
		end
		local v1 = 0
		local v2 = 0
		local Count31 = 0
		local Count4 = 0
		
		local function _(p3)
			-- upvalues: List (copy), printCommonLine (upval), TotalDelta (copy), p2 (copy), Count31 (ref), Count4 (ref)
			local CountList = #List
			table.insert(List, printCommonLine(p3, CountList == 0 or CountList == TotalDelta, p2))
			Count31 += 1
			Count4 += 1
		end
		
		local _ = function(p3)
			-- upvalues: List (copy), printDeleteLine (upval), TotalDelta (copy), p2 (copy), Count31 (ref)
			local CountList = #List
			table.insert(List, printDeleteLine(p3, CountList == 0 or CountList == TotalDelta, p2))
			Count31 += 1
		end
		
		local _ = function(p3)
			-- upvalues: List (copy), printInsertLine (upval), TotalDelta (copy), p2 (copy), Count4 (ref)
			local CountList = #List
			table.insert(List, printInsertLine(p3, CountList == 0 or CountList == TotalDelta, p2))
			Count4 += 1
		end
		
		local Count5 = 0
		while Count5 ~= CountP21 do
			local Count6: number = Count5
			while Count5 ~= CountP21 and p1[Count5 + 1][1] == DIFFEQUAL do
				Count5 += 1
			end
			if Count6 ~= Count5 then
				if Count6 == 0 then
					if ContextLines < Count5 then
						Count6 = Count5 - ContextLines
						v1 = Count6
						v2 = Count6
						Count31 = v1
						Count4 = v2
					end
					local Count7: number = Count6
					while Count7 ~= Count5 do
						local CountList = #List
						table.insert(List, printCommonLine(p1[Count7 + 1][2], CountList == 0 or CountList == TotalDelta, p2))
						Count31 += 1
						Count4 += 1
						Count7 += 1
					end
				elseif Count5 == CountP21 then
					local NewCount = if ContextLines < Count5 - Count6 then Count6 + ContextLines else Count5
					local Count8: number = Count6
					while Count8 ~= NewCount do
						local CountList = #List
						table.insert(List, printCommonLine(p1[Count8 + 1][2], CountList == 0 or CountList == TotalDelta, p2))
						Count31 += 1
						Count4 += 1
						Count8 += 1
					end
				else
					local CountDelta = Count5 - Count6
					
					if NewContextLines < CountDelta then
						local NewCount = Count6 + ContextLines
						local Count9: number = Count6
						while Count9 ~= NewCount do
							local CountList = #List
							table.insert(List, printCommonLine(p1[Count9 + 1][2], CountList == 0 or CountList == TotalDelta, p2))
							Count31 += 1
							Count4 += 1
							Count9 += 1
						end
						List[Count3 + 1] = p2.patchColor(string.format("@@ -%d,%d +%d,%d @@", v1 + 1, Count31 - v1, v2 + 1, Count4 - v2))
						Count3 = #List
						table.insert(List, "")
						local CountDeltaDelta = CountDelta - NewContextLines
						v1 = Count31 + CountDeltaDelta
						v2 = Count4 + CountDeltaDelta
						Count31 = v1
						Count4 = v2
						local CountDelta2 = Count5 - ContextLines
						while CountDelta2 ~= Count5 do
							local CountList = #List
							table.insert(List, printCommonLine(p1[CountDelta2 + 1][2], CountList == 0 or CountList == TotalDelta, p2))
							Count31 += 1
							Count4 += 1
							CountDelta2 += 1
						end
					else
						local Count10: number = Count6
						while Count10 ~= Count5 do
							local CountList = #List
							table.insert(List, printCommonLine(p1[Count10 + 1][2], CountList == 0 or CountList == TotalDelta, p2))
							Count31 += 1
							Count4 += 1
							Count10 += 1
						end
					end
				end
			end
			while Count5 ~= CountP21 and p1[Count5 + 1][1] == DIFFDELETE do
				local CountList = #List
				table.insert(List, printDeleteLine(p1[Count5 + 1][2], CountList == 0 or CountList == TotalDelta, p2))
				Count31 += 1
				Count5 += 1
			end
			while Count5 ~= CountP21 and p1[Count5 + 1][1] == DIFFINSERT do
				local CountList = #List
				table.insert(List, printInsertLine(p1[Count5 + 1][2], CountList == 0 or CountList == TotalDelta, p2))
				Count4 += 1
				Count5 += 1
			end
		end
		if IsNotCountMatch then
			List[Count3 + 1] = p2.patchColor(string.format("@@ -%d,%d +%d,%d @@", v1 + 1, Count31 - v1, v2 + 1, Count4 - v2))
		end
		return table.concat(List, "\n")
	end,
	joinAlignedDiffsExpand = function(p3, p4): string
		-- upvalues: Array (copy), DIFFDELETE (copy), printDeleteLine (copy), DIFFINSERT (copy), printInsertLine (copy), printCommonLine (copy)
		return table.concat(Array.map(p3, function(Entry, Count, p5)
			-- upvalues: DIFFDELETE (upval), printDeleteLine (upval), p4 (copy), DIFFINSERT (upval), printInsertLine (upval), printCommonLine (upval)
			local Entry1 = Entry[2]
			local IsCountMatch: boolean = Count == 1 or Count == #p5
			local Entry2 = Entry[1]
			
			return if Entry2 == DIFFDELETE then printDeleteLine(Entry1, IsCountMatch, p4) elseif Entry2 == DIFFINSERT then printInsertLine(Entry1, IsCountMatch, p4) else printCommonLine(Entry1, IsCountMatch, p4)
		end), "\n")
	end
}