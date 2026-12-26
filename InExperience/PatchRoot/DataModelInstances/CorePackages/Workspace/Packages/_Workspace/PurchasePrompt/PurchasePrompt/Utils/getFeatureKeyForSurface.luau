-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local ProductPurchaseSurface = require(PurchasePrompt.Parent.PurchasePromptLite).Enums.ProductPurchaseSurface
local FFlagEnforceRobloxShopForAllSurfacesModule = require(PurchasePrompt.Flags.FFlagEnforceRobloxShopForAllSurfaces)
local List = {
	ProductPurchaseSurface.InExperienceShopHome,
	ProductPurchaseSurface.InExperienceShopSearch,
	ProductPurchaseSurface.InExperienceShopDetails
}

return function(Value): string
	-- upvalues: FFlagEnforceRobloxShopForAllSurfacesModule (copy), List (copy)
	return if FFlagEnforceRobloxShopForAllSurfacesModule then "ROBLOX_SHOP" elseif Value == nil or table.find(List, Value) == nil then "DEVELOPER_SHOP" else "ROBLOX_SHOP"
end