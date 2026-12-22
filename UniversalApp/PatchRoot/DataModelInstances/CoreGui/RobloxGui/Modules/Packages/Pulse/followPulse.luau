local SignalsModule = require(script:FindFirstAncestor("Pulse").Parent.Signals)

return function(Callback)
	-- upvalues: SignalsModule (copy)
	return table.freeze({
		subscribe = function(Callback1)
			-- upvalues: SignalsModule (upval), Callback (copy)
			local v1 = nil
			local SubscribeResult = nil
			local Flag = false
			local Effect = SignalsModule.createEffect(function(p1)
				-- upvalues: Callback (upval), Flag (ref), v1 (ref), SubscribeResult (ref), Callback1 (copy)
				local CallbackResult = Callback(p1)
				
				if Flag and CallbackResult == v1 then return end
				if SubscribeResult ~= nil then
					SubscribeResult()
					SubscribeResult = nil
				end
				v1 = CallbackResult
				
				if CallbackResult ~= nil then
					SubscribeResult = CallbackResult.subscribe(Callback1)
				end
				if Flag then
					Callback1()
				end
				Flag = true
			end)
			
			return function()
				-- upvalues: Effect (copy), SubscribeResult (ref)
				Effect()
				
				if SubscribeResult ~= nil then
					SubscribeResult()
					SubscribeResult = nil
				end
			end
		end
	})
end