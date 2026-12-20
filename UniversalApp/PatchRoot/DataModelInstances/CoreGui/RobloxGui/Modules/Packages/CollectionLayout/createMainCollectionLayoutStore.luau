local Parent = script:FindFirstAncestor("CollectionLayout").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local CreateCollectionLayoutStoreModule = require(script.Parent.createCollectionLayoutStore)

return function()
	-- upvalues: GetRuntimeHostFunction (copy), SignalsModule (copy), CreateCollectionLayoutStoreModule (copy)
	local DisplayStore = GetRuntimeHostFunction().getDisplayStore()
	local Signal, Signal2 = SignalsModule.createSignal({ source = nil })
	local Computed = SignalsModule.createComputed(function(p1)
		-- upvalues: Signal (copy)
		local SourceFunction = Signal(p1).source
		
		return if SourceFunction then SourceFunction(p1) else nil
	end)
	local Computed1 = SignalsModule.createComputed(function(p1): boolean
		-- upvalues: Computed (copy)
		local ComputedResult: number = Computed(p1)
		
		return ComputedResult ~= nil and ComputedResult > 0
	end)
	local CollectionLayoutStoreModule = CreateCollectionLayoutStoreModule((SignalsModule.createComputed(function(p1)
		-- upvalues: Computed (copy), DisplayStore (copy)
		local ComputedResult = Computed(p1)
		
		return if ComputedResult then ComputedResult else DisplayStore.getViewportSize(p1).X
	end)))
	
	return {
		getContainerWidth = CollectionLayoutStoreModule.getContainerWidth,
		getDesignSpaceContainerWidth = CollectionLayoutStoreModule.getDesignSpaceContainerWidth,
		getItemsPerRow = CollectionLayoutStoreModule.getItemsPerRow,
		getItemCountsForAllCategories = CollectionLayoutStoreModule.getItemCountsForAllCategories,
		getIsContainerMeasured = Computed1,
		setContentRegionWidthSource = function(Source)
			-- upvalues: Signal2 (copy)
			Signal2({ source = Source })
		end
	}
end