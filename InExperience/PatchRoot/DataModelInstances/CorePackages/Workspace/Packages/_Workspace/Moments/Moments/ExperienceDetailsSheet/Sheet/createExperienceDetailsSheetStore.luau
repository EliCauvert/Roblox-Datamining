-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local SignalsModule = require(script:FindFirstAncestor("Moments").Parent.Signals)
local _ = require(script.Parent.Parent.Types)
local CreateSignalFunction = SignalsModule.createSignal

return function()
	-- upvalues: CreateSignalFunction (copy)
	local Signal, Signal2 = CreateSignalFunction(false)
	local Signal1, Signal2_1 = CreateSignalFunction(nil)
	
	return {
		getIsOpen = Signal,
		getContext = Signal1,
		open = function(p1)
			-- upvalues: Signal2_1 (copy), Signal2 (copy)
			Signal2_1(p1)
			Signal2(true)
		end,
		close = function()
			-- upvalues: Signal2 (copy)
			Signal2(false)
		end
	}
end