-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SignalsModule = require(script:FindFirstAncestor("ExpChat").Parent.Signals)

return function(Callback, Callback1)
	-- upvalues: SignalsModule (copy)
	local Flag = false
	
	return SignalsModule.createEffect(function(p1)
		-- upvalues: Flag (ref), Callback (copy), Callback1 (copy)
		if not Flag and Callback(p1) then
			Flag = true
			Callback1()
		end
	end)
end