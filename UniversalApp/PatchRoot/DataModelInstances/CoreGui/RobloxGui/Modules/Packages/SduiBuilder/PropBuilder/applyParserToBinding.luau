local _ = script:FindFirstAncestor("SduiBuilder").Parent

return function(Callback, Callback1)
	return function(p1, p2, p3, p4, p5, p6)
		-- upvalues: Callback (copy), Callback1 (copy), Callback1 (copy)
		local CallbackResult, CallbackResult2 = Callback(p1, p2, p3, p4, p5, p6, Callback1)
		
		if p1 == "binding_path" then
			return function(p7)
				-- upvalues: CallbackResult (copy), Callback1 (upval)
				local CallbackResultResult = CallbackResult(p7)
				
				return if CallbackResultResult.data == nil then CallbackResultResult else {
					data = Callback1(CallbackResultResult.data),
					status = CallbackResultResult.status
				}
			end, CallbackResult2
		else
			return CallbackResult, CallbackResult2
		end
	end
end