local function countCommonItemsF(ACommonFollowing: number, AStartFollowing, BCommonFollowing: number, BStartFollowing, p1): number
	local Count = 0
	while ACommonFollowing < AStartFollowing and (BCommonFollowing < BStartFollowing and p1(ACommonFollowing, BCommonFollowing)) do
		ACommonFollowing += 1
		BCommonFollowing += 1
		Count += 1
	end
	return Count
end

local function countCommonItemsR(AEndPreceding, p2: number, BEndPreceding, p3: number, p4): number
	local Count = 0
	while AEndPreceding <= p2 and (BEndPreceding <= p3 and p4(p2, p3)) do
		p2 -= 1
		p3 -= 1
		Count += 1
	end
	return Count
end

local function extendPathsF(Count, AStartFollowing, BStartFollowing, p5: number, p6, p7, p8)
	-- upvalues: countCommonItemsF (copy)
	local v1 = 0
	local Negated = -Count
	local v2: number = p7[v1 + 1]
	local v3 = v2
	local v4 = v1 + 1
	p7[v4] += countCommonItemsF(v2 + 1, AStartFollowing, p5 + v2 - Negated + 1, BStartFollowing, p6)
	local Count1 = Count < p8 and Count or p8
	local Count2 = v1 + 1
	local NewNegated = Negated + 2
	while Count2 <= Count1 do
		local v5 = nil
		if Count2 == Count or v3 >= p7[Count2 + 1] then
			v5 = v3 + 1
			
			if AStartFollowing <= v5 then
				return Count2 - 1
			end
		else
			v5 = p7[Count2 + 1]
		end
		v3 = p7[Count2 + 1]
		p7[Count2 + 1] = v5 + countCommonItemsF(v5 + 1, AStartFollowing, p5 + v5 - NewNegated + 1, BStartFollowing, p6)
		Count2 += 1
		NewNegated += 2
	end
	return p8
end

local function extendPathsR(Count: number, AEndPreceding, BEndPreceding, p9: number, p10, p11, p12)
	-- upvalues: countCommonItemsR (copy)
	local v6 = 0
	local v7: number = p11[v6 + 1]
	local v8 = v7
	local v9 = v6 + 1
	p11[v9] -= countCommonItemsR(AEndPreceding, v7 - 1, BEndPreceding, p9 + v7 - Count - 1, p10)
	local Count1 = Count < p12 and Count or p12
	local Count2 = v6 + 1
	local CountDelta = Count - 2
	while Count2 <= Count1 do
		local v10 = nil
		if Count2 == Count or p11[Count2 + 1] >= v8 then
			v10 = v8 - 1
			
			if v10 < AEndPreceding then
				return Count2 - 1
			end
		else
			v10 = p11[Count2 + 1]
		end
		v8 = p11[Count2 + 1]
		p11[Count2 + 1] = v10 - countCommonItemsR(AEndPreceding, v10 - 1, BEndPreceding, p9 + v10 - CountDelta - 1, p10)
		Count2 += 1
		CountDelta -= 2
	end
	return p12
end

