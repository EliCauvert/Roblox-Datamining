-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CreateSignalFunction = require(script:FindFirstAncestor("ExpChat").Parent.Signals).createSignal

return function()
	-- upvalues: CreateSignalFunction (copy)
	local Signal, Signal2 = CreateSignalFunction(nil)
	local Signal1, Signal2_1 = CreateSignalFunction(nil)
	
	return {
		getOpenMessageId = Signal,
		getComponentId = Signal1,
		toggleDropdown = function(p1)
			-- upvalues: Signal2 (copy)
			Signal2(function(p2)
				-- upvalues: p1 (copy)
				return if p2 == p1 then nil else p1
			end)
		end,
		setComponentId = Signal2_1
	}
end