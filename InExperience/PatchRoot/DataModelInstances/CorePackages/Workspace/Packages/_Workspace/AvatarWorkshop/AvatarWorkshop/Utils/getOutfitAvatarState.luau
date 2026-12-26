-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local _ = require(AvatarWorkshop.Parent.DataHydration.AvatarInventory)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local CreateAvatarStateFromOutfitDetailModule = require(AvatarWorkshop.Utils.createAvatarStateFromOutfitDetail)
local T = {}

return function(Key, OutfitDetail)
	-- upvalues: T (copy), CreateAvatarStateFromOutfitDetailModule (copy)
	local Entry = T[Key]
	
	if Entry and Entry.outfitDetail == OutfitDetail then
		return Entry.avatarState
	else
		local Frozen = table.freeze(CreateAvatarStateFromOutfitDetailModule(OutfitDetail))
		T[Key] = { outfitDetail = OutfitDetail, avatarState = Frozen }
		
		return Frozen
	end
end