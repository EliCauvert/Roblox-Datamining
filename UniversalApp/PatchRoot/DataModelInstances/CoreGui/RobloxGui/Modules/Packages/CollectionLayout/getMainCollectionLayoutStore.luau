local CreateMainCollectionLayoutStoreModule = require(script.Parent.createMainCollectionLayoutStore)
local CollectionLayoutMainCollectionLayoutStore = require(script:FindFirstAncestor("CollectionLayout").Parent.Host.hostScoped)("CollectionLayout.mainCollectionLayoutStore", function(_)
	-- upvalues: CreateMainCollectionLayoutStoreModule (copy)
	local MainCollectionLayoutStoreModule = CreateMainCollectionLayoutStoreModule()
	
	return {
		store = MainCollectionLayoutStoreModule,
		dispose = function()
			-- upvalues: MainCollectionLayoutStoreModule (copy)
			MainCollectionLayoutStoreModule.setContentRegionWidthSource(nil)
		end
	}
end)

return function()
	-- upvalues: CollectionLayoutMainCollectionLayoutStore (copy)
	return CollectionLayoutMainCollectionLayoutStore.get().store
end