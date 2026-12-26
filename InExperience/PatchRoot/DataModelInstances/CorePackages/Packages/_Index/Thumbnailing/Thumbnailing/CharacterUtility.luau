-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local function getHeadAttachments(Object)
	local T = {}
	local Head = Object:FindFirstChild("Head")
	
	if Head then
		for _, Attachment in pairs(Head:GetChildren()) do
			if Attachment:IsA("Attachment") then
				T[Attachment.Name] = true
			end
		end
	end
	return T
end

local function makeRotatedCorner(Scale, Scale1, Scale2, SizeRatio, Scale3): Vector3 --[[ Line: 32 | Recovered 1 call inlined by the compiler ]]
	return Scale3 * Vector3.new(Scale * SizeRatio.X, Scale1 * SizeRatio.Y, Scale2 * SizeRatio.Z)
end

local function growExtentsToIncludePoint(Vector, Vector1, Vector2)
	return Vector3.new(math.min(Vector2.X, Vector.X), math.min(Vector2.Y, Vector.Y), (math.min(Vector2.Z, Vector.Z))), (Vector3.new(math.max(Vector2.X, Vector1.X), math.max(Vector2.Y, Vector1.Y), (math.max(Vector2.Z, Vector1.Z))))
end

local function growExtentsToInclude(p1, p2, Handle, Scale, p3, p4: number)
	-- upvalues: growExtentsToIncludePoint (copy), makeRotatedCorner (copy)
	local SizeRatio = Handle.Size / 2
	
	for i = -1, 1, 2 do
		for i1 = -1, 1, 2 do
			for i2 = -1, 1, 2 do
				local RotatedCorner = makeRotatedCorner(i, i1, i2, SizeRatio, Handle.CFrame)
				
				if p3 and p4 then
					local ScaledInverted = p3:Inverse() * RotatedCorner
					RotatedCorner = p3 * Vector3.new(ScaledInverted.X, math.max(p4, ScaledInverted.Y), ScaledInverted.Z)
				end
				p1, p10 = growExtentsToIncludePoint(p1, p2, Scale * RotatedCorner)
			end
		end
	end
	return p1, p2
end

local function initExtents()
	return Vector3.new(1e999, 1e999, 1e999), Vector3.new(-1e999, -1e999, -1e999)
end

local function recursiveCalculateExtents(p5, p6, Part, p7, Text: string)
	-- upvalues: growExtentsToInclude (copy), recursiveCalculateExtents (copy)
	if not Text then
		Text = ""
	end
	assert(Text, "indent is non-nil. Silence type checker.")
	local Text1 = Text .. "  "
	
	for _, Part1 in pairs(Part:GetChildren()) do
		if Part1:IsA("BasePart") then
			p5, p16 = growExtentsToInclude(p5, p6, Part1, p7)
		end
		p5, p16 = recursiveCalculateExtents(p5, p6, Part1, p7, Text1)
	end
	return p5, p6
end

return {
	CalculateModelExtents = function(p8, p9)
		-- upvalues: recursiveCalculateExtents (copy)
		local v1, v2 = recursiveCalculateExtents(Vector3.new(1e999, 1e999, 1e999), Vector3.new(-1e999, -1e999, -1e999), p8, p9:Inverse(), "  ")
		
		return v1, v2
	end,
	CalculateHeadExtents = function(Object, p8)
		-- upvalues: growExtentsToInclude (copy), getHeadAttachments (copy)
		local v1: vector = Vector3.new(1e999, 1e999, 1e999)
		local v2: vector = Vector3.new(-1e999, -1e999, -1e999)
		local Head = Object:FindFirstChild("Head")
		
		if not Head then
			return v1, v2
		end
		local Inverted = p8:Inverse()
		local v3 = -Head.Size.Y / 2
		local GrowExtentsToIncludeResult, GrowExtentsToIncludeResult2 = growExtentsToInclude(v1, v2, Head, Inverted)
		local HeadAttachments = getHeadAttachments(Object)
		
		for _, Accoutrement in pairs(Object:GetChildren()) do
			if Accoutrement:IsA("Accoutrement") then
				local Handle = Accoutrement:FindFirstChild("Handle")
				
				if Handle then
					local Attachment = Handle:FindFirstChildWhichIsA("Attachment")
					
					if not Attachment or HeadAttachments[Attachment.Name] then
						GrowExtentsToIncludeResult, GrowExtentsToIncludeResult2 = growExtentsToInclude(GrowExtentsToIncludeResult, GrowExtentsToIncludeResult2, Handle, Inverted, Head.CFrame, v3)
					end
				end
			end
		end
		return GrowExtentsToIncludeResult, GrowExtentsToIncludeResult2
	end,
	CalculateBodyPartsExtents = function(p9, List)
		-- upvalues: growExtentsToInclude (copy)
		local v4: vector = Vector3.new(1e999, 1e999, 1e999)
		local v5: vector = Vector3.new(-1e999, -1e999, -1e999)
		local Inverted = p9:Inverse()
		
		for _, Value in pairs(List) do
			v4, v25 = growExtentsToInclude(v4, v5, Value, Inverted, p9)
		end
		return v4, v5
	end,
	AllocateDebugExtentParts = function()
		local Parts = {}
		
		for i = 1, 8 do
			local Part = Instance.new("Part")
			Part.Parent = workspace
			Part.Name = "DebugExtentPart" .. tostring(i)
			Part.Shape = Enum.PartType.Ball
			Part.Size = Vector3.new(0.25, 0.25, 0.25)
			Part.Anchored = true
			Part.CanCollide = false
			Parts[#Parts + 1] = Part
		end
		return Parts
	end,
	PositionDebugExtentParts = function(p10, Vector, Vector1, Scale)
		for i = 0, 1 do
			for i1 = 0, 1 do
				for i2 = 0, 1 do
					p10[i + i1 * 2 + i2 * 4 + 1].Position = Scale * Vector3.new(i == 0 and Vector.X or Vector1.X, i1 == 0 and Vector.Y or Vector1.Y, i2 == 0 and Vector.Z or Vector1.Z)
				end
			end
		end
	end
}