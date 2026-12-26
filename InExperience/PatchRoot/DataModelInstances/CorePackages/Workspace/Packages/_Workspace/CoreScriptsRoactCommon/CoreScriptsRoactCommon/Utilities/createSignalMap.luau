-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("CoreScriptsRoactCommon").Parent
local SignalsModule = require(Parent.Signals)
local CryoModule = require(Parent.Cryo)

return function(List)
	-- upvalues: SignalsModule (copy), CryoModule (copy)
	local T = {}
	local Count = 0
	
	if List then
		for i, Value in pairs(List) do
			T[i] = Value
			Count += 1
		end
	end
	local Signal, Signal2 = SignalsModule.createSignal(T)
	local Signal1, Signal2_1 = SignalsModule.createSignal(Count)
	
	return {
		getData = function(p1, p2)
			-- upvalues: Signal (copy)
			return Signal(p2)[p1]
		end,
		setData = function(p1, p2, p3)
			-- upvalues: Signal (copy), CryoModule (upval), Signal2_1 (copy), Signal1 (copy), Signal2 (copy)
			local SignalResult = Signal(p3)
			local SignalResultEntry = SignalResult[p1]
			local JoinResult = CryoModule.Dictionary.join(SignalResult, { [p1] = p2 })
			
			if not SignalResultEntry then
				Signal2_1(Signal1(p3) + 1)
			end
			Signal2(JoinResult)
		end,
		removeData = function(p1, p2)
			-- upvalues: Signal (copy), CryoModule (upval), Signal2_1 (copy), Signal1 (copy), Signal2 (copy)
			local SignalResult = Signal(p2)
			
			if SignalResult[p1] then
				local JoinResult = CryoModule.Dictionary.join(SignalResult, { [p1] = CryoModule.None })
				Signal2_1(Signal1(p2) - 1)
				Signal2(JoinResult)
			end
		end,
		getCount = Signal1,
		iterateData = function(Callback, p1)
			-- upvalues: SignalsModule (upval), Signal (copy)
			return SignalsModule.createEffect(function()
				-- upvalues: Signal (upval), p1 (copy), Callback (copy)
				for i, Value in pairs((Signal(p1))) do
					Callback(i, Value)
				end
			end)
		end,
		getAllData = SignalsModule.createComputed(function(p2)
			-- upvalues: Signal (copy)
			return Signal(p2)
		end)
	}
end