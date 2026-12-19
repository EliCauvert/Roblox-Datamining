local SduiBuilderDefaultActionHandler = require(script:FindFirstAncestor("SduiBuilder").Parent.Host.hostScoped)("SduiBuilder.defaultActionHandler", function(_)
	local v1 = nil
	
	return {
		get = function()
			-- upvalues: v1 (ref)
			return v1
		end,
		set = function(p1)
			-- upvalues: v1 (ref)
			v1 = p1
		end,
		dispose = function()
			-- upvalues: v1 (ref)
			v1 = nil
		end
	}
end)

return function()
	-- upvalues: SduiBuilderDefaultActionHandler (copy)
	return SduiBuilderDefaultActionHandler.get()
end