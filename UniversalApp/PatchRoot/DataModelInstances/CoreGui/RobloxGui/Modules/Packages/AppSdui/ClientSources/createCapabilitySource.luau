local SduiCapabilityFlagsModule = require(script:FindFirstAncestor("AppSdui").Parent.SduiBuilder.SduiCapabilityFlags)

return function()
	-- upvalues: SduiCapabilityFlagsModule (copy)
	return table.freeze({
		kind = "client",
		read = function(Entry, _)
			-- upvalues: SduiCapabilityFlagsModule (upval)
			return if #Entry < 2 then nil else SduiCapabilityFlagsModule()[Entry[2]] == true
		end
	})
end