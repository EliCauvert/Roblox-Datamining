local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local SignalsModule = require(Parent.Signals)
local FFlagAXInventorySearchTTI = require(Parent.AvatarExperienceFlags).FFlagAXInventorySearchTTI

return function(Callback)
	-- upvalues: SignalsModule (copy), FFlagAXInventorySearchTTI (copy)
	local Signal, Signal2 = SignalsModule.createSignal("")
	
	return {
		getQuery = Signal,
		getIsSearchActive = SignalsModule.createComputed(function(p1): boolean
			-- upvalues: Signal (copy)
			return Signal(p1) ~= ""
		end),
		setQuery = function(p1)
			-- upvalues: Callback (copy), Signal (copy), FFlagAXInventorySearchTTI (upval), Signal2 (copy)
			if Callback and p1 ~= Signal(false) then
				Callback(if FFlagAXInventorySearchTTI then p1 else nil)
			end
			Signal2(p1)
		end,
		clearQuery = function()
			-- upvalues: Callback (copy), Signal (copy), FFlagAXInventorySearchTTI (upval), Signal2 (copy)
			if Callback and Signal(false) ~= "" then
				Callback(if FFlagAXInventorySearchTTI then "" else nil)
			end
			Signal2("")
		end
	}
end