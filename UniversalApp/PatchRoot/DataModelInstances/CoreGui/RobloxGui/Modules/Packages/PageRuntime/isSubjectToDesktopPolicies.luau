local config = {
	[Enum.Platform.Windows] = true,
	[Enum.Platform.OSX] = true,
	[Enum.Platform.UWP] = true
}

return function(): boolean
	-- upvalues: config (copy)
	return config[game:GetService("UserInputService"):GetPlatform()] == true
end