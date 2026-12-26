-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

return function(p1)
	local T = {}
	local Tbl = {}
	local v1 = p1
	local Flag = false
	
	return {
		subscribe = function(_, Callback)
			-- upvalues: Flag (ref), T (copy), Tbl (copy)
			local Data = { unsubscribed = false, callback = Callback }
			
			if Flag and not T[Callback] then
				Tbl[Callback] = Data
			else
				T[Callback] = Data
			end
			return {
				unsubscribe = function(_)
					-- upvalues: Data (copy), T (upval), Callback (copy), Tbl (upval)
					Data.unsubscribed = true
					T[Callback] = nil
					Tbl[Callback] = nil
				end
			}
		end,
		getValue = function(_)
			-- upvalues: v1 (ref)
			return v1
		end
	}, function(p2)
		-- upvalues: v1 (ref), Flag (ref), T (copy), Tbl (copy)
		v1 = p2
		Flag = true
		
		for i, Value in T do
			if not Value.unsubscribed and not Tbl[i] then
				i(p2)
			end
		end
		Flag = false
		
		for i, Value1 in Tbl do
			T[i] = Value1
		end
		table.clear(Tbl)
	end
end