local _ = require(script.Parent.Parent.LuauPolyfill)
local Callback1 = nil
local Callback = nil
local SubFunction = string.sub
local ByteFunction = string.byte
local MatchFunction = string.match
local FindFunction = string.find
local MaxFunction = math.max
local MinFunction = math.min
local FloorFunction = math.floor
local InsertFunction = table.insert
local RemoveFunction = table.remove
local Module = {}
Module.__index = Module

function Module.new(p1, p2)
	-- upvalues: Module (copy)
	return (setmetatable({ p1, p2 }, Module))
end

local function _diff_commonPrefix(p1, p2)
	-- upvalues: ByteFunction (copy), MinFunction (copy), SubFunction (copy), FloorFunction (copy)
	if #p1 == 0 or #p2 == 0 or ByteFunction(p1, 1, 1) ~= ByteFunction(p2, 1, 1) then
		return 0
	end
	local v1 = 1
	local MinResult = MinFunction(#p1, #p2)
	local MinResult1 = MinResult
	local v2 = 1
	while v1 < MinResult1 do
		if SubFunction(p1, v2, MinResult1) == SubFunction(p2, v2, MinResult1) then
			v1 = MinResult1
			v2 = v1
		else
			MinResult = MinResult1
		end
		MinResult1 = FloorFunction(v1 + (MinResult - v1) / 2)
	end
	return MinResult1
end

local function _diff_commonSuffix(p3, p4)
	-- upvalues: ByteFunction (copy), MinFunction (copy), SubFunction (copy), FloorFunction (copy)
	if #p3 == 0 or #p4 == 0 or ByteFunction(p3, -1) ~= ByteFunction(p4, -1) then
		return 0
	end
	local v3 = 1
	local MinResult = MinFunction(#p3, #p4)
	local MinResult1 = MinResult
	local v4 = 1
	while v3 < MinResult1 do
		if SubFunction(p3, -MinResult1, -v4) == SubFunction(p4, -MinResult1, -v4) then
			v3 = MinResult1
			v4 = v3
		else
			MinResult = MinResult1
		end
		MinResult1 = FloorFunction(v3 + (MinResult - v3) / 2)
	end
	return MinResult1
end

local function _diff_commonOverlap(p5, p6): number
	-- upvalues: SubFunction (copy), MinFunction (copy), FindFunction (copy)
	local CountP6 = #p5
	local CountP7 = #p6
	
	if CountP6 == 0 or CountP7 == 0 then
		return 0
	end
	if CountP7 < CountP6 then
		p5 = SubFunction(p5, CountP6 - CountP7 + 1)
	elseif CountP6 < CountP7 then
		p6 = SubFunction(p6, 1, CountP6)
	end
	local MinResult: number = MinFunction(CountP6, CountP7)
	
	if p5 == p6 then
		return MinResult
	end
	local v5 = 0
	local Count = 1
	while true do
		local FindResult: number = FindFunction(p6, SubFunction(p5, MinResult - Count + 1), 1, true)
		if FindResult == nil then
			break
		end
		Count += FindResult - 1
		
		if FindResult == 1 or SubFunction(p5, MinResult - Count + 1) == SubFunction(p6, 1, Count) then
			v5 = Count
			Count += 1
		else
			continue
		end
	end
	return v5
end

local function diff_cleanupSemantic(p7)
	-- upvalues: MaxFunction (copy), Module (copy), InsertFunction (copy), Callback (ref), Callback1 (ref), _diff_commonOverlap (copy), SubFunction (copy)
	local Flag = false
	local t = {}
	local Count = 0
	local v6 = nil
	local Count1 = 1
	local v7 = 0
	local v8 = 0
	local Total = 0
	local Total1 = 0
	while p7[Count1] do
		if p7[Count1][1] == 0 then
			Count += 1
			t[Count] = Count1
			v7 = Total
			v8 = Total1
			Total = 0
			Total1 = 0
			v6 = p7[Count1][2]
		else
			if p7[Count1][1] == 1 then
				Total += #p7[Count1][2]
			else
				Total1 += #p7[Count1][2]
			end
			if v6 and #v6 <= MaxFunction(v7, v8) and #v6 <= MaxFunction(Total, Total1) then
				InsertFunction(p7, t[Count], Module.new(-1, v6))
				p7[t[Count] + 1][1] = 1
				Count = Count - 1 - 1
				Count1 = Count > 0 and t[Count] or 0
				v7 = 0
				v8 = 0
				Total = 0
				Total1 = 0
				v6 = nil
				Flag = true
			end
		end
		Count1 += 1
	end
	if Flag then
		Callback(p7)
	end
	Callback1(p7)
	local Count2 = 2
	while p7[Count2] do
		if p7[Count2 - 1][1] == -1 and p7[Count2][1] == 1 then
			local v9 = p7[Count2 - 1][2]
			local v10 = p7[Count2][2]
			local Diff_commonOverlapResult: number = _diff_commonOverlap(v9, v10)
			local Diff_commonOverlapResult1: number = _diff_commonOverlap(v10, v9)
			
			if Diff_commonOverlapResult1 <= Diff_commonOverlapResult then
				if #v9 / 2 <= Diff_commonOverlapResult or #v10 / 2 <= Diff_commonOverlapResult then
					InsertFunction(p7, Count2, Module.new(0, (SubFunction(v10, 1, Diff_commonOverlapResult))))
					p7[Count2 - 1][2] = SubFunction(v9, 1, #v9 - Diff_commonOverlapResult)
					p7[Count2 + 1][2] = SubFunction(v10, Diff_commonOverlapResult + 1)
					Count2 += 1
				end
			elseif #v9 / 2 <= Diff_commonOverlapResult1 or #v10 / 2 <= Diff_commonOverlapResult1 then
				InsertFunction(p7, Count2, Module.new(0, (SubFunction(v9, 1, Diff_commonOverlapResult1))))
				p7[Count2 - 1] = {
					1,
					(SubFunction(v10, 1, #v10 - Diff_commonOverlapResult1))
				}
				p7[Count2 + 1] = { -1, (SubFunction(v9, Diff_commonOverlapResult1 + 1)) }
				Count2 += 1
			end
			Count2 += 1
		end
		Count2 += 1
	end
end

local function _diff_cleanupSemanticScore(p8, p9): number
	-- upvalues: SubFunction (copy), MatchFunction (copy)
	if #p8 == 0 or #p9 == 0 then
		return 6
	else
		local SubResult = SubFunction(p8, -1)
		local SubResult1 = SubFunction(p9, 1, 1)
		local W = MatchFunction(SubResult, "%W")
		local W1 = MatchFunction(SubResult1, "%W")
		local S = W and MatchFunction(SubResult, "%s")
		local S1 = W1 and MatchFunction(SubResult1, "%s")
		local C = S and MatchFunction(SubResult, "%c")
		local C1 = S1 and MatchFunction(SubResult1, "%c")
		local v11 = C and MatchFunction(p8, "\n\r?\n$")
		local v12 = C1 and MatchFunction(p9, "^\r?\n\r?\n")
		
		return if v11 or v12 then 5 elseif C or C1 then 4 elseif W and not S and S1 then 3 elseif S or S1 then 2 elseif W or W1 then 1 else 0
	end
end

Callback1 = function(p8)
	-- upvalues: _diff_commonSuffix (copy), SubFunction (copy), _diff_cleanupSemanticScore (copy), ByteFunction (copy), RemoveFunction (copy)
	local Count = 2
	while p8[Count + 1] do
		local v11 = p8[Count - 1]
		local v12 = p8[Count + 1]
		
		if v11[1] == 0 and v12[1] == 0 then
			local Text = v11[2]
			local Text1 = p8[Count][2]
			local v13 = v12[2]
			local Diff_commonSuffixResult: number = _diff_commonSuffix(Text, Text1)
			
			if Diff_commonSuffixResult > 0 then
				local SubResult = SubFunction(Text1, -Diff_commonSuffixResult)
				Text = SubFunction(Text, 1, -Diff_commonSuffixResult - 1)
				Text1 = SubResult .. SubFunction(Text1, 1, -Diff_commonSuffixResult - 1)
				v13 = SubResult .. v13
			end
			local Text2: string = Text
			local Text3: string = Text1
			local v14: string = v13
			local NewDiff_cleanupSemanticScoreResult = _diff_cleanupSemanticScore(Text, Text1) + _diff_cleanupSemanticScore(Text1, v13)
			while ByteFunction(Text1, 1) == ByteFunction(v13, 1) do
				Text ..= SubFunction(Text1, 1, 1)
				Text1 = SubFunction(Text1, 2) .. SubFunction(v13, 1, 1)
				v13 = SubFunction(v13, 2)
				local NewDiff_cleanupSemanticScoreResult1 = _diff_cleanupSemanticScore(Text, Text1) + _diff_cleanupSemanticScore(Text1, v13)
				
				if NewDiff_cleanupSemanticScoreResult > NewDiff_cleanupSemanticScoreResult1 then continue end
				NewDiff_cleanupSemanticScoreResult = NewDiff_cleanupSemanticScoreResult1
				Text2 = Text
				Text3 = Text1
				v14 = v13
			end
			if v11[2] ~= Text2 then
				if #Text2 > 0 then
					p8[Count - 1][2] = Text2
				else
					RemoveFunction(p8, Count - 1)
					Count -= 1
				end
				p8[Count][2] = Text3
				
				if #v14 > 0 then
					p8[Count + 1][2] = v14
				else
					RemoveFunction(p8, Count + 1)
					Count -= 1
				end
			end
		end
		Count += 1
	end
end

Callback = function(NewResults)
	-- upvalues: Module (copy), _diff_commonPrefix (copy), SubFunction (copy), InsertFunction (copy), _diff_commonSuffix (copy), RemoveFunction (copy), Callback (ref)
	NewResults[#NewResults + 1] = Module.new(0, "")
	local Count = 1
	local Count1 = 0
	local Count2 = 0
	local Text = ""
	local Text1 = ""
	while NewResults[Count] do
		local NewResultEntry = NewResults[Count][1]
		
		if NewResultEntry == 1 then
			Count2 += 1
			Text1 ..= NewResults[Count][2]
			Count += 1
		elseif NewResultEntry == -1 then
			Count1 += 1
			Text ..= NewResults[Count][2]
			Count += 1
		elseif NewResultEntry == 0 then
			if Count1 + Count2 > 1 then
				if Count1 > 0 and Count2 > 0 then
					local Diff_commonPrefixResult: number = _diff_commonPrefix(Text1, Text)
					
					if Diff_commonPrefixResult > 0 then
						local CountDelta1 = Count - Count1 - Count2
						
						if CountDelta1 > 1 and NewResults[CountDelta1 - 1][1] == 0 then
							NewResults[CountDelta1 - 1][2] ..= SubFunction(Text1, 1, Diff_commonPrefixResult)
						else
							InsertFunction(NewResults, 1, Module.new(0, (SubFunction(Text1, 1, Diff_commonPrefixResult))))
							Count += 1
						end
						Text1 = SubFunction(Text1, Diff_commonPrefixResult + 1)
						Text = SubFunction(Text, Diff_commonPrefixResult + 1)
					end
					local Diff_commonSuffixResult = _diff_commonSuffix(Text1, Text)
					
					if Diff_commonSuffixResult ~= 0 then
						NewResults[Count][2] = SubFunction(Text1, -Diff_commonSuffixResult) .. NewResults[Count][2]
						Text1 = SubFunction(Text1, 1, -Diff_commonSuffixResult - 1)
						Text = SubFunction(Text, 1, -Diff_commonSuffixResult - 1)
					end
				end
				local CountDelta = Count - Count1 - Count2
				
				for _ = 1, Count1 + Count2 do
					RemoveFunction(NewResults, CountDelta)
				end
				if #Text > 0 then
					InsertFunction(NewResults, CountDelta, Module.new(-1, Text))
					CountDelta += 1
				end
				if #Text1 > 0 then
					InsertFunction(NewResults, CountDelta, Module.new(1, Text1))
					CountDelta += 1
				end
				Count = CountDelta + 1
			elseif Count > 1 and NewResults[Count - 1][1] == 0 then
				NewResults[Count - 1][2] ..= NewResults[Count][2]
				RemoveFunction(NewResults, Count)
			else
				Count += 1
			end
			Count2 = 0
			Count1 = 0
			Text = ""
			Text1 = ""
		end
	end
	if NewResults[#NewResults][2] == "" then
		NewResults[#NewResults] = nil
	end
	local Flag = false
	local v15 = 2
	while v15 < #NewResults do
		local NewResult = NewResults[v15 - 1]
		local NewResult1 = NewResults[v15 + 1]
		
		if NewResult[1] == 0 and NewResult1[1] == 0 then
			local NewResult2 = NewResults[v15]
			local NewResultEntry = NewResult2[2]
			local NewResultEntry1 = NewResult[2]
			local NewResultEntry2 = NewResult1[2]
			
			if #NewResultEntry1 == 0 then
				RemoveFunction(NewResults, v15 - 1)
				Flag = true
			elseif SubFunction(NewResultEntry, -#NewResultEntry1) == NewResultEntry1 then
				NewResult2[2] = NewResultEntry1 .. SubFunction(NewResultEntry, 1, -#NewResultEntry1 - 1)
				NewResult1[2] = NewResultEntry1 .. NewResult1[2]
				RemoveFunction(NewResults, v15 - 1)
				Flag = true
			elseif SubFunction(NewResultEntry, 1, #NewResultEntry2) == NewResultEntry2 then
				NewResult[2] = NewResultEntry1 .. NewResultEntry2
				NewResult2[2] = SubFunction(NewResultEntry, #NewResultEntry2 + 1) .. NewResultEntry2
				RemoveFunction(NewResults, v15 + 1)
				Flag = true
			end
		end
		v15 += 1
	end
	if not Flag then return end
	return Callback(NewResults)
end

return {
	DIFF_EQUAL = 0,
	DIFF_DELETE = -1,
	DIFF_INSERT = 1,
	Diff = Module,
	cleanupSemantic = diff_cleanupSemantic,
	_diff_commonPrefix = _diff_commonPrefix,
	_diff_commonSuffix = _diff_commonSuffix,
	_diff_commonOverlap = _diff_commonOverlap,
	_diff_cleanupMerge = Callback,
	_diff_cleanupSemanticLossless = Callback1
}