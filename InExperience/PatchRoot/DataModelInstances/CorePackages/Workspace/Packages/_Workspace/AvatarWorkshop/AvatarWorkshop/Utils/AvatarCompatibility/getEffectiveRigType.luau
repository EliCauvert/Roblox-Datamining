-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script:FindFirstAncestor("AvatarWorkshop").Utils.ExperienceAvatarSettings.ExperienceAvatarSettingsTypes)
local Map = {
	[Enum.GameAvatarType.R6] = Enum.HumanoidRigType.R6,
	[Enum.GameAvatarType.R15] = Enum.HumanoidRigType.R15
}

return function(p1, p2)
	-- upvalues: Map (copy)
	return (if p2.avatarType then Map[p2.avatarType] else nil) or p1
end