local function extendOverlappablePathsF(Count: number, AEndPreceding, AStartFollowing, BEndPreceding, BStartFollowing, p13, p14, p15, p16, p17, p18): boolean
	-- upvalues: countCommonItemsF (copy), countCommonItemsR (copy)
	local BEndPrecedingDelta = BEndPreceding - AEndPreceding
	local BStartFollowingDelta = BStartFollowing - BEndPreceding - (AStartFollowing - AEndPreceding)
	local v11 = -BStartFollowingDelta - (Count - 1)
	local NewCount = -BStartFollowingDelta + (Count - 1)
	local v12 = 0
	local Count1 = Count < p15 and Count or p15
	local Count2 = 0
	local Negated = -Count
	local BEndPrecedingDeltaDelta = nil
	local v13 = nil
	local IsCountMatch = nil
	local V38 = nil
	local CountCommonItemsFResult = nil
	local NewV = nil
	while Count2 <= Count1 do
		IsCountMatch = Count2 == 0 or Count2 ~= Count and v12 < p14[Count2 + 1]
		v13 = IsCountMatch and p14[Count2 + 1] or v12
		V38 = IsCountMatch and v13 or v13 + 1
		BEndPrecedingDeltaDelta = BEndPrecedingDelta + V38 - Negated
		CountCommonItemsFResult = countCommonItemsF(V38 + 1, AStartFollowing, BEndPrecedingDeltaDelta + 1, BStartFollowing, p13)
		NewV = V38 + CountCommonItemsFResult
		v12 = p14[Count2 + 1]
		p14[Count2 + 1] = NewV
		
		if v11 <= Negated and Negated <= NewCount then
			local CountRatio = (Count - 1 - (Negated + BStartFollowingDelta)) / 2
			
			if CountRatio <= p17 and p16[CountRatio + 1] - 1 <= NewV then
				local BEndPrecedingDeltaDelta1 = BEndPrecedingDelta + v13 - (IsCountMatch and Negated + 1 or Negated - 1)
				local CountCommonItemsRResult: number = countCommonItemsR(AEndPreceding, v13, BEndPreceding, BEndPrecedingDeltaDelta1, p13)
				local BEndPrecedingDeltaDeltaDelta = BEndPrecedingDeltaDelta1 - CountCommonItemsRResult
				local NewCountCommonItemsRResult = v13 - CountCommonItemsRResult + 1
				local NewBEndPrecedingDeltaDeltaDelta = BEndPrecedingDeltaDeltaDelta + 1
				p18.nChangePreceding = Count - 1
				
				if Count - 1 == NewCountCommonItemsRResult + NewBEndPrecedingDeltaDeltaDelta - AEndPreceding - BEndPreceding then
					p18.aEndPreceding = AEndPreceding
					p18.bEndPreceding = BEndPreceding
				else
					p18.aEndPreceding = NewCountCommonItemsRResult
					p18.bEndPreceding = NewBEndPrecedingDeltaDeltaDelta
				end
				p18.nCommonPreceding = CountCommonItemsRResult
				
				if CountCommonItemsRResult ~= 0 then
					p18.aCommonPreceding = NewCountCommonItemsRResult
					p18.bCommonPreceding = NewBEndPrecedingDeltaDeltaDelta
				end
				p18.nCommonFollowing = CountCommonItemsFResult
				
				if CountCommonItemsFResult ~= 0 then
					p18.aCommonFollowing = V38 + 1
					p18.bCommonFollowing = BEndPrecedingDeltaDelta + 1
				end
				local NewNewV = NewV + 1
				local NewBEndPrecedingDeltaDelta = BEndPrecedingDeltaDelta + CountCommonItemsFResult + 1
				p18.nChangeFollowing = Count - 1
				
				if Count - 1 == AStartFollowing + BStartFollowing - NewNewV - NewBEndPrecedingDeltaDelta then
					p18.aStartFollowing = AStartFollowing
					p18.bStartFollowing = BStartFollowing
				else
					p18.aStartFollowing = NewNewV
					p18.bStartFollowing = NewBEndPrecedingDeltaDelta
				end
				return true
			end
		end
		Count2 += 1
		Negated += 2
	end
	return false
end

