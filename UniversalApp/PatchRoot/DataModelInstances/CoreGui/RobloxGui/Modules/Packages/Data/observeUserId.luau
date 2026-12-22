local SignalsModule = require(script:FindFirstAncestor("Data").Parent.Signals)

return function(p1, Callback)
	-- upvalues: SignalsModule (copy)
	local UserIdResult = p1.userId(false)
	
	return SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), UserIdResult (ref), Callback (copy)
		local UserIdResult1 = p1.userId(p2)
		
		if UserIdResult1 ~= UserIdResult then
			UserIdResult = UserIdResult1
			Callback(UserIdResult1)
			
			return
		end
	end)
end