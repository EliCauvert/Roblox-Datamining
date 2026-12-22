local Parent = script:FindFirstAncestor("CollectionLayout").Parent
local CollectionItemSizeModule = require(Parent.CollectionLayout.CollectionItemSize)
local SignalsReactModule = require(Parent.SignalsReact)

return function(p1, p2)
	-- upvalues: CollectionItemSizeModule (copy), SignalsReactModule (copy)
	return SignalsReactModule.useSignalState(p2.getItemsPerRow[p1 or CollectionItemSizeModule.Small])
end