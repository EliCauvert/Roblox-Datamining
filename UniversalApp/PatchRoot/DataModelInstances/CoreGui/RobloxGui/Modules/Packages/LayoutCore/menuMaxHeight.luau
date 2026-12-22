local GetRuntimeHostFunction = require(script:FindFirstAncestor("LayoutCore").Parent.Host.RuntimeHost).getRuntimeHost

return function(Callback, p1)
	-- upvalues: GetRuntimeHostFunction (copy)
	local P0 = p1 or GetRuntimeHostFunction().getDisplayStore()
	
	return if typeof(Callback) == "number" then function(p2): number
		-- upvalues: P0 (copy), Callback (copy)
		return (math.max(0, P0.getViewportSize(p2).Y - Callback))
	end else function(p2): number
		-- upvalues: P0 (copy), Callback (copy)
		return (math.max(0, P0.getViewportSize(p2).Y - Callback(p2)))
	end
end