-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.0ms ]]

local List = {
	{ 9, 13 },
	{ 32, 32 },
	{ 133, 133 },
	{ 160, 160 },
	{ 5760, 5760 },
	{ 8192, 8202 },
	{ 8232, 8233 },
	{ 8239, 8239 },
	{ 8287, 8287 },
	{ 12288, 12288 }
}
local List1 = {
	{ 65, 90, 32 },
	{ 192, 214, 32 },
	{ 216, 222, 32 },
	{ 902, 902, 38 },
	{ 904, 906, 37 },
	{ 908, 908, 64 },
	{ 910, 911, 63 },
	{ 913, 929, 32 },
	{ 931, 939, 32 },
	{ 962, 962, 1 },
	{ 1024, 1039, 80 },
	{ 1040, 1071, 32 },
	{ 1168, 1168, 1 }
}
local List2 = {
	{ 34, 34 },
	{ 39, 41 },
	{ 42, 42 },
	{ 60, 60 },
	{ 62, 62 },
	{ 91, 91 },
	{ 93, 93 },
	{ 95, 95 },
	{ 96, 96 },
	{ 123, 123 },
	{ 124, 124 },
	{ 125, 125 },
	{ 126, 126 },
	{ 8216, 8217 },
	{ 8220, 8221 }
}
local List3 = {
	{ 0, 8 },
	{ 14, 31 },
	{ 127, 132 },
	{ 134, 159 },
	{ 173, 173 },
	{ 1536, 1541 },
	{ 1564, 1564 },
	{ 1757, 1757 },
	{ 1807, 1807 },
	{ 6158, 6158 },
	{ 8203, 8207 },
	{ 8234, 8238 },
	{ 8288, 8292 },
	{ 8294, 8303 },
	{ 65279, 65279 },
	{ 65529, 65531 }
}
local List4 = {
	{ 48, 57 },
	{ 97, 122 },
	{ 192, 214 },
	{ 216, 246 },
	{ 248, 591 },
	{ 880, 884 },
	{ 886, 887 },
	{ 890, 893 },
	{ 895, 895 },
	{ 902, 902 },
	{ 904, 906 },
	{ 908, 908 },
	{ 910, 929 },
	{ 931, 1013 },
	{ 1015, 1023 },
	{ 1024, 1153 },
	{ 1162, 1327 },
	{ 1568, 1610 },
	{ 1632, 1641 },
	{ 1646, 1647 },
	{ 1649, 1747 },
	{ 1749, 1749 },
	{ 1765, 1766 },
	{ 1774, 1788 },
	{ 1791, 1791 },
	{ 1872, 1919 },
	{ 2208, 2249 },
	{ 3585, 3632 },
	{ 3634, 3635 },
	{ 3648, 3654 },
	{ 3664, 3673 },
	{ 4352, 4607 },
	{ 7680, 7935 },
	{ 12353, 12438 },
	{ 12445, 12447 },
	{ 12449, 12538 },
	{ 12540, 12543 },
	{ 12593, 12686 },
	{ 12784, 12799 },
	{ 13312, 19903 },
	{ 19968, 40959 },
	{ 44032, 55203 },
	{ 63744, 64109 },
	{ 64112, 64217 },
	{ 65382, 65470 },
	{ 65474, 65479 },
	{ 65482, 65487 },
	{ 65490, 65495 },
	{ 65498, 65500 },
	{ 1328, 1423 },
	{ 1488, 1522 },
	{ 2304, 3455 },
	{ 3712, 3839 },
	{ 4096, 4255 },
	{ 4256, 4351 },
	{ 4608, 4991 },
	{ 6016, 6143 },
	{ 131072, 173791 },
	{ 173824, 177983 },
	{ 177984, 178207 },
	{ 178208, 183983 },
	{ 183984, 191471 },
	{ 196608, 201551 },
	{ 201552, 205743 }
}

local function inRanges(p1, List): boolean
	for _, Value in List do
		if Value[1] <= p1 and p1 <= Value[2] then
			return true
		end
	end
	return false
end

local function fold(p2: number): number
	-- upvalues: List1 (copy)
	if p2 >= 65281 and p2 <= 65374 then
		p2 -= 65248
	end
	for _, Value in List1 do
		if Value[1] <= p2 and p2 <= Value[2] then
			return p2 + Value[3]
		end
	end
	return p2
end

