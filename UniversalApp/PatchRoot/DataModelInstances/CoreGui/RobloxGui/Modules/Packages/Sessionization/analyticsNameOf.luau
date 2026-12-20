local _ = script:FindFirstAncestor("Sessionization").Parent

return function(p1, p2, p3)
	local v1 = p1[p2]
	
	if v1 == nil then
		return p2
	else
		local ByParameter = v1.byParameter
		local v2 = if ByParameter == nil or p3 == nil then nil else p3[ByParameter.parameter]
		local Identity = if ByParameter == nil or type(v2) ~= "string" then nil else ByParameter.identities[v2]
		
		return if Identity == nil then v1.name else Identity.name
	end
end