return require(game:GetService("CorePackages").Packages.Rodux).makeActionCreator(script.Name, function(ItemId, ItemType, ResalePrice)
	return {
		itemId = ItemId,
		itemType = ItemType,
		resalePrice = ResalePrice
	}
end)