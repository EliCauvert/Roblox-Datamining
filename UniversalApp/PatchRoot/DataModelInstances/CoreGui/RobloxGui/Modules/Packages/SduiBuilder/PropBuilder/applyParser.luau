local _ = script:FindFirstAncestor("SduiBuilder")

return function(Callback, p1)
	return function(p2, p3, p4, p5, p6, p7)
		-- upvalues: Callback (copy), p1 (copy)
		local CallbackResult, CallbackResult2 = Callback(p2, p3, p4, p5, p6, p7, p1)
		
		return CallbackResult, CallbackResult2
	end
end