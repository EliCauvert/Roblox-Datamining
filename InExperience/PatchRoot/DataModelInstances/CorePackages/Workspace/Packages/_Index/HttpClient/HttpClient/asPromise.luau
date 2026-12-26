-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Parent = script:FindFirstAncestor("HttpClient").Parent
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local _ = require(script.Parent.types)
local Effects = {}

return function(p1)
	-- upvalues: PromiseModule (copy), Effects (copy), SignalsModule (copy)
	local T = {}
	
	return PromiseModule.new(function(Callback1, Callback2, Callback: (any) -> ())
		-- upvalues: Effects (upval), T (copy), p1 (copy), SignalsModule (upval)
		local Flag = false
		local Flag1 = false
		
		local function cleanupEffect() --[[ Line: 22 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Flag1 (ref), Effects (upval), T (upval), p1 (upval)
			if Flag1 then return end
			Flag1 = true
			local Effect: () -> () = Effects[T]
			Effects[T] = nil
			
			if Effect ~= nil then
				Effect()
			end
			p1.dispose()
		end
		
		local function settle(StateResult)
			-- upvalues: Flag (ref), Flag1 (ref), Effects (upval), T (upval), p1 (upval), Callback1 (copy), Callback2 (copy), cleanupEffect (copy)
			if Flag then return end
			Flag = true
			cleanupEffect()
			if StateResult.status == "succeeded" then
				Callback1(StateResult.result)
			else
				Callback2({
					responseCode = StateResult.errorCode,
					errorMessage = StateResult.error,
					response = StateResult.response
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
			end
		end)
		
		if Flag1 then
			Effect()
		else
			Effects[T] = Effect
		end
		Callback(function()
			-- upvalues: Flag (ref), Flag1 (ref), Effects (upval), T (upval), p1 (upval)
			if Flag then return end
			Flag = true
			
			if Flag1 then return end
			Flag1 = true
			local Effect: () -> () = Effects[T]
			Effects[T] = nil
			
			if Effect ~= nil then
				Effect()
			end
			p1.dispose()
		end)
	end)
end