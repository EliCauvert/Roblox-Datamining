-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Parent.Parent.FocusNavigation)

return function(...)
	local List = { ... }
	
	return {
		onDescendantFocusChanged = function(p1)
			-- upvalues: List (copy)
			for _, Value in List do
				if Value.onDescendantFocusChanged then
					Value.onDescendantFocusChanged(p1)
				end
			end
		end,
		getTargets = function()
			-- upvalues: List (copy)
			local List1 = {}
			
			for _, Value in List do
				for _, Value1 in Value.getTargets() do
					table.insert(List1, Value1)
				end
			end
			return List1
		end
	}
end