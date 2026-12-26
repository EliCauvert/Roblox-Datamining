-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.8ms ]]

local _ = require(script.Parent.ViewportProjection)
local List = { 16, 44, 72 }

local function rectOverlapArea(Vector, Vector1, Gap): number
	return math.max(0, math.min(Vector.x + Vector.width + Gap, Vector1.x + Vector1.width + Gap) - math.max(Vector.x - Gap, Vector1.x - Gap)) * math.max(0, math.min(Vector.y + Vector.height + Gap, Vector1.y + Vector1.height + Gap) - math.max(Vector.y - Gap, Vector1.y - Gap))
end

local function pointInRect(p1, p2, Vector, p3): boolean
	return Vector.x - p3 <= p1 and (p1 <= Vector.x + Vector.width + p3 and Vector.y - p3 <= p2) and p2 <= Vector.y + Vector.height + p3
end

local function clipEdge(A: number, B: number, C: number, D: number)
	if A == 0 then
		return B > 0, C, D
	end
	local E = B / A
	
	if A < 0 then
		C = math.max(C, E)
	else
		D = math.min(D, E)
	end
	return C < D, C, D
end

local function segmentCrossesRect(AnchorX, AnchorY, AttachX, AttachY, Vector): boolean
	local AttachXDelta = AttachX - AnchorX
	local AttachYDelta = AttachY - AnchorY
	local Negated = -AttachXDelta
	local AnchorXDelta = AnchorX - Vector.x
	local Largest = 0
	local Smallest = 1
	local Largest1 = nil
	local IsAnchorXDeltaAbove = nil
	local Smallest1 = nil
	
	if Negated == 0 then
		IsAnchorXDeltaAbove = AnchorXDelta > 0
		Largest1 = Largest
		Smallest1 = Smallest
	else
		local AnchorXDeltaRatio = AnchorXDelta / Negated
		
		if Negated < 0 then
			Largest = math.max(Largest, AnchorXDeltaRatio)
		else
			Smallest = math.min(Smallest, AnchorXDeltaRatio)
		end
		IsAnchorXDeltaAbove = Largest < Smallest
		Largest1 = Largest
		Smallest1 = Smallest
	end
	if IsAnchorXDeltaAbove then
		local XDelta = Vector.x + Vector.width - AnchorX
		local Largest2: number = Largest1
		local Smallest2: number = Smallest1
		local IsXDeltaAbove = nil
		local Largest21 = nil
		local Smallest21 = nil
		
		if AttachXDelta == 0 then
			IsXDeltaAbove = XDelta > 0
			Largest21 = Largest2
			Smallest21 = Smallest2
		else
			local XDeltaRatio = XDelta / AttachXDelta
			
			if AttachXDelta < 0 then
				Largest2 = math.max(Largest2, XDeltaRatio)
			else
				Smallest2 = math.min(Smallest2, XDeltaRatio)
			end
			IsXDeltaAbove = Largest2 < Smallest2
			Largest21 = Largest2
			Smallest21 = Smallest2
		end
		IsAnchorXDeltaAbove = IsXDeltaAbove
		Largest1 = Largest21
		Smallest1 = Smallest21
	end
	if IsAnchorXDeltaAbove then
		local Negated1 = -AttachYDelta
		local AnchorYDelta = AnchorY - Vector.y
		local Largest3: number = Largest1
		local Smallest3: number = Smallest1
		local IsAnchorYDeltaAbove = nil
		local Largest31 = nil
		local Smallest31 = nil
		
		if Negated1 == 0 then
			IsAnchorYDeltaAbove = AnchorYDelta > 0
			Largest31 = Largest3
			Smallest31 = Smallest3
		else
			local AnchorYDeltaRatio = AnchorYDelta / Negated1
			
			if Negated1 < 0 then
				Largest3 = math.max(Largest3, AnchorYDeltaRatio)
			else
				Smallest3 = math.min(Smallest3, AnchorYDeltaRatio)
			end
			IsAnchorYDeltaAbove = Largest3 < Smallest3
			Largest31 = Largest3
			Smallest31 = Smallest3
		end
		IsAnchorXDeltaAbove = IsAnchorYDeltaAbove
		Largest1 = Largest31
		Smallest1 = Smallest31
	end
	if IsAnchorXDeltaAbove then
		local YDelta = Vector.y + Vector.height - AnchorY
		local Largest4: number = Largest1
		local Smallest4: number = Smallest1
		
		if AttachYDelta == 0 then
			return YDelta > 0
		end
		local YDeltaRatio = YDelta / AttachYDelta
		
		if AttachYDelta < 0 then
			Largest4 = math.max(Largest4, YDeltaRatio)
		else
			Smallest4 = math.min(Smallest4, YDeltaRatio)
		end
		IsAnchorXDeltaAbove = Largest4 < Smallest4
	end
	return IsAnchorXDeltaAbove
