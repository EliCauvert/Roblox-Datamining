local AffixedEdgeModule = require(script:FindFirstAncestor("Foundation").Enums.AffixedEdge)
local config = {
	[AffixedEdgeModule.Top] = "top",
	[AffixedEdgeModule.Bottom] = "bottom",
	[AffixedEdgeModule.Start] = "left",
	[AffixedEdgeModule.End] = "right"
}
local NOINSETS = require(script.Parent.spatialSpec).NO_INSETS

return function()
	-- upvalues: NOINSETS (copy), config (copy)
	local t = {}
	local Frozen = NOINSETS
	local t1 = {}
	
	local function notifyAffixed()
		-- upvalues: t (copy), config (upval), Frozen (ref), t1 (copy)
		local config1 = { top = 0, bottom = 0, left = 0, right = 0 }
		
		for _, value in t do
			local Entry = config[value.edge]
			config1[Entry] += value.size
		end
		if config1.top ~= Frozen.top or config1.bottom ~= Frozen.bottom or config1.left ~= Frozen.left or config1.right ~= Frozen.right then
			Frozen = table.freeze(config1)
		end
		for i in t1 do
			i(Frozen)
		end
	end
	
	return {
		setAffixed = function(Key, Edge, Size, p1)
			-- upvalues: t (copy), notifyAffixed (copy)
			local Order = if p1 == nil then 0 else p1
			local Entry = t[Key]
			
			if Entry == nil or Entry.edge ~= Edge or Entry.size ~= Size or Entry.order ~= Order then
				t[Key] = { edge = Edge, size = Size, order = Order }
				notifyAffixed()
				
				return
			end
		end,
		removeAffixed = function(Key)
			-- upvalues: t (copy), notifyAffixed (copy)
			if t[Key] ~= nil then
				t[Key] = nil
				notifyAffixed()
			end
		end,
		getAffixedInsets = function()
			-- upvalues: Frozen (ref)
			return Frozen
		end,
		getAffixedOffset = function(Edge, Order, p1): number
			-- upvalues: t (copy)
			local NewSize = 0
			
			for i, value in t do
				if value.edge == Edge and i ~= p1 and (value.order < Order or value.order == Order and i < p1) then
					NewSize += value.size
				end
			end
			return NewSize
		end,
		subscribeAffixed = function(Key)
			-- upvalues: t1 (copy)
			t1[Key] = true
			
			return function()
				-- upvalues: t1 (upval), Key (copy)
				t1[Key] = nil
			end
		end
	}
end