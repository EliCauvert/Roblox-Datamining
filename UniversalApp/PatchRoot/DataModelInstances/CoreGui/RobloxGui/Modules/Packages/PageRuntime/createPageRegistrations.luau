local SignalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(nil)
	local Signal4, Signal2_3 = SignalsModule.createSignal(nil)
	
	return {
		getSticky = Signal,
		getRefresh = Signal1,
		getTopInset = SignalsModule.createComputed(function(p1)
			-- upvalues: Signal4 (copy)
			local SignalResult = Signal4(p1)
			
			return if SignalResult then SignalResult.height else 0
		end),
		registerSticky = function(p1)
			-- upvalues: Signal2 (copy), Signal (copy)
			Signal2(p1)
			
			return function()
				-- upvalues: Signal (upval), p1 (copy), Signal2 (upval)
				if Signal(false) == p1 then
					Signal2(nil)
				end
			end
		end,
		registerRefresh = function(Handler)
			-- upvalues: Signal2_1 (copy), Signal1 (copy)
			local config = { handler = Handler }
			Signal2_1(config)
			
			return function()
				-- upvalues: Signal1 (upval), config (copy), Signal2_1 (upval)
				if Signal1(false) == config then
					Signal2_1(nil)
				end
			end
		end,
		getScrollTracker = Signal3,
		registerScrollTracker = function(Start)
			-- upvalues: Signal2_2 (copy), Signal3 (copy)
			local config = { start = Start }
			Signal2_2(config)
			
			return function()
				-- upvalues: Signal3 (upval), config (copy), Signal2_2 (upval)
				if Signal3(false) == config then
					Signal2_2(nil)
				end
			end
		end,
		registerTopInset = function(Height)
			-- upvalues: Signal2_3 (copy), Signal4 (copy)
			local config = { height = Height }
			Signal2_3(config)
			
			return function()
				-- upvalues: Signal4 (upval), config (copy), Signal2_3 (upval)
				if Signal4(false) == config then
					Signal2_3(nil)
				end
			end
		end
	}
end