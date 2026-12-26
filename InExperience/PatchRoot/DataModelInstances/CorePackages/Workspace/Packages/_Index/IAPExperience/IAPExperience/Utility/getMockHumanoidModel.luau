-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function()
	local Model = Instance.new("Model")
	Instance.new("Humanoid").Parent = Model
	local HumanoidRootPart = Instance.new("Part")
	HumanoidRootPart.Name = "HumanoidRootPart"
	HumanoidRootPart.Size = Vector3.new(2, 2, 1)
	HumanoidRootPart.Position = Vector3.new(0, 2, 0)
	HumanoidRootPart.Transparency = 1
	HumanoidRootPart.Parent = Model
	local Head = Instance.new("Part")
	Head.Name = "Head"
	Head.Size = Vector3.new(2, 1, 1)
	Head.Position = Vector3.new(0, 5, 0)
	Head.Shape = Enum.PartType.Ball
	Head.Parent = Model
	local Torso = Instance.new("Part")
	Torso.Name = "Torso"
	Torso.Size = Vector3.new(2, 2, 1)
	Torso.Position = Vector3.new(0, 3.5, 0)
	Torso.Parent = Model
	Model.PrimaryPart = HumanoidRootPart
	
	return Model
end