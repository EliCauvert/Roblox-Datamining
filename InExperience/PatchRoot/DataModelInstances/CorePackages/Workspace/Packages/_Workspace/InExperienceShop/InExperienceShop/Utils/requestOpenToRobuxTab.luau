-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local GetInExperienceShopStoreModule = require(InExperienceShop.Stores.getInExperienceShopStore)
local IsSideSheetEnabledModule = require(Parent.InExperienceSideSheetUtils.isSideSheetEnabled)

return function()
	-- upvalues: IsSideSheetEnabledModule (copy), GetInExperienceShopStoreModule (copy)
	if IsSideSheetEnabledModule then
		GetInExperienceShopStoreModule(false).setShouldOpenToRobuxTab(true)
	end
end