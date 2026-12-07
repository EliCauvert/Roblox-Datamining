local _ = require(script.Parent.TypingTypes)

return function(p1, p2, Callback)
	local v1 = nil
	
	return function(List)
		-- upvalues: v1 (ref), Callback (copy), p1 (copy), p2 (copy)
		local v2 = v1
		local t = {}
		
		for _, value in List do
			local CallbackResult, CallbackResult2 = Callback(value)
			t[CallbackResult] = true
			
			if v2 ~= nil and not v2[CallbackResult] then
				p1.releaseTyper(p2, CallbackResult2)
			end
		end
		v1 = t
	end
end