local function extendOverlappablePathsR(Count: number, AEndPreceding, AStartFollowing, BEndPreceding, BStartFollowing, p19, p20, p21, ACommonPrecedings, p22, p23): boolean
	-- upvalues: countCommonItemsR (copy), countCommonItemsF (copy)
	local BStartFollowingDelta = BStartFollowing - AStartFollowing
	local BStartFollowingDelta1 = BStartFollowing - BEndPreceding - (AStartFollowing - AEndPreceding)
	local BStartFollowingDeltaDelta = BStartFollowingDelta1 - Count
	local NewBStartFollowingDelta = BStartFollowingDelta1 + Count
	local v14 = 0
	local Count1 = Count < p22 and Count or p22
	local Count2 = 0
	local Count3: number = Count
	local BStartFollowingDeltaDelta1 = nil
	local ACommonPreceding = nil
	local IsCountMatch = nil
	local CountCommonItemsRResult = nil
	local ACommonPrecedingDelta = nil
	while Count2 <= Count1 do
		IsCountMatch = Count2 == 0 or Count2 ~= Count and v14 > ACommonPrecedings[Count2 + 1]
		ACommonPreceding = IsCountMatch and ACommonPrecedings[Count2 + 1] or v14
		local ACommonPreceding1 = IsCountMatch and ACommonPreceding or ACommonPreceding - 1
		BStartFollowingDeltaDelta1 = BStartFollowingDelta + ACommonPreceding1 - Count3
		CountCommonItemsRResult = countCommonItemsR(AEndPreceding, ACommonPreceding1 - 1, BEndPreceding, BStartFollowingDeltaDelta1 - 1, p19)
		ACommonPrecedingDelta = ACommonPreceding1 - CountCommonItemsRResult
		v14 = ACommonPrecedings[Count2 + 1]
		ACommonPrecedings[Count2 + 1] = ACommonPrecedingDelta
		
		if BStartFollowingDeltaDelta <= Count3 and Count3 <= NewBStartFollowingDelta then
			local CountRatio = (Count + (Count3 - BStartFollowingDelta1)) / 2
			
			if CountRatio <= p21 and ACommonPrecedingDelta - 1 <= p20[CountRatio + 1] then
				local BStartFollowingDeltaDeltaDelta = BStartFollowingDeltaDelta1 - CountCommonItemsRResult
				p23.nChangePreceding = Count
				
				if Count == ACommonPrecedingDelta + BStartFollowingDeltaDeltaDelta - AEndPreceding - BEndPreceding then
					p23.aEndPreceding = AEndPreceding
					p23.bEndPreceding = BEndPreceding
				else
					p23.aEndPreceding = ACommonPrecedingDelta
					p23.bEndPreceding = BStartFollowingDeltaDeltaDelta
				end
				p23.nCommonPreceding = CountCommonItemsRResult
				
				if CountCommonItemsRResult ~= 0 then
					p23.aCommonPreceding = ACommonPrecedingDelta
					p23.bCommonPreceding = BStartFollowingDeltaDeltaDelta
				end
				p23.nChangeFollowing = Count - 1
				
				if Count == 1 then
					p23.nCommonFollowing = 0
					p23.aStartFollowing = AStartFollowing
					p23.bStartFollowing = BStartFollowing
				else
					local BStartFollowingDeltaDelta2 = BStartFollowingDelta + ACommonPreceding - (IsCountMatch and Count3 - 1 or Count3 + 1)
					local CountCommonItemsFResult: number = countCommonItemsF(ACommonPreceding, AStartFollowing, BStartFollowingDeltaDelta2, BStartFollowing, p19)
					p23.nCommonFollowing = CountCommonItemsFResult
					
					if CountCommonItemsFResult ~= 0 then
						p23.aCommonFollowing = ACommonPreceding
						p23.bCommonFollowing = BStartFollowingDeltaDelta2
					end
					local NewACommonPreceding = ACommonPreceding + CountCommonItemsFResult
					local NewBStartFollowingDeltaDelta = BStartFollowingDeltaDelta2 + CountCommonItemsFResult
					
					if Count - 1 == AStartFollowing + BStartFollowing - NewACommonPreceding - NewBStartFollowingDeltaDelta then
						p23.aStartFollowing = AStartFollowing
						p23.bStartFollowing = BStartFollowing
					else
						p23.aStartFollowing = NewACommonPreceding
						p23.bStartFollowing = NewBStartFollowingDeltaDelta
					end
				end
				return true
			end
		end
		Count2 += 1
		Count3 -= 2
	end
	return false
end

