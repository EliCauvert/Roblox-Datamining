-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local DisplayModule = require(Parent.Display)
local SignalsModule = require(Parent.Signals)
local _ = require(CollectionViews.CollectionViewTypes)
local CreateCollectionLayoutStoreModule = require(script.Parent.createCollectionLayoutStore)
local FFlagEnableHomePageSduiPrefetch = require(Parent.SharedFlags).FFlagEnableHomePageSduiPrefetch

return function()
	-- upvalues: DisplayModule (copy), SignalsModule (copy), FFlagEnableHomePageSduiPrefetch (copy), CreateCollectionLayoutStoreModule (copy)
	local DisplayStore = DisplayModule.GetDisplayStore(false)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Computed = SignalsModule.createComputed(function(p1)
		-- upvalues: Signal (copy), DisplayStore (copy)
		local SignalResult = Signal(p1)
		
		return if SignalResult then SignalResult else DisplayStore.getViewportSize(p1).X
	end)
	local Computed1 = if FFlagEnableHomePageSduiPrefetch then SignalsModule.createComputed(function(p1): boolean
		-- upvalues: Signal (copy)
		local SignalResult: number = Signal(p1)
		
		return SignalResult ~= nil and SignalResult > 0
	end) else nil
	local CollectionLayoutStoreModule = CreateCollectionLayoutStoreModule(Computed)
	
	return {
		getContainerWidth = CollectionLayoutStoreModule.getContainerWidth,
		getDesignSpaceContainerWidth = CollectionLayoutStoreModule.getDesignSpaceContainerWidth,
		getItemsPerRow = CollectionLayoutStoreModule.getItemsPerRow,
		getNumItemsForAllCategories = CollectionLayoutStoreModule.getNumItemsForAllCategories,
		getIsContainerMeasured = Computed1,
		setDefaultContentRegionWidth = Signal2
	}
end