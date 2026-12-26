-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local TModule = require(script.Parent.Parent.Parent.Parent.t)
local Config = { minimumItemsPerRow = 2, minimumItemWidth = 160 }

local function getItemMetrics(p1, p2, p3) --[[ Line: 24 | Recovered 1 call inlined by the compiler ]]
	local Largest = math.max(p3.minimumItemsPerRow, (math.floor((p1 + p2) / (p3.minimumItemWidth + p2))))
	
	return {
		itemsPerRow = Largest,
		itemWidth = math.floor((p1 - (Largest - 1) * p2) / Largest)
	}
end

local StrictInterfaceResult = TModule.strictInterface({
	minimumItemsPerRow = TModule.intersection(TModule.integer, TModule.numberMin(1)),
	minimumItemWidth = TModule.numberMin(0)
})
local TupleResult = TModule.tuple(TModule.numberMin(0), TModule.number)
local Module = {
	makeCustomMetricsGetter = function(p1)
		-- upvalues: StrictInterfaceResult (copy), TupleResult (copy), getItemMetrics (copy)
		assert(StrictInterfaceResult(p1))
		
		return function(p2, p3)
			-- upvalues: TupleResult (upval), p1 (copy), getItemMetrics (upval)
			assert(TupleResult(p2, p3))
			
			return getItemMetrics(p2, p3, p1)
		end
	end
}
Module.getLargeMetrics = Module.makeCustomMetricsGetter({ minimumItemsPerRow = 1, minimumItemWidth = 332 })
Module.getMediumMetrics = Module.makeCustomMetricsGetter(Config)

function Module.getSmallMetrics(p1, p2)
	-- upvalues: Module (copy)
	local NewItemsPerRow = Module.getMediumMetrics(p1, p2).itemsPerRow + 1
	
	return {
		itemsPerRow = NewItemsPerRow,
		itemWidth = math.floor((p1 - (NewItemsPerRow - 1) * p2) / NewItemsPerRow)
	}
end

function Module.getMetricsForFixedColumns(p1, Scale, ItemsPerRow: number)
	return {
		itemsPerRow = ItemsPerRow,
		itemWidth = math.floor((p1 - (ItemsPerRow - 1) * Scale) / ItemsPerRow)
	}
end

return Module