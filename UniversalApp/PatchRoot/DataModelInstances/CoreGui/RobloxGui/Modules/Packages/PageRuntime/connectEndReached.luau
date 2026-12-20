local SignalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Signals)

return function(p1, p2)
	-- upvalues: SignalsModule (copy)
	local Effect = SignalsModule.createEffect(function(p3)
		-- upvalues: p1 (copy)
		if p1.getIsRegisteredEndReached(p3) then
			local EndReachedRegistration = p1.getEndReachedRegistration(false)
			
			if EndReachedRegistration ~= nil then
				EndReachedRegistration.onEndReached()
			end
		end
	end)
	local Effect1 = SignalsModule.createEffect(function(p3)
		-- upvalues: p1 (copy), p2 (copy)
		if p1.getIsEndReached(p3) then
			local OnEndReachedFunction: () -> () = p2.onEndReached
			
			if OnEndReachedFunction ~= nil then
				OnEndReachedFunction()
			end
		end
	end)
	
	return function()
		-- upvalues: Effect (copy), Effect1 (copy)
		Effect()
		Effect1()
	end
end