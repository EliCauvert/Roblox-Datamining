return function(): boolean
	local LastInputType = game:GetService("UserInputService"):GetLastInputType()
	
	return LastInputType.Name:match("^Gamepad%d") ~= nil or LastInputType == Enum.UserInputType.Keyboard
end