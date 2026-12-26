-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local SignalsReactModule = require(AvatarWorkshop.Parent.SignalsReact)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local _ = require(AvatarWorkshop.Stores.Creators.createOutfitSaverStore)
local GetOutfitSaverStoreModule = require(AvatarWorkshop.Stores.Getters.getOutfitSaverStore)
local UseSignalStateFunction = SignalsReactModule.useSignalState

return function()
	-- upvalues: UseSignalStateFunction (copy), GetOutfitSaverStoreModule (copy)
	local UseSignalStateResult = UseSignalStateFunction(GetOutfitSaverStoreModule)
	
	return {
		saveAvatarAsOutfit = UseSignalStateResult.saveAvatarAsOutfit,
		isSaving = UseSignalStateFunction(UseSignalStateResult.getIsSaving)
	}
end