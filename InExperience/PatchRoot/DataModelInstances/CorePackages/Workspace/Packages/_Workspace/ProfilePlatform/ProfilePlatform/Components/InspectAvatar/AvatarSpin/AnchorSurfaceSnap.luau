-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local _ = require(script.Parent.ItemAnchors)

local function perpendicularAxes(Vector)
	local Direction = Vector:Cross(if math.abs(Vector.Y) < 0.9 then Vector3.new(0, 1, 0) else Vector3.new(1, 0, 0)).Unit
	
	return Direction, Vector:Cross(Direction).Unit
end

local function medoid(Entry)
	local Entry1 = Entry[1]
	local Best = math.huge
	
	for _, Value in Entry do
		local NewMagnitude = 0
		
		for _, Value1 in Entry do
			NewMagnitude += (Value - Value1).Magnitude
		end
		if NewMagnitude < Best then
			Entry1 = Value
			Best = NewMagnitude
		end
	end
	return Entry1
end

local function isSnappable(p1): boolean
	local Part = p1.part
	
	return Part:IsDescendantOf(p1.target) and Part:FindFirstChildWhichIsA("SpecialMesh") == nil
end

local Module = {
	snapAnchor = function(World, Tbl, CF, p1)
		-- upvalues: medoid (copy)
		local Part = Tbl.part
		
		if not Part:IsDescendantOf(Tbl.target) or Part:FindFirstChildWhichIsA("SpecialMesh") ~= nil then
			return Tbl
		end
		local Part1 = Tbl.part
		local v1 = Part1.CFrame:PointToWorldSpace(Tbl.offset)
		local Normal = Tbl.normal
		local Direction = if Normal then CF:VectorToWorldSpace(Normal) else p1 - v1
		
		if Direction.Magnitude < 0.000001 then
			return Tbl
		end
		local Direction1: number = Direction.Unit
		local Direction2 = Direction1:Cross(if math.abs(Direction1.Y) < 0.9 then Vector3.new(0, 1, 0) else Vector3.new(1, 0, 0)).Unit
		local Direction21 = Direction1:Cross(Direction2).Unit
		local MagnitudeRatio = Part1.Size.Magnitude / 2
		local RaycastParams1 = RaycastParams.new()
		RaycastParams1.FilterType = Enum.RaycastFilterType.Include
		RaycastParams1.FilterDescendantsInstances = { Tbl.target }
		local Positions = {}
		
		for i = 0, 6 do
			for i1 = 0, 6 do
				local RaycastResult = World:Raycast(v1 + Direction1 * (MagnitudeRatio * 2) + Direction2 * ((i / 6 * 2 - 1) * MagnitudeRatio) + Direction21 * ((i1 / 6 * 2 - 1) * MagnitudeRatio), -Direction1 * (MagnitudeRatio * 4), RaycastParams1)
				
				if RaycastResult then
					table.insert(Positions, RaycastResult.Position)
				end
			end
		end
		if #Positions == 0 then
			return Tbl
		else
			local Copy = table.clone(Tbl)
			Copy.offset = Part1.CFrame:PointToObjectSpace(medoid(Positions) + Direction1 * 0.02)
			
			return Copy
		end
	end
}

function Module.snap(World, List, CF, p2)
	-- upvalues: Module (copy)
	local List1 = {}
	
	for _, Value in List do
		local Anchors = {}
		
		for _, Anchor in Value.anchors do
			table.insert(Anchors, Module.snapAnchor(World, Anchor, CF, p2))
		end
		table.insert(List1, { itemId = Value.itemId, anchors = Anchors })
	end
	return List1
end

return Module