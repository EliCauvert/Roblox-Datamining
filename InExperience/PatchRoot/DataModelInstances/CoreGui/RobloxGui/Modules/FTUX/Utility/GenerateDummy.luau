-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local NewInstances = {}
local T = {}
local ModelInfo = {
	ID = 0,
	Type = "Model",
	Properties = { Name = "Safety Bubble Dummy", PrimaryPart = "_R:1_" },
	Children = {
		{
			ID = 1,
			Type = "Part",
			Properties = {
				Transparency = 0.5,
				Name = "HumanoidRootPart",
				Size = Vector3.new(2, 2, 1),
				Anchored = true,
				BottomSurface = Enum.SurfaceType.Smooth,
				TopSurface = Enum.SurfaceType.Smooth
			},
			Children = {
				{
					ID = 2,
					Type = "Motor6D",
					Properties = {
						Part1 = "_R:3_",
						Name = "Root Hip",
						Part0 = "_R:1_",
						MaxVelocity = 0.10000000149011612,
						C1 = CFrame.new(0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 1, -0),
						C0 = CFrame.new(0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 1, -0)
					},
					Children = {}
				}
			}
		},
		{
			ID = 3,
			Type = "Part",
			Properties = {
				Size = Vector3.new(2, 2, 1),
				Name = "Torso",
				BottomSurface = Enum.SurfaceType.Smooth,
				TopSurface = Enum.SurfaceType.Smooth
			},
			Children = {
				{
					ID = 4,
					Type = "Motor6D",
					Properties = {
						Part1 = "_R:9_",
						Name = "Left Hip",
						Part0 = "_R:3_",
						MaxVelocity = 0.10000000149011612,
						C1 = CFrame.new(-0.5, 1, 0, -4.371138828673793e-08, 0, -1, 0, 0.9999999403953552, 0, 1, 0, -4.371138828673793e-08),
						C0 = CFrame.new(-1, -1, 0, -4.371138828673793e-08, 0, -1, 0, 0.9999999403953552, 0, 1, 0, -4.371138828673793e-08)
					},
					Children = {}
				},
				{
					ID = 5,
					Type = "Motor6D",
					Properties = {
						Part1 = "_R:10_",
						Name = "Right Hip",
						Part0 = "_R:3_",
						MaxVelocity = 0.10000000149011612,
						C1 = CFrame.new(0.5, 1, 0, -4.371138828673793e-08, 0, 1, 0, 0.9999999403953552, 0, -1, 0, -4.371138828673793e-08),
						C0 = CFrame.new(1, -1, 0, -4.371138828673793e-08, 0, 1, -0, 0.9999999403953552, 0, -1, 0, -4.371138828673793e-08)
					},
					Children = {}
				},
				{
					ID = 6,
					Type = "Motor6D",
					Properties = {
						Part1 = "_R:11_",
						Name = "Left Shoulder",
						Part0 = "_R:3_",
						MaxVelocity = 0.10000000149011612,
						C1 = CFrame.new(0.5, 0.5, 0, -4.371138828673793e-08, 0, -1, 0, 0.9999999403953552, 0, 1, 0, -4.371138828673793e-08),
						C0 = CFrame.new(-1, 0.5, 0, -4.371138828673793e-08, 0, -1, 0, 0.9999999403953552, 0, 1, 0, -4.371138828673793e-08)
					},
					Children = {}
				},
				{
					ID = 7,
					Type = "Motor6D",
					Properties = {
						Part1 = "_R:12_",
						Name = "Right Shoulder",
						Part0 = "_R:3_",
						MaxVelocity = 0.10000000149011612,
						C1 = CFrame.new(-0.5, 0.5, 0, -4.371138828673793e-08, 0, 1, 0, 0.9999999403953552, 0, -1, 0, -4.371138828673793e-08),
						C0 = CFrame.new(1, 0.5, 0, -4.371138828673793e-08, 0, 1, -0, 0.9999999403953552, 0, -1, 0, -4.371138828673793e-08)
					},
					Children = {}
				},
				{
					ID = 8,
					Type = "Motor6D",
					Properties = {
						Part1 = "_R:13_",
						Name = "Neck",
						Part0 = "_R:3_",
						MaxVelocity = 0.10000000149011612,
						C1 = CFrame.new(0, -0.5, 0, -1, 0, 0, 0, 0, 1, 0, 1, -0),
						C0 = CFrame.new(0, 1, 0, -1, 0, 0, 0, 0, 1, 0, 1, -0)
					},
					Children = {}
				}
			}
		},
		{
			ID = 9,
			Type = "Part",
			Properties = {
				Size = Vector3.new(1, 2, 1),
				Name = "Left Leg",
				CanCollide = false,
				Position = Vector3.new(-0.5, -1.9999998807907104, 0),
				BottomSurface = Enum.SurfaceType.Smooth,
				CFrame = CFrame.new(-0.5, -1.9999998807907104, 0, 1, 0, 0, 0, 0.9999998807907104, 0, 0, 0, 1),
				TopSurface = Enum.SurfaceType.Smooth
			},
			Children = {}
		},
		{
			ID = 10,
			Type = "Part",
			Properties = {
				Size = Vector3.new(1, 2, 1),
				Name = "Right Leg",
				CanCollide = false,
				Position = Vector3.new(0.5, -1.9999998807907104, 0),
				BottomSurface = Enum.SurfaceType.Smooth,
				CFrame = CFrame.new(0.5, -1.9999998807907104, 0, 1, 0, 0, 0, 0.9999998807907104, 0, 0, 0, 1),
				TopSurface = Enum.SurfaceType.Smooth
			},
			Children = {}
		},
		{
			ID = 11,
			Type = "Part",
			Properties = {
				Size = Vector3.new(1, 2, 1),
				Name = "Left Arm",
				CanCollide = false,
				Position = Vector3.new(-1.5, 5.960464477539063e-08, 0),
				BottomSurface = Enum.SurfaceType.Smooth,
				CFrame = CFrame.new(-1.5, 5.960464477539063e-08, 0, 1, 0, 0, 0, 0.9999998807907104, 0, 0, 0, 1),
				TopSurface = Enum.SurfaceType.Smooth
			},
			Children = {}
		},
		{
			ID = 12,
			Type = "Part",
			Properties = {
				Size = Vector3.new(1, 2, 1),
				Name = "Right Arm",
				CanCollide = false,
				Position = Vector3.new(1.5, 5.960464477539063e-08, 0),
				BottomSurface = Enum.SurfaceType.Smooth,
				CFrame = CFrame.new(1.5, 5.960464477539063e-08, 0, 1, 0, 0, 0, 0.9999998807907104, 0, 0, 0, 1),
				TopSurface = Enum.SurfaceType.Smooth
			},
			Children = {}
		},
		{
			ID = 13,
			Type = "Part",
			Properties = {
				Name = "Head",
				Position = Vector3.new(0, 1.5, 0),
				Size = Vector3.new(2, 1, 1),
				CFrame = CFrame.new(0, 1.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
				BottomSurface = Enum.SurfaceType.Smooth,
				TopSurface = Enum.SurfaceType.Smooth
			},
			Children = {
				{
					ID = 14,
					Type = "Decal",
					Properties = { Name = "Face", Texture = "rbxasset://textures/face.png" },
					Children = {}
				},
				{
					ID = 15,
					Type = "SpecialMesh",
					Properties = { Scale = Vector3.new(1.25, 1.25, 1.25) },
					Children = {}
				}
			}
		},
		{
			ID = 16,
			Type = "Humanoid",
			Properties = {},
			Children = {}
		}
	}
}

local function Scan(ModelInfo, Parent, p1, p2)
	-- upvalues: T (copy), NewInstances (copy), Scan (copy)
	local NewInstance = Instance.new(ModelInfo.Type)
	
	if ModelInfo.ID then
		local Entry = T[ModelInfo.ID]
		
		if Entry then
			Entry[1][Entry[2]] = NewInstance
			T[ModelInfo.ID] = nil
		else
			NewInstances[ModelInfo.ID] = NewInstance
		end
	end
	for i, Property in pairs(ModelInfo.Properties) do
		if type(Property) == "string" then
			local Number: number? = tonumber(Property:match("^_R:(%w+)_$"))
			
			if Number then
				if NewInstances[Number] then
					Property = NewInstances[Number]
				else
					T[Number] = { NewInstance, i }
					Property = nil
				end
			end
		end
		NewInstance[i] = Property
	end
	for _, Child in pairs(ModelInfo.Children) do
		Scan(Child, NewInstance, p1, p2)
	end
	NewInstance.Parent = Parent
	
	if NewInstance:IsA("Part") then
		NewInstance.Position += p1
		NewInstance.Orientation += p2
		NewInstance.Anchored = true
	end
	return NewInstance
end

return function(p3, p4)
	-- upvalues: Scan (copy), ModelInfo (copy)
	return (Scan(ModelInfo, nil, p3, p4))
end