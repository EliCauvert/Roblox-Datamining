local Parent = script:FindFirstAncestor("HttpClient").Parent
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local HttpClientInFlightEffects = require(Parent.Host.HostScope).declare("HttpClient.inFlightEffects", function()
	return {}
end)

return function(p1)
	-- upvalues: PromiseModule (copy), HttpClientInFlightEffects (copy), SignalsModule (copy)
	return PromiseModule.new(function(Callback1, Callback2, Callback: (any) -> ())
		-- upvalues: HttpClientInFlightEffects (upval), p1 (copy), SignalsModule (upval)
		local Flag = false
		local Flag1 = false
		local v1 = nil
		
		local function _()
			-- upvalues: Flag1 (ref), v1 (ref), HttpClientInFlightEffects (upval), p1 (upval)
			if Flag1 then return end
			Flag1 = true
			local Callback: () -> () = v1
			v1 = nil
			
			if Callback ~= nil then
				HttpClientInFlightEffects.get()[Callback] = nil
				Callback()
			end
			p1.dispose()
		end
		
		local function settle(StateResult)
			-- upvalues: Flag (ref), Flag1 (ref), v1 (ref), HttpClientInFlightEffects (upval), p1 (upval), Callback1 (copy), Callback2 (copy)
			if Flag then return end
			Flag = true
			
			if not Flag1 then
				Flag1 = true
				local Callback: () -> () = v1
				v1 = nil
				
				if Callback ~= nil then
					HttpClientInFlightEffects.get()[Callback] = nil
					Callback()
				end
				p1.dispose()
			end
			if StateResult.status == "succeeded" then
				Callback1(StateResult.result)
				
				return
			else
				Callback2({
					responseCode = StateResult.errorCode,
					errorMessage = StateResult.error,
					response = StateResult.response,
					httpError = StateResult.httpError
				})
			end
		end
		
		local StateResult = p1.state(false)
		
		if StateResult.status ~= "pending" then
			settle(StateResult)
			
			return
		end
		local Effect: () -> () = SignalsModule.createEffect(function(p2)
			-- upvalues: p1 (upval), settle (copy)
			local StateResult = p1.state(p2)
			
			if StateResult.status ~= "pending" then
				settle(StateResult)
				
				return
			end
		end)
		
		if Flag1 then
			Effect()
		else
			HttpClientInFlightEffects.get()[Effect] = true
			v1 = Effect
		end
		Callback(function()
			-- upvalues: Flag (ref), Flag1 (ref), v1 (ref), HttpClientInFlightEffects (upval), p1 (upval)
			if Flag then return end
			Flag = true
			
			if Flag1 then return end
			Flag1 = true
			local Callback: () -> () = v1
			v1 = nil
			
			if Callback ~= nil then
				HttpClientInFlightEffects.get()[Callback] = nil
				Callback()
			end
			p1.dispose()
		end)
	end)
end