-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local TransientUIOverlay = script:FindFirstAncestor("TransientUIOverlay")
local SignalsModule = require(TransientUIOverlay.Parent.Signals)
local _ = require(TransientUIOverlay.Types)

return function()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(nil)
	local Signal4, Signal2_3 = SignalsModule.createSignal(0)
	
	local function setTimer(DelayedThread) --[[ Line: 25 | Recovered 5 calls inlined by the compiler ]]
		-- upvalues: Signal2_2 (copy)
		Signal2_2(DelayedThread)
	end
	
	local function cancelTimer() --[[ Line: 29 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Signal3 (copy), Signal2_2 (copy), setTimer (copy)
		local SignalResult = Signal3(false)
		
		if SignalResult then
			task.cancel(SignalResult)
			setTimer(nil)
		end
	end
	
	return {
		currentSnackbar = Signal,
		currentDialog = Signal1,
		dialogPresentationId = Signal4,
		displaySnackbar = function(p1, Delay)
			-- upvalues: Signal3 (copy), Signal2_2 (copy), Signal2 (copy), setTimer (copy), cancelTimer (copy)
			cancelTimer()
			Signal2(p1)
			setTimer(task.delay(Delay, function()
				-- upvalues: Signal2_2 (upval), Signal2 (upval), setTimer (upval)
				setTimer(nil)
				Signal2(nil)
			end))
		end,
		displayDialog = function(p1)
			-- upvalues: Signal2_3 (copy), Signal4 (copy), Signal2_1 (copy)
			Signal2_3(Signal4(false) + 1)
			Signal2_1(p1)
		end,
		clearSnackbar = function()
			-- upvalues: Signal3 (copy), Signal2_2 (copy), Signal2 (copy), setTimer (copy), cancelTimer (copy)
			cancelTimer()
			Signal2(nil)
		end,
		clearDialog = function()
			-- upvalues: Signal2_1 (copy)
			Signal2_1(nil)
		end
	}
end