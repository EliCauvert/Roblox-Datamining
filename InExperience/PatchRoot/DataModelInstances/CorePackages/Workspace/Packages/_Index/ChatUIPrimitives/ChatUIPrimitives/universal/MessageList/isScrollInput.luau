-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Set = {
	[Enum.UserInputType.MouseWheel] = true,
	[Enum.UserInputType.MouseButton1] = true,
	[Enum.UserInputType.Touch] = true
}
local Set1 = {
	[Enum.UserInputType.Gamepad1] = true,
	[Enum.UserInputType.Gamepad2] = true,
	[Enum.UserInputType.Gamepad3] = true,
	[Enum.UserInputType.Gamepad4] = true,
	[Enum.UserInputType.Gamepad5] = true,
	[Enum.UserInputType.Gamepad6] = true,
	[Enum.UserInputType.Gamepad7] = true,
	[Enum.UserInputType.Gamepad8] = true
}
local Set2 = {
	[Enum.KeyCode.Thumbstick1] = true,
	[Enum.KeyCode.Thumbstick2] = true
}

return function(Input, p1): boolean
	-- upvalues: Set (copy), Set1 (copy), Set2 (copy)
	return if Set[Input.UserInputType] then true elseif Set1[Input.UserInputType] then not p1 or Set2[Input.KeyCode] == true and Input.Position.Magnitude > 0.2 else false
end