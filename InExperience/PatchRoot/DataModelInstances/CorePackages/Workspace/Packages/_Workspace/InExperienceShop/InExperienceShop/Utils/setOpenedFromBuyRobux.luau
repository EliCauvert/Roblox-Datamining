-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local GetInExperienceShopStoreModule = require(script:FindFirstAncestor("InExperienceShop").Stores.getInExperienceShopStore)

return function(p1)
	-- upvalues: GetInExperienceShopStoreModule (copy)
	GetInExperienceShopStoreModule(false).setOpenedFromBuyRobux(p1)
end