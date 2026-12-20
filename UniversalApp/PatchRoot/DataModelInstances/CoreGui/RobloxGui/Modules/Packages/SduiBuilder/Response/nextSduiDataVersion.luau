local SduiBuilderDataVersion = require(script:FindFirstAncestor("SduiBuilder").Parent.Host.hostScoped)("SduiBuilder.dataVersion", function(_)
	local Count = 0
	
	return {
		next = function(): number
			-- upvalues: Count (ref)
			Count += 1
			
			return Count
		end,
		dispose = function() end
	}
end)

return function()
	-- upvalues: SduiBuilderDataVersion (copy)
	return SduiBuilderDataVersion.get().next()
end