-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ItemTypeEnum = require(script:FindFirstAncestor("AvatarExperienceCommon").Parent.AvatarExperienceModel).Enums.ItemTypeEnum

return function(p1, p2, Asset)
	-- upvalues: ItemTypeEnum (copy)
	return if Asset == ItemTypeEnum.Asset then p1.AssetInfos[p2] elseif Asset == ItemTypeEnum.Bundle then p1.BundleInfos[p2] else nil
end