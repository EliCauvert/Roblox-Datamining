local _ = script:FindFirstAncestor("FoundationChrome").Parent

return function(List1)
	local List2 = {}
	local v1 = nil
	
	for _, value in List1 do
		if value.kind ~= "custom" then
			v1 = nil
			table.insert(List2, { app = value.id })
			continue
		end
		local List = v1 or {}
		
		if v1 == nil then
			v1 = List
			table.insert(List2, { custom = List })
		end
		table.insert(List, value)
	end
	return List2
end