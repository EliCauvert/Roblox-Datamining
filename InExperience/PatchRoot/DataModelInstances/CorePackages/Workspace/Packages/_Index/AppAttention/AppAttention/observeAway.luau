-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local SignalsModule = require(script:FindFirstAncestor("AppAttention").Parent.Signals)

return function(Callback, p1)
	-- upvalues: SignalsModule (copy)
	local CallbackResult = Callback(false)
	
	return SignalsModule.createEffect(function(p2)
		-- upvalues: Callback (copy), CallbackResult (ref), p1 (copy)
		local CallbackResult1 = Callback(p2)
		
		if CallbackResult1 == CallbackResult then return end
		CallbackResult = CallbackResult1
		
		if CallbackResult1 then
			p1.onLeave()
		else
			p1.onReturn()
		end
	end)
end