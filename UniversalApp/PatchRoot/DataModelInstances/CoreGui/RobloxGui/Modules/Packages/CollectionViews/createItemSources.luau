local _ = script:FindFirstAncestor("CollectionViews").Parent
local CreateItemViewModelsModule = require(script.Parent.createItemViewModels)

return function(p1, p2)
	-- upvalues: CreateItemViewModelsModule (copy)
	local config = { index = 0, ref = function() end }
	local config1 = {
		count = 0,
		at = function(_)
			-- upvalues: config (copy)
			return config
		end
	}
	local Frozen = table.freeze({})
	local Inputs = p2.inputs
	
	return if Inputs == nil then {
		itemViewModels = function()
			-- upvalues: Frozen (copy)
			return Frozen
		end,
		itemRecords = function(p3)
			-- upvalues: p2 (copy)
			return (p2.items(p3))
		end
	} else {
		itemViewModels = CreateItemViewModelsModule(p1, {
			items = p2.items,
			isEager = p2.isEager,
			identity = p2.identity,
			definition = p2.definition,
			inputs = Inputs,
			window = p2.window,
			bound = p2.bound
		}),
		itemRecords = function()
			-- upvalues: config1 (copy)
			return config1
		end
	}
end