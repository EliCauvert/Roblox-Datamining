-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local DataHydrationModule = require(AvatarWorkshop.Parent.DataHydration)
local AvatarCompatibilityStateModule = require(AvatarWorkshop.Enums.AvatarCompatibilityState)
local ExperienceAvatarSupportTypeModule = require(AvatarWorkshop.Enums.ExperienceAvatarSupportType)
local GetEffectiveRigTypeModule = require(script.Parent.getEffectiveRigType)
local _ = require(AvatarWorkshop.Utils.ExperienceAvatarSettings.ExperienceAvatarSettingsTypes)
local DataStatus = DataHydrationModule.DataStatus

return function(Ready, p1, p2, HumanoidRigType)
	-- upvalues: DataStatus (copy), ExperienceAvatarSupportTypeModule (copy), AvatarCompatibilityStateModule (copy), GetEffectiveRigTypeModule (copy)
	return if Ready == DataStatus.Ready and p1 ~= nil then if p1.supportType == ExperienceAvatarSupportTypeModule.NoSupport then AvatarCompatibilityStateModule.PresetAvatars elseif GetEffectiveRigTypeModule(p1.forcedRigType, p2) == Enum.HumanoidRigType.R6 and HumanoidRigType ~= Enum.HumanoidRigType.R6 or next(p2.assetOverrides) ~= nil then AvatarCompatibilityStateModule.Modified elseif p1.supportType == ExperienceAvatarSupportTypeModule.UnknownSupport then AvatarCompatibilityStateModule.Unpredictable else AvatarCompatibilityStateModule.FullySupported else nil
end