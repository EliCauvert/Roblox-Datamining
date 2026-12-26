-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("BugReporting").Parent
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)

return function()
	-- upvalues: SignalsModule (copy), SignalsReactModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Count = 0
	
	return {
		open = function()
			-- upvalues: Count (ref), Signal2_1 (copy), Signal2 (copy)
			Count += 1
			Signal2_1(nil)
			Signal2(Count)
		end,
		close = function()
			-- upvalues: Signal2 (copy)
			Signal2(nil)
		end,
		showResult = function(p1)
			-- upvalues: Signal2_1 (copy)
			Signal2_1(if p1 then "succeeded" else "failed")
		end,
		dismissResult = function()
			-- upvalues: Signal2_1 (copy)
			Signal2_1(nil)
		end,
		getReportId = Signal,
		useReportId = function()
			-- upvalues: SignalsReactModule (upval), Signal (copy)
			return SignalsReactModule.useSignalState(Signal)
		end,
		getResult = Signal1,
		useResult = function()
			-- upvalues: SignalsReactModule (upval), Signal1 (copy)
			return (SignalsReactModule.useSignalState(Signal1))
		end,
		reset = function()
			-- upvalues: Signal2 (copy), Signal2_1 (copy)
			Signal2(nil)
			Signal2_1(nil)
		end
	}
end