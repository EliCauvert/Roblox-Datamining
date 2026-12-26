-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local RoduxModule = require(game:GetService("CorePackages").Packages.Rodux)
local Parent = script.Parent.Parent
local SetItemBeingPurchasedModule = require(Parent.Actions.SetItemBeingPurchased)
local FFlagAXIaBSinglePurchaseUnifiedEventsModule = require(Parent.Flags.FFlagAXIaBSinglePurchaseUnifiedEvents)

return RoduxModule.createReducer({ itemType = nil, itemId = nil, resalePrice = nil }, {
	[SetItemBeingPurchasedModule.name] = function(_, p1)
		-- upvalues: FFlagAXIaBSinglePurchaseUnifiedEventsModule (copy)
		return {
			itemType = p1.itemType,
			itemId = p1.itemId,
			resalePrice = if FFlagAXIaBSinglePurchaseUnifiedEventsModule then p1.resalePrice else nil
		}
	end
})