-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function()
	local T = {}
	local Methods = {
		Connect = function(_, p1)
			-- upvalues: T (copy)
			local Flags = { Connected = true }
			T[Flags] = p1
			
			function Flags.Disconnect()
				-- upvalues: Flags (copy), T (upval)
				Flags.Connected = false
				T[Flags] = nil
			end
			
			return Flags
		end
	}
	Methods.connect = Methods.Connect
	
	function Methods:Fire(...)
		-- upvalues: T (copy)
		local T1 = {}
		
		for i, Value in T do
			T1[i] = Value
		end
		for i1, Value1 in T1 do
			if i1.Connected then
				Value1(...)
			end
		end
	end
	
	function Methods:getListenerCount(): number
		-- upvalues: T (copy)
		local Count = 0
		
		for _ in T do
			Count += 1
		end
		return Count
	end
	
	return Methods
end