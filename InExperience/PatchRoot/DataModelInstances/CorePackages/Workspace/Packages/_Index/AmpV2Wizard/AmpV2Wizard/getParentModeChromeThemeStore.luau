-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SignalsModule = require(script:FindFirstAncestor("AmpV2Wizard").Parent.Signals)

return SignalsModule.createComputed(function()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(false)
	
	return { getIsActive = Signal, setIsActive = Signal2 }
end)