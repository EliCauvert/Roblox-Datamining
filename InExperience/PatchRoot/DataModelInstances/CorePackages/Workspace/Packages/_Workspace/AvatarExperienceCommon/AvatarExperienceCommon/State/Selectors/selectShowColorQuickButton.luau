-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SelectTryOnBodyIdsModule = require(script.Parent.selectTryOnBodyIds)

return function(p1): boolean
	-- upvalues: SelectTryOnBodyIdsModule (copy)
	local LastToggledItem = p1.AvatarExperience.AvatarScene.OutfitTryOn.LastToggledItem
	
	for _, Value in SelectTryOnBodyIdsModule(p1) do
		local BundleInfo = p1.AvatarExperience.Common.BundleInfos[Value]
		
		if BundleInfo and BundleInfo.isRecolorable and LastToggledItem and LastToggledItem.itemId == Value then
			return true
		end
	end
	return false
end