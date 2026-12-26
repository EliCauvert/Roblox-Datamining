-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return {
	isActivationInput = function(Input): boolean
		return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
	end,
	isPointerInput = function(Input): boolean
		return Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch
	end,
	isTouchInput = function(Input): boolean
		return Input.UserInputType == Enum.UserInputType.Touch
	end
}