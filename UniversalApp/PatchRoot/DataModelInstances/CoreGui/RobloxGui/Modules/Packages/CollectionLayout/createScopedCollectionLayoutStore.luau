local SignalsModule = require(script:FindFirstAncestor("CollectionLayout").Parent.Signals)
local CreateCollectionLayoutStoreModule = require(script.Parent.createCollectionLayoutStore)

return function(p1, Callback)
	-- upvalues: SignalsModule (copy), CreateCollectionLayoutStoreModule (copy)
	local v1 = 0
	local CollectionLayoutStoreModule = CreateCollectionLayoutStoreModule(SignalsModule.createComputed(function(p2): number
		-- upvalues: Callback (copy), v1 (ref)
		local CallbackResult: number = Callback(p2)
		
		if CallbackResult > 0 then
			v1 = CallbackResult
		end
		return v1
	end), p1)
	
	return {
		getContainerWidth = CollectionLayoutStoreModule.getContainerWidth,
		getDesignSpaceContainerWidth = CollectionLayoutStoreModule.getDesignSpaceContainerWidth,
		getItemsPerRow = CollectionLayoutStoreModule.getItemsPerRow,
		getItemCountsForAllCategories = CollectionLayoutStoreModule.getItemCountsForAllCategories,
		getIsContainerMeasured = CollectionLayoutStoreModule.getIsContainerMeasured
	}
end