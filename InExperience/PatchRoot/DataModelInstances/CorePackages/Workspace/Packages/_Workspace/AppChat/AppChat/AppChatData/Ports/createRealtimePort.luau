-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(Callback)
	local v1 = nil
	
	local function getReceiver() --[[ Line: 17 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: v1 (ref), Callback (copy)
		local v2 = v1
		
		if v2 == nil then
			local CallbackResult = Callback()
			v1 = CallbackResult
			
			return CallbackResult
		else
			return v2
		end
	end
	
	return {
		observe = function(p1, p2)
			-- upvalues: v1 (ref), Callback (copy), getReceiver (copy)
			local Receiver = getReceiver()
			local ObserveEventResult = Receiver:observeEvent(p1, p2)
			
			return function()
				-- upvalues: ObserveEventResult (copy)
				ObserveEventResult:disconnect()
			end
		end
	}
end