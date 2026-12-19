local SignalsModule = require(script:FindFirstAncestor("Pulse").Parent.Signals)
local CreatePulseModule = require(script.Parent.createPulse)

return function(Callback)
	-- upvalues: CreatePulseModule (copy), SignalsModule (copy)
	local PulseModule = CreatePulseModule()
	local Count = 0
	local Effect = nil
	
	return table.freeze({
		subscribe = function(p1)
			-- upvalues: PulseModule (copy), Count (ref), Effect (ref), SignalsModule (upval), Callback (copy)
			local SubscribeResult = PulseModule.pulse.subscribe(p1)
			Count += 1
			
			if Effect == nil then
				local Flag = false
				Effect = SignalsModule.createEffect(function(p2)
					-- upvalues: Callback (upval), Flag (ref), PulseModule (upval)
					Callback(p2)
					
					if Flag then
						PulseModule.emit()
					end
					Flag = true
				end)
			end
			local Flag1 = false
			
			return function()
				-- upvalues: Flag1 (ref), SubscribeResult (copy), Count (upval), Effect (upval)
				if Flag1 then return end
				Flag1 = true
				SubscribeResult()
				Count -= 1
				
				if Count == 0 and Effect ~= nil then
					local Callback: () -> () = Effect
					Effect = nil
					Callback()
				end
			end
		end
	})
end