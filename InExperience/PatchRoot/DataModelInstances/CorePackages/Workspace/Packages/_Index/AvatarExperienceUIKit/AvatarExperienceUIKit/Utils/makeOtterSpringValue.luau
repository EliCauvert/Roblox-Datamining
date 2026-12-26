-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactOtterModule = require(script:FindFirstAncestor("AvatarExperienceUIKit").Parent.ReactOtter)
local GetUserSettingsModule = require(script.Parent.getUserSettings)

return function(p1, p2)
	-- upvalues: GetUserSettingsModule (copy), ReactOtterModule (copy)
	if GetUserSettingsModule().ReducedMotion then
		return ReactOtterModule.instant(p1)
	else
		return ReactOtterModule.spring(p1, p2)
	end
end