end

local function orientation(p1, p2, p3, p4, p5, p6): number --[[ Line: 116 | Recovered 4 calls inlined by the compiler ]]
	local A = (p3 - p1) * (p6 - p2) - (p4 - p2) * (p5 - p1)
	
	return if A > 0 then 1 elseif A < 0 then -1 else 0
end

local function segmentsCross(AnchorX, AnchorY, AttachX, AttachY, AnchorX1, AnchorY1, AttachX1, AttachY1): boolean
	-- upvalues: orientation (copy)
	local Enabled = false
	
	if orientation(AnchorX, AnchorY, AttachX, AttachY, AnchorX1, AnchorY1) * orientation(AnchorX, AnchorY, AttachX, AttachY, AttachX1, AttachY1) < 0 then
		Enabled = orientation(AnchorX1, AnchorY1, AttachX1, AttachY1, AnchorX, AnchorY) * orientation(AnchorX1, AnchorY1, AttachX1, AttachY1, AttachX, AttachY) < 0
	end
	return Enabled
end

local function optionsFor(Vector, X, Y: number, Margin, XDelta)
	-- upvalues: List (copy)
	local List1 = {}
	
	for _, Value in List do
		for _, DirectionX in { -1, 1 } do
			local NewX = if DirectionX > 0 then Vector.x + Value * 0.4 else Vector.x - Value * 0.4 - X
			table.insert(List1, {
				key = `s{DirectionX}{Value}`,
				directionX = DirectionX,
				x = if DirectionX > 0 then Vector.x + Value else Vector.x - Value - X,
				y = Vector.y - Y / 2
			})
			table.insert(List1, {
				key = `u{DirectionX}{Value}`,
				directionX = DirectionX,
				x = NewX,
				y = Vector.y - Y - Value * 0.7
			})
			table.insert(List1, {
				key = `d{DirectionX}{Value}`,
				directionX = DirectionX,
				x = NewX,
				y = Vector.y + Value * 0.7
			})
		end
	end
	table.insert(List1, {
		key = "gl",
		directionX = -1,
		x = Margin,
		y = Vector.y - Y / 2
	})
	table.insert(List1, {
		key = "gr",
		directionX = 1,
		x = XDelta,
		y = Vector.y - Y / 2
	})
	
	return List1
end

