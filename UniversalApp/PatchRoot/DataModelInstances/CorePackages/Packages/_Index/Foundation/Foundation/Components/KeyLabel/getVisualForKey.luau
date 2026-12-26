-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local UserInputService = require(script:FindFirstAncestor("Foundation").Utility.Wrappers).Services.UserInputService
local T = {}

return function(Key)
	-- upvalues: T (copy), UserInputService (copy)
	if T[Key] then
		return T[Key]
	end
	local ImageForKeyCode = UserInputService:GetImageForKeyCode(Key)
	
	if ImageForKeyCode and ImageForKeyCode ~= "" then
		return {
			keyVisualType = "Image",
			size = UDim2.fromScale(0.7, 0.7),
			key = ImageForKeyCode
		}
	else
		local Data = {
			keyVisualType = "String",
			size = UDim2.fromScale(0.8, 0.8),
			key = UserInputService:GetStringForKeyCode(Key) or ""
		}
		T[Key] = Data
		
		return Data
	end
end