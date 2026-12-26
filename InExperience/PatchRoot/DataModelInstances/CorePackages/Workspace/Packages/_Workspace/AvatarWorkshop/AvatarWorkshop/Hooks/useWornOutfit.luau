-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local _ = require(Parent.DataHydration.AvatarInventory)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagAXAvatarWorkshopPinningModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local GetWornOutfitStoreModule = require(AvatarWorkshop.Stores.Getters.getWornOutfitStore)
local UseSignalStateFunction = SignalsReactModule.useSignalState

return function(p1)
	-- upvalues: UseSignalStateFunction (copy), GetWornOutfitStoreModule (copy), FFlagAXAvatarWorkshopPinningModule (copy)
	local UseSignalStateResult = UseSignalStateFunction(GetWornOutfitStoreModule)
	local UseSignalStateResult1 = UseSignalStateFunction(UseSignalStateResult.getWornOutfit)
	local UseSignalStateResult2 = if FFlagAXAvatarWorkshopPinningModule then UseSignalStateFunction(UseSignalStateResult.getWornOutfits) else nil
	
	if FFlagAXAvatarWorkshopPinningModule and p1 and UseSignalStateResult2 then
		for _, Value in UseSignalStateResult2 do
			if tostring(Value.itemId) == p1 then
				return Value
			end
		end
	end
	return UseSignalStateResult1
end