return {
	findProblems = function(List, List1)
		-- upvalues: rectOverlapArea (copy), segmentsCross (copy), segmentCrossesRect (copy)
		local T = {}
		
		for _, Value in List1 do
			T[Value.id] = Value
		end
		local T1 = {}
		
		for i, Vector in List do
			local Entry = T[Vector.id]
			local X = if Entry then Entry.x else Vector.anchorX
			local Y = if Entry then Entry.y else Vector.anchorY
			T1[i] = {
				anchorX = X,
				anchorY = Y,
				attachX = math.clamp(X, Vector.x, Vector.x + Vector.width),
				attachY = math.clamp(Y, Vector.y, Vector.y + Vector.height)
			}
		end
		local List2 = {}
		
		for i1, Vector1 in List do
			local Entry = T1[i1]
			
			for _, Vector2 in List1 do
				local A: number = if Vector2.id == Vector1.id then 6 else 4
				local X = Vector2.x
				local Y = Vector2.y
				
				if Vector1.x - A <= X and (X <= Vector1.x + Vector1.width + A and (Vector1.y - A <= Y and Y <= Vector1.y + Vector1.height + A)) then
					table.insert(List2, "coversPin")
				end
			end
			for i2 = i1 + 1, #List do
				local Item = List[i2]
				local Entry1 = T1[i2]
				
				if rectOverlapArea(Vector1, Item, 0) > 0 then
					table.insert(List2, "overlap")
				end
				if segmentsCross(Entry.anchorX, Entry.anchorY, Entry.attachX, Entry.attachY, Entry1.anchorX, Entry1.anchorY, Entry1.attachX, Entry1.attachY) then
					table.insert(List2, "leadersCross")
				end
				if segmentCrossesRect(Entry.anchorX, Entry.anchorY, Entry.attachX, Entry.attachY, Item) or segmentCrossesRect(Entry1.anchorX, Entry1.anchorY, Entry1.attachX, Entry1.attachY, Vector1) then
					table.insert(List2, "leaderThroughCard")
				end
			end
		end
		return List2
	end,
	layout = function(Tbl, p1)
		-- upvalues: optionsFor (copy), rectOverlapArea (copy), segmentsCross (copy), segmentCrossesRect (copy)
		local Copy = table.clone(Tbl)
		table.sort(Copy, function(A, B): boolean
			-- upvalues: p1 (copy)
			local IsIdMatch = A.id == p1.focusId
			
			return if IsIdMatch == (B.id == p1.focusId) then if A.score == B.score then A.id < B.id else B.score < A.score else IsIdMatch
		end)
		local List = {}
		while p1.maxCount < #Copy do
			table.insert(List, 1, (table.remove(Copy)))
		end
		local X = p1.cardSize.X
		local Y = p1.cardSize.Y
		local Margin = p1.margin
		local XDelta = p1.viewportSize.X - p1.margin - X
		local Top = p1.top
		local YDelta = p1.viewportSize.Y - p1.bottom - Y
		local XRatio = p1.viewportSize.X / 2
		local Pins = p1.pins or {}
		
		local function place(Vector, List, Key)
			-- upvalues: optionsFor (upval), X (copy), Y (copy), Margin (copy), XDelta (copy), Top (copy), YDelta (copy), rectOverlapArea (upval), p1 (copy), segmentsCross (upval), segmentCrossesRect (upval), Pins (copy), XRatio (copy)
			local v1 = nil
			
			for _, Vector1 in optionsFor(Vector, X, Y, Margin, XDelta) do
				if not Key or Vector1.key == Key then
					local ClampedX = math.clamp(Vector1.x, Margin, (math.max(Margin, XDelta)))
					local ClampedY = math.clamp(Vector1.y, Top, (math.max(Top, YDelta)))
					local Vector2 = { x = ClampedX, y = ClampedY, width = X, height = Y }
					local ClampedX1 = math.clamp(Vector.x, ClampedX, ClampedX + X)
					local ClampedY1 = math.clamp(Vector.y, ClampedY, ClampedY + Y)
					local NewAbsoluteClampedX = math.abs(ClampedX - Vector1.x) + math.abs(ClampedY - Vector1.y)
					local X1 = Vector.x
					local Y1 = Vector.y
					
					if Vector2.x - 6 <= X1 and (X1 <= Vector2.x + Vector2.width + 6 and (Vector2.y - 6 <= Y1 and Y1 <= Vector2.y + Vector2.height + 6)) then
						NewAbsoluteClampedX += 5000
					end
					local SignClampedX = math.sign(ClampedX + X / 2 - Vector.x)
					
					for _, Vector3 in List do
						NewAbsoluteClampedX += rectOverlapArea(Vector2, Vector3, p1.gap) * 2400 / (X * Y)
						
						if rectOverlapArea(Vector2, Vector3, 0) > 0 then
							NewAbsoluteClampedX += 1000
						end
						if segmentsCross(Vector.x, Vector.y, ClampedX1, ClampedY1, Vector3.anchorX, Vector3.anchorY, Vector3.attachX, Vector3.attachY) then
							NewAbsoluteClampedX += 1000
						end
						local AnchorX = Vector3.anchorX
						local AnchorY = Vector3.anchorY
						
						if Vector2.x - 4 <= AnchorX and (AnchorX <= Vector2.x + Vector2.width + 4 and (Vector2.y - 4 <= AnchorY and AnchorY <= Vector2.y + Vector2.height + 4)) then
							NewAbsoluteClampedX += 1000
						end
						if segmentCrossesRect(Vector.x, Vector.y, ClampedX1, ClampedY1, Vector3) or segmentCrossesRect(Vector3.anchorX, Vector3.anchorY, Vector3.attachX, Vector3.attachY, Vector2) then
							NewAbsoluteClampedX += 1000
						end
						if SignClampedX == math.sign(Vector3.x + X / 2 - Vector3.anchorX) and (Vector.y - Vector3.anchorY) * (ClampedY - Vector3.y) < 0 then
							NewAbsoluteClampedX += 120
						end
					end
					for _, Pin in Pins do
						if Pin.id ~= Vector.id then
							local X2 = Pin.x
							local Y2 = Pin.y
							
							if Vector2.x - 4 <= X2 and (X2 <= Vector2.x + Vector2.width + 4 and (Vector2.y - 4 <= Y2 and Y2 <= Vector2.y + Vector2.height + 4)) then
								NewAbsoluteClampedX += 1000
							end
						end
					end
					if p1.avatarRect then
						NewAbsoluteClampedX += rectOverlapArea(Vector2, p1.avatarRect, 0) * 200 / (X * Y)
					end
					local NewNewAbsoluteClampedX = NewAbsoluteClampedX + math.sqrt((ClampedX1 - Vector.x) ^ 2 + (ClampedY1 - Vector.y) ^ 2) * 0.5
					
					if Vector1.directionX * (Vector.x - XRatio) < -8 then
						NewNewAbsoluteClampedX += 22
					end
					if p1.previousKeys and p1.previousKeys[Vector.id] == Vector1.key then
						NewNewAbsoluteClampedX -= 30
					end
					if v1 == nil or NewNewAbsoluteClampedX < v1.cost then
						v1 = {
							id = Vector.id,
							x = ClampedX,
							y = ClampedY,
							width = X,
							height = Y,
							anchorX = Vector.x,
							anchorY = Vector.y,
							attachX = ClampedX1,
							attachY = ClampedY1,
							key = Vector1.key,
							cost = NewNewAbsoluteClampedX
						}
					end
				end
			end
			return v1
		end
		
		local List1 = {}
		
		for _, Value in Copy do
			table.insert(List1, (place(Value, List1)))
		end
		local function othersOf(p2)
			-- upvalues: List1 (copy)
			local List = {}
			
			for i, Value in List1 do
				if i ~= p2 then
					table.insert(List, Value)
				end
			end
			return List
		end
		
		local function refine()
			-- upvalues: List1 (copy), place (copy), Copy (copy)
			for _ = 1, 2 do
				for i = 1, #List1 do
					local Entry = Copy[i]
					local List = {}
					
					for i2, Value in List1 do
						if i2 ~= i then
							table.insert(List, Value)
						end
					end
					List1[i] = place(Entry, List)
				end
			end
			for i1 = 1, #List1 do
				local Entry = Copy[i1]
				local List = {}
				
				for i, Value in List1 do
					if i ~= i1 then
						table.insert(List, Value)
					end
				end
				List1[i1] = place(Entry, List, List1[i1].key)
			end
		end
		
		refine()
		
		local function isCoveredByFocus(Vector): boolean
			-- upvalues: List1 (copy), p1 (copy)
			for _, Vector1 in List1 do
				if Vector1.id == p1.focusId and Vector1 ~= Vector then
					local AnchorX = Vector.anchorX
					local AnchorY = Vector.anchorY
					
					if Vector1.x - 4 <= AnchorX and (AnchorX <= Vector1.x + Vector1.width + 4 and (Vector1.y - 4 <= AnchorY and AnchorY <= Vector1.y + Vector1.height + 4)) then
						return true
					end
				end
			end
			return false
		end
		while true do
			local Index = nil
			for i, Value1 in List1 do
				if Value1.id ~= p1.focusId and (Value1.cost > 520 or isCoveredByFocus(Value1)) and (Index == nil or Copy[i].score <= Copy[Index].score) then
					Index = i
				end
			end
			if Index == nil then break end
			table.remove(Copy, Index)
			table.remove(List1, Index)
			local Removed = table.remove(List, 1)
			
			if Removed then
				table.insert(Copy, Removed)
				table.insert(List1, (place(Removed, List1)))
			end
			refine()
		end
		local List2 = {}
		
		for _, Vector in List1 do
			table.insert(List2, {
				id = Vector.id,
				x = Vector.x,
				y = Vector.y,
				width = Vector.width,
				height = Vector.height,
				anchorX = Vector.anchorX,
				anchorY = Vector.anchorY,
				attachX = Vector.attachX,
				attachY = Vector.attachY,
				key = Vector.key
			})
		end
		return List2
	end
}