-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local MakeActionCreatorFunction = require(game:GetService("CorePackages").Packages.Rodux).makeActionCreator
local FFlagAXIaBSinglePurchaseUnifiedEventsModule = require(script.Parent.Parent.Flags.FFlagAXIaBSinglePurchaseUnifiedEvents)

return MakeActionCreatorFunction(script.Name, function(ItemId, ItemType, p1)
	-- upvalues: FFlagAXIaBSinglePurchaseUnifiedEventsModule (copy)
	return {
		itemId = ItemId,
		itemType = ItemType,
		resalePrice = if FFlagAXIaBSinglePurchaseUnifiedEventsModule then p1 else nil
	}
end)