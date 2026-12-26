-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local _ = require(BulkPurchaseApp.Store.Types)
local _ = require(script.Parent.Parent.BulkPurchaseRequestOwnedItem)
local GetThumbnailUrlModule = require(BulkPurchaseApp.Utils.getThumbnailUrl)

return function(p1)
	-- upvalues: GetThumbnailUrlModule (copy)
	return {
		id = p1.id,
		name = p1.name,
		image = GetThumbnailUrlModule(p1.id, p1.type),
		ownedCount = p1.ownedCount
	}
end