-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local SignalsModule = require(AvatarWorkshop.Parent.Signals)
local InventoryPagesDataModule = require(AvatarWorkshop.Constants.InventoryPagesData)
local ScreensModule = require(AvatarWorkshop.Navigation.Screens)
local CreateOutfitSaverStoreModule = require(AvatarWorkshop.Stores.Creators.createOutfitSaverStore)
local GetInventoryPageStoreModule = require(AvatarWorkshop.Stores.Getters.getInventoryPageStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateOutfitSaverStoreModule (copy), GetInventoryPageStoreModule (copy), InventoryPagesDataModule (copy), ScreensModule (copy)
	return CreateOutfitSaverStoreModule({
		onOutfitCreated = function()
			-- upvalues: GetInventoryPageStoreModule (upval), InventoryPagesDataModule (upval), ScreensModule (upval)
			GetInventoryPageStoreModule(InventoryPagesDataModule[ScreensModule.Inventory.Avatars]).refresh()
		end
	})
end)