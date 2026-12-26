-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(): number
	return if game:GetService("UserInputService"):GetPlatform() == Enum.Platform.Android then 5000 else math.huge
end