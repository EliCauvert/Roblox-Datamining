local SignalsModule = require(script:FindFirstAncestor("AppShell").Parent.Signals)

return function(Callback)
	-- upvalues: SignalsModule (copy)
	local v1 = nil
	
	local function _()
		-- upvalues: v1 (ref)
		local Callback: () -> () = v1
		v1 = nil
		
		if Callback ~= nil then
			Callback()
		end
	end
	
	local Effect = SignalsModule.createEffect(function(p1)
		-- upvalues: v1 (ref), Callback (copy)
		local Callback1: () -> () = v1
		v1 = nil
		
		if Callback1 ~= nil then
			Callback1()
		end
		v1 = Callback(p1)
	end)
	
	return function()
		-- upvalues: Effect (copy), v1 (ref)
		Effect()
		local Callback: () -> () = v1
		v1 = nil
		
		if Callback ~= nil then
			Callback()
		end
	end
end