-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GameItemTypeModule = require(script:FindFirstAncestor("ExperienceStoreServerDrivenUi").Utils.GameItemType)

return function(DeveloperProduct): boolean
	-- upvalues: GameItemTypeModule (copy)
	return DeveloperProduct == GameItemTypeModule.GamePass or (DeveloperProduct == GameItemTypeModule.DeveloperProduct or DeveloperProduct == GameItemTypeModule.Subscription)
end