-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local SignalsModule = require(Parent.Signals)
local CryoModule = require(Parent.Cryo)
local CreateSignalFunction = SignalsModule.createSignal
local CreateComputedFunction = SignalsModule.createComputed

return function()
	-- upvalues: CreateSignalFunction (copy), CreateComputedFunction (copy), CryoModule (copy)
	local Signal, Signal2 = CreateSignalFunction({})
	local T = {}
	
	return {
		getItems = Signal,
		getIsModerated = function(Value)
			-- upvalues: T (copy), CreateComputedFunction (upval), Signal (copy)
			if T[Value] == nil then
				T[Value] = CreateComputedFunction(function(p1): boolean
					-- upvalues: Signal (upval), Value (copy)
					return table.find(Signal(p1), Value) ~= nil
				end)
			end
			return T[Value]
		end,
		markReported = function(Value)
			-- upvalues: Signal (copy), Signal2 (copy), CryoModule (upval)
			local SignalResult = Signal(false)
			
			if not table.find(SignalResult, Value) then
				Signal2((CryoModule.List.join(SignalResult, { Value })))
			end
		end,
		addModeratedItems = function(List)
			-- upvalues: Signal (copy), Signal2 (copy), CryoModule (upval)
			local SignalResult = Signal(false)
			local List1 = {}
			
			for _, Value in List do
				if not table.find(SignalResult, Value) then
					table.insert(List1, Value)
				end
			end
			if #List1 > 0 then
				Signal2((CryoModule.List.join(SignalResult, List1)))
			end
		end
	}
end