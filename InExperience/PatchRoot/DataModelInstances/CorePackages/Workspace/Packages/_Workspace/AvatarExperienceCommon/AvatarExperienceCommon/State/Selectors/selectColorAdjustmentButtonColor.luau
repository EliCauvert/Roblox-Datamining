-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SelectAvatarPreviewColorsModule = require(script.Parent.selectAvatarPreviewColors)

return function(p1)
	-- upvalues: SelectAvatarPreviewColorsModule (copy)
	local SelectAvatarPreviewColorsModuleResult = SelectAvatarPreviewColorsModule(p1)
	
	if SelectAvatarPreviewColorsModuleResult then
		local TorsoColor3 = SelectAvatarPreviewColorsModuleResult.torsoColor3
		
		return SelectAvatarPreviewColorsModuleResult.headColor3 or (TorsoColor3 or Color3.new())
	else
		return Color3.new()
	end
end