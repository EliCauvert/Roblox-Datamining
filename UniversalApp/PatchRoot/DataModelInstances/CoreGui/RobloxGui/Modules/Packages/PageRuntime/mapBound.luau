local _ = script:FindFirstAncestor("PageRuntime").Parent

return function(Callback, Callback1)
	local v1 = nil
	local v2 = nil
	
	return function(p1)
		-- upvalues: Callback (copy), v1 (ref), v2 (ref), Callback1 (copy)
		local CallbackResult = Callback(p1)
		
		if CallbackResult ~= v1 then
			v1 = CallbackResult
			v2 = if CallbackResult then function(p2)
				-- upvalues: Callback1 (upval), CallbackResult (copy)
				return Callback1(CallbackResult(p2), p2)
			end else nil
		end
		return v2
	end
end