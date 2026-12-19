local _ = script:FindFirstAncestor("AppChrome").Parent

return function(p1, p2)
	local GetResult = if p2 then p1.get(p2.name) else nil
	
	return if GetResult then GetResult.options.chrome else nil
end