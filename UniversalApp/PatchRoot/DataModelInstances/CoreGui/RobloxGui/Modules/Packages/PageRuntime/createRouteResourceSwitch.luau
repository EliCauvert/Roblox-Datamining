local _ = script:FindFirstAncestor("PageRuntime").Parent

return function(p1)
	local v1 = nil
	local v2 = nil
	local ResourceForResult = nil
	local Flag = false
	
	return function(p2)
		-- upvalues: p1 (copy), Flag (ref), v1 (ref), ResourceForResult (ref), v2 (ref)
		local RouteParametersResult = p1.routeParameters(p2)
		
		if Flag and RouteParametersResult == v1 then
			return ResourceForResult
		end
		local KeyOfResult = p1.keyOf(RouteParametersResult)
		
		if not Flag or KeyOfResult ~= v2 then
			ResourceForResult = p1.resourceFor(RouteParametersResult)
			Flag = true
			v2 = KeyOfResult
		end
		v1 = RouteParametersResult
		
		return ResourceForResult
	end
end