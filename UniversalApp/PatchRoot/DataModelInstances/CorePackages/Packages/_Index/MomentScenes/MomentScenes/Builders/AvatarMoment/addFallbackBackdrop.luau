-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(Parent)
	local Floor = Instance.new("Part")
	Floor.Name = "Floor"
	Floor.Anchored = true
	Floor.Size = Vector3.new(40, 1, 40)
	Floor.Position = Vector3.new(0, -0.5, 0)
	Floor.Color = Color3.fromRGB(40, 40, 48)
	Floor.Material = Enum.Material.SmoothPlastic
	Floor.Parent = Parent
	local SkyDome = Instance.new("Part")
	SkyDome.Name = "SkyDome"
	SkyDome.Anchored = true
	SkyDome.Shape = Enum.PartType.Ball
	SkyDome.Size = Vector3.new(80, 80, 80)
	SkyDome.Position = Vector3.new(0, 10, 0)
	SkyDome.Color = Color3.fromRGB(18, 22, 40)
	SkyDome.Material = Enum.Material.SmoothPlastic
	SkyDome.CastShadow = false
	local Mesh = Instance.new("SpecialMesh")
	Mesh.MeshType = Enum.MeshType.Sphere
	Mesh.Scale = Vector3.new(-1, -1, -1)
	Mesh.Parent = SkyDome
	SkyDome.Parent = Parent
end