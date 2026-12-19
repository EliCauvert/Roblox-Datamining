return function(): string
	return if game:GetService("VRService").VREnabled then "VR" else tostring(game:GetService("UserInputService"):GetPlatform())
end