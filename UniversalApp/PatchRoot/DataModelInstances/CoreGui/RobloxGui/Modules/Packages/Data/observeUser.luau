local SignalsModule = require(script:FindFirstAncestor("Data").Parent.Signals)

return function(p1, Callback)
	-- upvalues: SignalsModule (copy)
	local v1 = nil
	local v2 = nil
	
	local function _()
		-- upvalues: v2 (ref)
		local Callback: () -> () = v2
		v2 = nil
		
		if Callback then
			Callback()
		end
	end
	
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), v1 (ref), v2 (ref), Callback (copy)
		local UserIdResult = p1.userId(p2)
		local UserIdResult1 = if p1.signInState(p2) == "signedIn" then UserIdResult else nil
		
		if UserIdResult1 == v1 then return end
		v1 = UserIdResult1
		local Callback1: () -> () = v2
		v2 = nil
		
		if Callback1 then
			Callback1()
		end
		if UserIdResult1 ~= nil then
			v2 = Callback(UserIdResult1)
		end
	end)
	
	return function()
		-- upvalues: Effect (copy), v1 (ref), v2 (ref)
		Effect()
		v1 = nil
		local Callback: () -> () = v2
		v2 = nil
		
		if Callback then
			Callback()
		end
	end
end