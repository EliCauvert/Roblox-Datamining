local Components = script:FindFirstAncestor("Components")
local _ = Components.Parent.Parent
local _ = Components.FilterPillCarousel

return table.freeze({
	debugName = "GameFilters.FilterPillCarousel",
	dataVersion = function(Callback)
		return function(p1)
			-- upvalues: Callback (copy)
			return Callback(p1).dataVersion
		end
	end
})