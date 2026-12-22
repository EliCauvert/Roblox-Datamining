local SignalsModule = require(script:FindFirstAncestor("AdaptivityDev").Parent.Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy)
	local Frozen = table.freeze({
		none = {
			left = 0,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		},
		notch = {
			left = 0,
			top = 47,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		},
		notchLandscape = {
			left = 47,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		}
	})
	local Signal, Signal2 = SignalsModule.createSignal(Frozen.none)
	
	return table.freeze({
		presets = Frozen,
		get = Signal,
		set = function(p1)
			-- upvalues: Signal2 (copy)
			Signal2(p1)
		end,
		reset = function()
			-- upvalues: Signal2 (copy), Frozen (copy)
			Signal2(Frozen.none)
		end,
		create = function()
			-- upvalues: Signal (copy)
			return Signal, function() end
		end
	})
end