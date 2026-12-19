local _ = script.Parent.Parent
local TooltipModule = require(script.Parent.Components.Tooltip)

return function(p1, p2)
	-- upvalues: TooltipModule (copy)
	local LazyChild, LazyChild2 = p1.createLazyChild(TooltipModule.definition, p2)
	local v1 = nil
	
	return LazyChild, function(p3, p4)
		-- upvalues: v1 (ref), LazyChild2 (copy), LazyChild (copy)
		if p3 == "unmount" then
			local Callback: () -> () = v1
			v1 = nil
			
			if Callback ~= nil then
				Callback()
			end
			return
		else
			if v1 == nil then
				v1 = LazyChild2()
			end
			local LazyChildResult = LazyChild(false)
			
			if LazyChildResult ~= nil then
				if p3 == "hover" then
					LazyChildResult.onHover()
					
					return
				end
				LazyChildResult.onToggle(p4)
			end
		end
	end
end