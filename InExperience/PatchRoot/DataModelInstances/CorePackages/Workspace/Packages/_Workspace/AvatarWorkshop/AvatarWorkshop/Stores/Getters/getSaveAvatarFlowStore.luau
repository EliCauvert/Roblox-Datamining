-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local SignalsModule = require(AvatarWorkshop.Parent.Signals)
local CreateSaveAvatarFlowStoreModule = require(AvatarWorkshop.Stores.Creators.createSaveAvatarFlowStore)
local GetWornOutfitStoreModule = require(AvatarWorkshop.Stores.Getters.getWornOutfitStore)
local GetOutfitSaverStoreModule = require(AvatarWorkshop.Stores.Getters.getOutfitSaverStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateSaveAvatarFlowStoreModule (copy), GetOutfitSaverStoreModule (copy), GetWornOutfitStoreModule (copy)
	return CreateSaveAvatarFlowStoreModule({
		outfitSaverStore = GetOutfitSaverStoreModule(false),
		wornOutfitStore = GetWornOutfitStoreModule(false)
	})
end)