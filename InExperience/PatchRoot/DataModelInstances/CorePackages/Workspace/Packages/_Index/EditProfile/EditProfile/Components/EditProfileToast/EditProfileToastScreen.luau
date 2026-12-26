-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("EditProfile").Parent.React)
local EditProfileToastModule = require(script.Parent.EditProfileToast)

return function(p1)
	-- upvalues: ReactModule (copy), EditProfileToastModule (copy)
	return ReactModule.createElement(EditProfileToastModule, { text = p1.navigation.getParam("text", "") })
end