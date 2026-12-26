-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SignalsModule = require(script:FindFirstAncestor("BuildExperience").Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(0)
	
	return {
		getRefreshTick = Signal,
		bumpRefreshTick = function()
			-- upvalues: Signal2 (copy)
			Signal2(function(A: number): number
				return A + 1
			end)
		end
	}
end