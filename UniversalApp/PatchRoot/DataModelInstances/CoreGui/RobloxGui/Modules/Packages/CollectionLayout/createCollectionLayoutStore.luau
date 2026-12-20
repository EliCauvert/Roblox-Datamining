local Parent = script:FindFirstAncestor("CollectionLayout").Parent
local LayoutValueSetModule = require(Parent.AppComposition.LayoutValueSet)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local CollectionItemSizeModule = require(script.Parent.CollectionItemSize)
local ResolveItemsPerRowModule = require(script.Parent.resolveItemsPerRow)
local list = {
	CollectionItemSizeModule.XSmall,
	CollectionItemSizeModule.Small,
	CollectionItemSizeModule.Medium,
	CollectionItemSizeModule.Large,
	CollectionItemSizeModule.XLarge
}

return function(Callback, p1)
	-- upvalues: GetRuntimeHostFunction (copy), SignalsModule (copy), list (copy), ResolveItemsPerRowModule (copy), LayoutValueSetModule (copy)
	local GetPlatformScaleFunction = GetRuntimeHostFunction().getDisplayStore().getPlatformScale
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: Callback (copy)
		return Callback(p2) > 0
	end)
	local Computed1 = if p1 then SignalsModule.createComputed(function(p2)
		-- upvalues: Callback (copy), p1 (copy)
		local CallbackResult: number = Callback(p2)
		
		return if CallbackResult > 0 then CallbackResult else p1.getContainerWidth(p2)
	end) else Callback
	local Computed2 = SignalsModule.createComputed(function(p2)
		-- upvalues: Computed1 (copy), GetPlatformScaleFunction (copy)
		return Computed1(p2) / GetPlatformScaleFunction(p2)
	end)
	local GetItemsPerRow = {}
	
	for _, value in list do
		GetItemsPerRow[value] = SignalsModule.createComputed(function(p2)
			-- upvalues: ResolveItemsPerRowModule (upval), LayoutValueSetModule (upval), Computed2 (copy), value (copy)
			return ResolveItemsPerRowModule(LayoutValueSetModule, Computed2(p2), value)
		end)
	end
	return {
		getContainerWidth = Computed1,
		getDesignSpaceContainerWidth = Computed2,
		getItemsPerRow = GetItemsPerRow,
		getItemCountsForAllCategories = SignalsModule.createComputed(function(p2)
			-- upvalues: GetItemsPerRow (copy)
			local t = {}
			
			for i, value in GetItemsPerRow do
				t[i] = value(p2)
			end
			return t
		end),
		getIsContainerMeasured = Computed
	}
end