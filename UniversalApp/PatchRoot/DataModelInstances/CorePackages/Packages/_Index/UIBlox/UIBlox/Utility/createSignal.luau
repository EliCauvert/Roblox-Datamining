-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

return function()
	local T = {}
	local T1 = {}
	local Flag = false
	
	return {
		subscribe = function(_, Callback)
			-- upvalues: Flag (ref), T (copy), T1 (copy)
			assert(typeof(Callback) == "function", "Can only subscribe to signals with a function.")
			local Data = { disconnected = false, callback = Callback }
			
			if Flag and not T[Callback] then
				T1[Callback] = Data
			end
			T[Callback] = Data
			
			return function()
				-- upvalues: Data (copy), T (upval), Callback (copy), T1 (upval)
				assert(not Data.disconnected, "Listeners can only be disconnected once.")
				Data.disconnected = true
				T[Callback] = nil
				T1[Callback] = nil
			end
		end,
		fire = function(_, ...)
			-- upvalues: Flag (ref), T (copy), T1 (copy)
			Flag = true
			
			for i, Value in pairs(T) do
				if not Value.disconnected and not T1[i] then
					i(...)
				end
			end
			Flag = false
			
			for i, _ in pairs(T1) do
				T1[i] = nil
			end
		end
	}
end