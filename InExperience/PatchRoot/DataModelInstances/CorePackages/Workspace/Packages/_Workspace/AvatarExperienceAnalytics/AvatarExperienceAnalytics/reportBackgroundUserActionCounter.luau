-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AvatarExperienceCommonModule = require(script:FindFirstAncestor("AvatarExperienceAnalytics").Parent.AvatarExperienceCommon)
local ConstantsModule = require(script.Parent.Constants)
local SendAXCounterV2Module = require(script.Parent.sendAXCounterV2)
local AvatarBackground = AvatarExperienceCommonModule.Constants.ASSET_TYPE_NAME_TO_ID_STRING.AvatarBackground
local Data = {
	Equip = ConstantsModule.AVATAR_EVENT_COUNTER_NAME.AXEquipBackground,
	Unequip = ConstantsModule.AVATAR_EVENT_COUNTER_NAME.AXUnequipBackground,
	TryOn = ConstantsModule.AVATAR_EVENT_COUNTER_NAME.AXTryOnBackground,
	RemoveTryOn = ConstantsModule.AVATAR_EVENT_COUNTER_NAME.AXRemoveTryOnBackground
}
local Module = {
	report = function(p1)
		-- upvalues: SendAXCounterV2Module (copy), Data (copy)
		SendAXCounterV2Module(Data[p1])
	end
}

function Module.reportIfAvatarBackgroundAsset(p1, p2, AvatarBackground1)
	-- upvalues: AvatarBackground (copy), Module (copy)
	if AvatarBackground and p2 == "Asset" and AvatarBackground1 == AvatarBackground then
		Module.report(p1)
	end
end

return Module