local IsInsideFunction = require(script:FindFirstAncestor("Tooltip").Parent.AppFocus.Selection).isInside

return {
	api = function(p1, _)
		-- upvalues: IsInsideFunction (copy)
		return {
			register = function(p2, Toggle)
				-- upvalues: p1 (copy)
				local config = { toggle = Toggle }
				p1.entriesMap.set(p2, config)
				
				return function()
					-- upvalues: p1 (upval), p2 (copy), config (copy)
					if p1.getEntries(false)[p2] == config then
						p1.entriesMap.set(p2, nil)
					end
				end
			end,
			toggle = function(p2, p3): boolean
				-- upvalues: p1 (copy), IsInsideFunction (upval)
				local v1 = nil
				local Ancestor = nil
				
				for i, value in p1.getEntries(false) do
					if IsInsideFunction(p2, i) and (Ancestor == nil or i:IsDescendantOf(Ancestor)) then
						v1 = value
						Ancestor = i
					end
				end
				if v1 == nil then
					return false
				else
					v1.toggle(p3)
					
					return true
				end
			end
		}
	end
}