local function divide(p24, AEndPreceding: number, AStartFollowing: number, BEndPreceding: number, BStartFollowing: number, p25, Entry, Entry1, p26)
	-- upvalues: extendPathsF (copy), extendPathsR (copy), extendOverlappablePathsR (copy), extendOverlappablePathsF (copy)
	local BEndPrecedingDelta = BEndPreceding - AEndPreceding
	local BStartFollowingDelta = BStartFollowing - AStartFollowing
	local AStartFollowingDelta = AStartFollowing - AEndPreceding
	local BStartFollowingDelta1 = BStartFollowing - BEndPreceding
	local BStartFollowingDeltaDelta = BStartFollowingDelta1 - AStartFollowingDelta
	local AStartFollowingDelta1 = AStartFollowingDelta
	local AStartFollowingDelta2 = AStartFollowingDelta
	Entry[1] = AEndPreceding - 1
	Entry1[1] = AStartFollowing
	
	if BStartFollowingDeltaDelta % 2 == 0 then
		local v15 = (if p24 == 0 then BStartFollowingDeltaDelta else p24 or BStartFollowingDeltaDelta) / 2
		
		for i = 1, (AStartFollowingDelta + BStartFollowingDelta1) / 2 do
			AStartFollowingDelta1 = extendPathsF(i, AStartFollowing, BStartFollowing, BEndPrecedingDelta, p25, Entry, AStartFollowingDelta1)
			
			if i < v15 then
				AStartFollowingDelta2 = extendPathsR(i, AEndPreceding, BEndPreceding, BStartFollowingDelta, p25, Entry1, AStartFollowingDelta2)
			elseif extendOverlappablePathsR(i, AEndPreceding, AStartFollowing, BEndPreceding, BStartFollowing, p25, Entry, AStartFollowingDelta1, Entry1, AStartFollowingDelta2, p26) then return end
		end
	else
		local v16 = ((if p24 == 0 then BStartFollowingDeltaDelta else p24 or BStartFollowingDeltaDelta) + 1) / 2
		local AStartFollowingDeltaRatio = (AStartFollowingDelta + BStartFollowingDelta1 + 1) / 2
		local v17 = 1
		local ExtendPathsFResult = extendPathsF(v17, AStartFollowing, BStartFollowing, BEndPrecedingDelta, p25, Entry, AStartFollowingDelta1)
		local Count = v17 + 1
		while Count <= AStartFollowingDeltaRatio do
			AStartFollowingDelta2 = extendPathsR(Count - 1, AEndPreceding, BEndPreceding, BStartFollowingDelta, p25, Entry1, AStartFollowingDelta2)
			
			if Count < v16 then
				ExtendPathsFResult = extendPathsF(Count, AStartFollowing, BStartFollowing, BEndPrecedingDelta, p25, Entry, ExtendPathsFResult)
			elseif extendOverlappablePathsF(Count, AEndPreceding, AStartFollowing, BEndPreceding, BStartFollowing, p25, Entry, ExtendPathsFResult, Entry1, AStartFollowingDelta2, p26) then return end
			Count += 1
		end
	end
	error(string.format("%s: no overlap aStart=%i aEnd=%i bStart=%i bEnd=%i", "diff-sequences", AEndPreceding, AStartFollowing, BEndPreceding, BStartFollowing))
end

local function findSubsequences(NChangeFollowing, AEndPreceding, AStartFollowing, BEndPreceding, BStartFollowing, p27: boolean, Entry, p28, p29, p30)
	-- upvalues: divide (copy), findSubsequences (copy)
	if BStartFollowing - BEndPreceding < AStartFollowing - AEndPreceding then
		p27 = not p27
		
		if p27 and #Entry == 1 then
			local Unpacked1, Unpacked2_1 = unpack(Entry[1])
			Entry[2] = {
				function(p31, p32, p33)
					-- upvalues: Unpacked1 (copy)
					return Unpacked1(p31, p33, p32)
				end,
				function(p31, p32)
					-- upvalues: Unpacked2_1 (copy)
					return Unpacked2_1(p32, p31)
				end
			}
		end
		local AEndPreceding2 = AEndPreceding
		local AStartFollowing2 = AStartFollowing
		AEndPreceding = BEndPreceding
		AStartFollowing = BStartFollowing
		BEndPreceding = AEndPreceding2
		BStartFollowing = AStartFollowing2
	end
	local Unpacked, Unpacked2 = unpack(Entry[if p27 then 2 else 1])
	divide(NChangeFollowing, AEndPreceding, AStartFollowing, BEndPreceding, BStartFollowing, Unpacked2, p28, p29, p30)
	local NChangePreceding = p30.nChangePreceding
	local AEndPreceding1 = p30.aEndPreceding
	local BEndPreceding1 = p30.bEndPreceding
	local NCommonPreceding = p30.nCommonPreceding
	local ACommonPreceding = p30.aCommonPreceding
	local BCommonPreceding = p30.bCommonPreceding
	local NCommonFollowing = p30.nCommonFollowing
	local ACommonFollowing = p30.aCommonFollowing
	local BCommonFollowing = p30.bCommonFollowing
	local NChangeFollowing1 = p30.nChangeFollowing
	local AStartFollowing1 = p30.aStartFollowing
	local BStartFollowing1 = p30.bStartFollowing
	
	if AEndPreceding < AEndPreceding1 and BEndPreceding < BEndPreceding1 then
		findSubsequences(NChangePreceding, AEndPreceding, AEndPreceding1, BEndPreceding, BEndPreceding1, p27, Entry, p28, p29, p30)
	end
	if NCommonPreceding ~= 0 then
		Unpacked(NCommonPreceding, ACommonPreceding, BCommonPreceding)
	end
	if NCommonFollowing ~= 0 then
		Unpacked(NCommonFollowing, ACommonFollowing, BCommonFollowing)
	end
	if AStartFollowing1 < AStartFollowing and BStartFollowing1 < BStartFollowing then
		findSubsequences(NChangeFollowing1, AStartFollowing1, AStartFollowing, BStartFollowing1, BStartFollowing, p27, Entry, p28, p29, p30)
	end
