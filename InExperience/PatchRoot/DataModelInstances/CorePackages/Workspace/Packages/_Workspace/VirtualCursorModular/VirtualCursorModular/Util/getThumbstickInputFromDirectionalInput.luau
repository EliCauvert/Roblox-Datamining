-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = game:GetService("GuiService")
local _ = require(script.Parent.Parent.Properties)

return function(KeyCode, Y)
	local ZeroVector = Vector2.zero
	
	if KeyCode == Enum.KeyCode.ButtonUp then
		ZeroVector = Vector2.new(0, Y)
		
		return ZeroVector
	end
	if KeyCode == Enum.KeyCode.ButtonDown then
		ZeroVector = Vector2.new(0, -Y)
		
		return ZeroVector
	end
	if KeyCode == Enum.KeyCode.ButtonLeft then
		ZeroVector = Vector2.new(-Y, 0)
		
		return ZeroVector
	end
	if KeyCode == Enum.KeyCode.ButtonRight then
		ZeroVector = Vector2.new(Y, 0)
	end
	return ZeroVector
end