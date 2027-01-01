return function(): number
	return if game:GetService("UserInputService"):GetPlatform() == Enum.Platform.Android then 5000 else 1e999
end