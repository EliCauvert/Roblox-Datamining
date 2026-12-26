-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local UserInputService = game:GetService("UserInputService")

return function(): boolean
	-- upvalues: UserInputService (copy)
	local Platform = UserInputService:GetPlatform()
	
	return Platform == Enum.Platform.Windows or (Platform == Enum.Platform.OSX or Platform == Enum.Platform.UWP)
end