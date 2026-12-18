local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarCompatibilityStateModule = require(AvatarWorkshop.Enums.AvatarCompatibilityState)
local ExperienceAvatarSupportTypeModule = require(AvatarWorkshop.Enums.ExperienceAvatarSupportType)
local FFlagAvatarWorkshopForcedR15DisclaimerModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopForcedR15Disclaimer)
local GetEffectiveRigTypeModule = require(script.Parent.getEffectiveRigType)
local _ = require(AvatarWorkshop.Utils.ExperienceAvatarSettings.ExperienceAvatarSettingsTypes)
local DataStatus = require(AvatarWorkshop.Parent.DataHydration).DataStatus

return function(Ready, p1, p2, HumanoidRigType)
	-- upvalues: DataStatus (copy), ExperienceAvatarSupportTypeModule (copy), AvatarCompatibilityStateModule (copy), GetEffectiveRigTypeModule (copy), FFlagAvatarWorkshopForcedR15DisclaimerModule (copy)
	if Ready ~= DataStatus.Ready or p1 == nil then
		return nil
	elseif p1.supportType == ExperienceAvatarSupportTypeModule.NoSupport then
		return AvatarCompatibilityStateModule.PresetAvatars
	elseif GetEffectiveRigTypeModule(p1.forcedRigType, p2) == Enum.HumanoidRigType.R6 and HumanoidRigType ~= Enum.HumanoidRigType.R6 or next(p2.assetOverrides) ~= nil then
		return AvatarCompatibilityStateModule.Modified
	else
		return if FFlagAvatarWorkshopForcedR15DisclaimerModule and GetEffectiveRigTypeModule(p1.forcedRigType, p2) == Enum.HumanoidRigType.R15 and HumanoidRigType == Enum.HumanoidRigType.R6 then AvatarCompatibilityStateModule.Modified elseif p1.supportType == ExperienceAvatarSupportTypeModule.UnknownSupport then AvatarCompatibilityStateModule.Unpredictable else AvatarCompatibilityStateModule.FullySupported
	end
end