local function codepointsOf(p3) --[[ Line: 165 | Recovered 1 call inlined by the compiler ]]
	local List = {}
	
	for _, Value in utf8.codes(p3) do
		table.insert(List, Value)
	end
	return List
end

local function fromCodepoints(Codepoints): string
	local Buffer = table.create(#Codepoints)
	
	for i, Codepoint in Codepoints do
		Buffer[i] = utf8.char(Codepoint)
	end
	return table.concat(Buffer)
end

local function collapseWhitespace(MoveResult)
	-- upvalues: List (copy)
	local List1 = {}
	local Flag = false
	local Flag1 = nil
	
	for _, Value in MoveResult do
		Flag1 = false
		
		for _, Value1 in List do
			if Value1[1] <= Value and Value <= Value1[2] then
				Flag1 = true
				break
			end
		end
		if Flag1 then
			Flag = #List1 > 0
		else
			if Flag then
				table.insert(List1, 32)
				Flag = false
			end
			table.insert(List1, Value)
		end
	end
	return List1
end

local function sameCodepoints(List, p4): boolean
	if #List ~= #p4 then
		return false
	end
	for i, Value in List do
		if Value ~= p4[i] then
			return false
		end
	end
	return true
end

local function trimDecorativeBoundaries(p5)
	-- upvalues: List2 (copy), collapseWhitespace (copy)
	local Index = 1
	local CountP8 = #p5
	local Flag = nil
	local Flag1 = nil
	while Index <= CountP8 do
		local v1 = p5[Index]
		Flag1 = false
		
		for _, Value in List2 do
			if Value[1] <= v1 and v1 <= Value[2] then
				Flag1 = true
				break
			end
		end
		if not Flag1 then break end
		Index += 1
	end
	while Index <= CountP8 do
		local v2 = p5[CountP8]
		Flag = false
		
		for _, Value1 in List2 do
			if Value1[1] <= v2 and v2 <= Value1[2] then
				Flag = true
				break
			end
		end
		if not Flag then break end
		CountP8 -= 1
	end
	return (collapseWhitespace(table.move(p5, Index, CountP8, 1, {})))
end

return {
	specVersion = "marketplace-query-v2",
	normalizeQueryWhitespace = function(Text)
		-- upvalues: fromCodepoints (copy), collapseWhitespace (copy), codepointsOf (copy)
		if Text == nil or utf8.len(Text) == nil then
			return nil
		end
		return fromCodepoints((collapseWhitespace(codepointsOf(Text))))
	end,
	canonicalizeMarketplaceQuery = function(Text)
		-- upvalues: fold (copy), List (copy), List3 (copy), trimDecorativeBoundaries (copy), List4 (copy), fromCodepoints (copy)
		if Text == nil or utf8.len(Text) == nil then
			return nil
		end
		local List1 = {}
		local Flag = false
		local Flag1 = nil
		local Flag2 = nil
		
		for _, Value in utf8.codes(Text) do
			local FoldResult = fold(Value)
			Flag1 = false
			
			for _, Value1 in List do
				if Value1[1] <= FoldResult and FoldResult <= Value1[2] then
					Flag1 = true
					break
				end
			end
			if Flag1 then
				Flag = #List1 > 0
			else
				Flag2 = false
				
				for _, Value2 in List3 do
					if Value2[1] <= FoldResult and FoldResult <= Value2[2] then
						Flag2 = true
						break
					end
				end
				if not Flag2 then
					if Flag then
						table.insert(List1, 32)
						Flag = false
					end
					table.insert(List1, FoldResult)
				end
			end
		end
		local TrimDecorativeBoundariesResult = trimDecorativeBoundaries(List1)
		local Flag3 = nil
		while true do
			if #TrimDecorativeBoundariesResult == #List1 then
				Flag3 = true
				
				for i, Value3 in TrimDecorativeBoundariesResult do
					if Value3 ~= List1[i] then
						Flag3 = false
						break
					end
				end
			else
				Flag3 = false
			end
			if Flag3 then break end
			List1 = TrimDecorativeBoundariesResult
			TrimDecorativeBoundariesResult = trimDecorativeBoundaries(List1)
		end
		local Flag4 = nil
		for _, Value4 in List1 do
			Flag4 = false
			
			for _, Value5 in List4 do
				if Value5[1] <= Value4 and Value4 <= Value5[2] then
					Flag4 = true
					break
				end
			end
			if Flag4 then
				return fromCodepoints(List1)
			end
		end
		return nil
	end
}