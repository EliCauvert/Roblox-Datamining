-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local UserInputService = game:GetService("UserInputService")

return function(Input, p1)
	-- upvalues: UserInputService (copy)
	local p2 = p1 or UserInputService
	
	if Input.KeyCode == Enum.KeyCode.L then
		local IsKeyDown = p2:IsKeyDown(Enum.KeyCode.LeftShift) or p2:IsKeyDown(Enum.KeyCode.RightShift)
		local IsKeyDown1 = p2:IsKeyDown(Enum.KeyCode.LeftMeta) or (p2:IsKeyDown(Enum.KeyCode.RightMeta) or (p2:IsKeyDown(Enum.KeyCode.LeftControl) or p2:IsKeyDown(Enum.KeyCode.RightControl)))
		
		return IsKeyDown and IsKeyDown1
	else
		return false
	end
end