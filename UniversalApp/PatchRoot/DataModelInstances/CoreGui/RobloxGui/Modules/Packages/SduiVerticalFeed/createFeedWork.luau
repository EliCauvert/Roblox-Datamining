local _ = script:FindFirstAncestor("SduiVerticalFeed").Parent
local Frozen = table.freeze({})

return function(p1, Name, Callback, ViewModel)
	-- upvalues: Frozen (copy)
	return p1.createOptionalChild({ name = Name, viewModel = ViewModel }, function(p2)
		-- upvalues: Callback (copy), Frozen (upval)
		return if Callback(p2) then Frozen else nil
	end)
end