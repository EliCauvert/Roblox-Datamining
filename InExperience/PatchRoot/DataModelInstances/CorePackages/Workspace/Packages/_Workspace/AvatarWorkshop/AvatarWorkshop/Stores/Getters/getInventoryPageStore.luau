-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local CreateInventoryPageStoreModule = require(AvatarWorkshop.Stores.Creators.createInventoryPageStore)
local _ = require(AvatarWorkshop.Constants.InventoryPagesData)
local T = {}

return function(Key)
	-- upvalues: T (copy), CreateInventoryPageStoreModule (copy)
	if T[Key] then
		return T[Key]
	else
		T[Key] = CreateInventoryPageStoreModule(Key)
		
		return T[Key]
	end
end