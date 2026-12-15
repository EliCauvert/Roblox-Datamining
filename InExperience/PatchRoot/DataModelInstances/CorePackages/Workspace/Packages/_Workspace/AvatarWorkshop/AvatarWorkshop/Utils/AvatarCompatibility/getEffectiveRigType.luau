local _ = require(script:FindFirstAncestor("AvatarWorkshop").Utils.ExperienceAvatarSettings.ExperienceAvatarSettingsTypes)
local config = {
	[Enum.GameAvatarType.R6] = Enum.HumanoidRigType.R6,
	[Enum.GameAvatarType.R15] = Enum.HumanoidRigType.R15
}

return function(p1, p2)
	-- upvalues: config (copy)
	return (if p2.avatarType then config[p2.avatarType] else nil) or p1
end