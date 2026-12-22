local _ = script:FindFirstAncestor("ServerConfiguredEvents").Parent

return function(List)
	local t = {}
	
	for _, value in List do
		for i, value1 in value do
			t[i] = value1
		end
	end
	return t
end