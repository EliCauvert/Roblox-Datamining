-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Parent)
	local KeyLight = Instance.new("Part")
	KeyLight.Name = "KeyLight"
	KeyLight.Anchored = true
	KeyLight.Transparency = 1
	KeyLight.CanCollide = false
	KeyLight.Size = Vector3.new(1, 1, 1)
	KeyLight.Position = Vector3.new(-4, 8, 6)
	KeyLight.Parent = Parent
	local PointLight = Instance.new("PointLight")
	PointLight.Brightness = 0.7
	PointLight.Range = 16
	PointLight.Color = Color3.fromRGB(255, 244, 220)
	PointLight.Parent = KeyLight
end