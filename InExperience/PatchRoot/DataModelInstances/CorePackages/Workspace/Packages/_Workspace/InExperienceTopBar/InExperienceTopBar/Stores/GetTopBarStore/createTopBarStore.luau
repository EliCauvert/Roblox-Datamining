-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local StarterGui = game:GetService("StarterGui")
local CreateSignalFunction = require(script:FindFirstAncestor("InExperienceTopBar").Parent.Signals).createSignal

return function()
	-- upvalues: CreateSignalFunction (copy), StarterGui (copy)
	local Signal, Signal2 = CreateSignalFunction(true)
	StarterGui:RegisterSetCore("TopbarEnabled", function(Enabled: boolean)
		-- upvalues: Signal2 (copy)
		if type(Enabled) == "boolean" then
			Signal2(Enabled)
		else
			error("SetCore TopbarEnabled argument must be a boolean", 2)
		end
	end)
	StarterGui:RegisterGetCore("TopbarEnabled", function()
		-- upvalues: Signal (copy)
		return Signal(false)
	end)
	
	return { getTopBarCoreGuiEnabled = Signal }
end