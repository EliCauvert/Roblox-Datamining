-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local SignalsModule = require(Parent.Signals)
local DisplayModule = require(Parent.Display)
local CollectionItemSize = require(CollectionViews.CollectionViewTypes).CollectionItemSize

return function(p1, Callback1, Callback)
	-- upvalues: DisplayModule (copy), SignalsModule (copy), CollectionItemSize (copy)
	local GetPlatformScaleFunction = DisplayModule.GetDisplayStore(false).getPlatformScale
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: Callback (copy)
		return Callback(p2) > 0
	end)
	local Computed1 = SignalsModule.createComputed(function(p2)
		-- upvalues: Callback (copy), p1 (copy), Callback1 (copy)
		local CallbackResult: number = Callback(p2)
		
		return if CallbackResult > 0 then CallbackResult else p1.getContainerWidth(p2) * Callback1(p2)
	end)
	local Computed2 = SignalsModule.createComputed(function(p2)
		-- upvalues: Computed1 (copy), GetPlatformScaleFunction (copy)
		return Computed1(p2) / GetPlatformScaleFunction(p2)
	end)
	local GetItemsPerRow = {}
	
	for _, Value in {
		CollectionItemSize.XSmall,
		CollectionItemSize.Small,
		CollectionItemSize.Medium,
		CollectionItemSize.Large,
		CollectionItemSize.XLarge
	} do
		local GetItemsPerRowEntry = p1.getItemsPerRow[Value]
		GetItemsPerRow[Value] = SignalsModule.createComputed(function(p2): number
			-- upvalues: GetItemsPerRowEntry (copy), Callback1 (copy)
			return (math.max(1, (math.floor(GetItemsPerRowEntry(p2) * Callback1(p2) + 0.000001))))
		end)
	end
	return {
		getContainerWidth = Computed1,
		getDesignSpaceContainerWidth = Computed2,
		getItemsPerRow = GetItemsPerRow,
		getNumItemsForAllCategories = SignalsModule.createComputed(function(p2)
			-- upvalues: GetItemsPerRow (copy)
			local T = {}
			
			for i, Value in GetItemsPerRow do
				T[i] = Value(p2)
			end
			return T
		end),
		getIsContainerMeasured = Computed
	}
end