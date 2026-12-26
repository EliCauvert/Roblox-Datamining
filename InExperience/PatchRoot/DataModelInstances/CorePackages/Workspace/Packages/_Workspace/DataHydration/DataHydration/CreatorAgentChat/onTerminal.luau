-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local CreateEffectFunction = require(script:FindFirstAncestor("DataHydration").Parent.Signals).createEffect
local _ = require(script.Parent.types)
local T = {}

return function(Callback, Callback1: (any) -> (), Callback2: (any, any) -> ())
	-- upvalues: T (copy), CreateEffectFunction (copy)
	local T1 = {}
	local Flag = false
	local Flag1 = false
	
	local function cleanupEffect() --[[ Line: 34 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: Flag1 (ref), T (upval), T1 (copy)
		if Flag1 then return end
		Flag1 = true
		local Entry: () -> () = T[T1]
		T[T1] = nil
		
		if Entry ~= nil then
			Entry()
		end
	end
	
	local function settle(p1) --[[ Line: 46 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag (ref), Flag1 (ref), T (upval), T1 (copy), Callback1 (copy), Callback2 (copy), cleanupEffect (copy)
		if Flag then return end
		Flag = true
		cleanupEffect()
		if p1.status == "succeeded" and Callback1 then
			Callback1(p1.result)
			
			return
		end
		if p1.status == "failed" and Callback2 then
			Callback2(p1.error or "request failed", p1.errorCode)
		end
	end
	
	local CallbackResult = Callback(false)
	
	if CallbackResult.status == "pending" then
		local Effect: () -> () = CreateEffectFunction(function(p1)
			-- upvalues: Callback (copy), Flag (ref), Flag1 (ref), T (upval), T1 (copy), Callback1 (copy), Callback2 (copy), cleanupEffect (copy)
			local CallbackResult = Callback(p1)
			
			if CallbackResult.status == "pending" then return end
			if Flag then return end
			Flag = true
			cleanupEffect()
			if CallbackResult.status == "succeeded" and Callback1 then
				Callback1(CallbackResult.result)
				
				return
			end
			if CallbackResult.status == "failed" and Callback2 then
				Callback2(CallbackResult.error or "request failed", CallbackResult.errorCode)
			end
		end)
		
		if Flag1 then
			Effect()
		else
			T[T1] = Effect
		end
	else
		settle(CallbackResult)
	end
end