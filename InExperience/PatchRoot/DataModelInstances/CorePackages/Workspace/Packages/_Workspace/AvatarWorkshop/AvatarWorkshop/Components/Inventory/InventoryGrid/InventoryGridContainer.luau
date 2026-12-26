-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ReactModule = require(AvatarWorkshop.Parent.React)
local _ = require(AvatarWorkshop.Constants.InventoryPagesData)
local UseNavigationModule = require(AvatarWorkshop.Hooks.useNavigation)
local _ = require(script.Parent.InventoryGridTypes)
local InventoryGridViewModule = require(script.Parent.InventoryGridView)
local UseInventoryGridViewModelModule = require(script.Parent.useInventoryGridViewModel)

return function(_)
	-- upvalues: UseNavigationModule (copy), UseInventoryGridViewModelModule (copy), ReactModule (copy), InventoryGridViewModule (copy)
	local UseInventoryGridViewModelModuleResult = UseInventoryGridViewModelModule({ pageData = UseNavigationModule().getParam("pageData") })
	
	return ReactModule.createElement(InventoryGridViewModule, UseInventoryGridViewModelModuleResult)
end