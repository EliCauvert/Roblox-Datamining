return function()
	return if game:GetService("VRService").VREnabled then "VR" else game:GetService("UserInputService"):GetPlatform()
end