end

local function validateLength(p31, p32: number)
	if typeof(p32) ~= "number" then
		error(string.format("%s: %s type %s is not a number", "diff-sequences", p31, (type(p32))))
	end
	if p32 ~= p32 or p32 % 1 ~= 0 or p32 == 1e999 then
		error(string.format("%s: %s is not an integer", "diff-sequences", p31))
	end
	if p32 < 0 then
		error(string.format("%s: %s type %s is a negative integer", "diff-sequences", p31, (type(p32))))
	end
end

local function _(p31, p32)
	if typeof(p32) ~= "function" then
		error(string.format("%s: %s type %s is not a function", "diff-sequences", p31, (type(p32))))
	end
end

return function(p31: number, p32: number, p33, Callback: (any, any, any) -> ())
	-- upvalues: validateLength (copy), countCommonItemsF (copy), countCommonItemsR (copy), findSubsequences (copy)
	validateLength("aLength", p31)
	validateLength("bLength", p32)
	
	if typeof(p33) ~= "function" then
		error(string.format("%s: %s type %s is not a function", "diff-sequences", "isCommon", (type(p33))))
	end
	if typeof(Callback) ~= "function" then
		error(string.format("%s: %s type %s is not a function", "diff-sequences", "foundSubsequence", (type(Callback))))
	end
	local CountCommonItemsFResult: number = countCommonItemsF(0, p31, 0, p32, p33)
	
	if CountCommonItemsFResult ~= 0 then
		Callback(CountCommonItemsFResult, 0, 0)
	end
	if p31 ~= CountCommonItemsFResult or p32 ~= CountCommonItemsFResult then
		local CountCommonItemsRResult: number = countCommonItemsR(CountCommonItemsFResult, p31 - 1, CountCommonItemsFResult, p32 - 1, p33)
		local v18 = p31 - CountCommonItemsRResult
		local v19 = p32 - CountCommonItemsRResult
		local NewCountCommonItemsFResult = CountCommonItemsFResult + CountCommonItemsRResult
		
		if p31 ~= NewCountCommonItemsFResult and p32 ~= NewCountCommonItemsFResult then
			findSubsequences(0, CountCommonItemsFResult, v18, CountCommonItemsFResult, v19, false, { { Callback, p33 } }, { 0 }, { 0 }, {
				aCommonFollowing = 0,
				aCommonPreceding = 0,
				aEndPreceding = 0,
				aStartFollowing = 0,
				bCommonFollowing = 0,
				bCommonPreceding = 0,
				bEndPreceding = 0,
				bStartFollowing = 0,
				nChangeFollowing = 0,
				nChangePreceding = 0,
				nCommonFollowing = 0,
				nCommonPreceding = 0
			})
		end
		if CountCommonItemsRResult ~= 0 then
			Callback(CountCommonItemsRResult, v18, v19)
		end
	end
end