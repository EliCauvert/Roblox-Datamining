-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")

if not RobloxGui:FindFirstChild("Sounds") then
	local Sounds = Instance.new("Folder")
	Sounds.Name = "Sounds"
	Sounds.Parent = RobloxGui
end