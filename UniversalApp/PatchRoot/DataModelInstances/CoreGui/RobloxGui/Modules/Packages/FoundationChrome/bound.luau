local _ = script:FindFirstAncestor("FoundationChrome").Parent

return function(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end