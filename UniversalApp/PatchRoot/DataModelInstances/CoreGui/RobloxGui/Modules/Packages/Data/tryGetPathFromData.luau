local _ = script:FindFirstAncestor("Data").Parent

return function(p1, p2, p3)
	if p1 == nil or p2 == nil then
		return false, nil
	end
	local v1 = p1
	
	for i = p3 or 1, #p2 do
		if type(v1) ~= "table" then
			return false, nil
		end
		v1 = v1[p2[i]]
	end
	return v1 ~= nil, v1
end