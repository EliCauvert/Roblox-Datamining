local UserInputService = game:GetService("UserInputService")

return function(): boolean
	-- upvalues: UserInputService (copy)
	local Platform = UserInputService:GetPlatform()
	
	return Platform == Enum.Platform.Windows or (Platform == Enum.Platform.OSX or Platform == Enum.Platform.UWP)
end