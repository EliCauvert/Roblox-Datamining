return function(): boolean
	return game:GetService("UserInputService"):GetPlatform() == Enum.Platform.OSX
end