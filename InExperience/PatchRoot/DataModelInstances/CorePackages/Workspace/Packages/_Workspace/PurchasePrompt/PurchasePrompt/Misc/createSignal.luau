-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local function addToMap(Tbl, Callback, p1) --[[ Line: 16 | Recovered 1 call inlined by the compiler ]]
	local Copy = table.clone(Tbl)
	Copy[Callback] = p1
	
	return Copy
end

local function removeFromMap(List, Callback) --[[ Line: 26 | Recovered 1 call inlined by the compiler ]]
	local T = {}
	
	for i, Value in pairs(List) do
		if i ~= Callback then
			T[i] = Value
		end
	end
	return T
end

return function()
	-- upvalues: addToMap (copy), removeFromMap (copy)
	local T = {}
	
	return {
		subscribe = function(_, Callback)
			-- upvalues: T (ref), addToMap (upval), removeFromMap (upval)
			assert(typeof(Callback) == "function", "Can only subscribe to signals with a function.")
			local Data = { disconnected = false, callback = Callback }
			T = addToMap(T, Callback, Data)
			
			return function()
				-- upvalues: Data (copy), T (upval), Callback (copy), removeFromMap (upval)
				assert(not Data.disconnected, "Listeners can only be disconnected once.")
				Data.disconnected = true
				T = removeFromMap(T, Callback)
			end
		end,
		fire = function(_, ...)
			-- upvalues: T (ref)
			for i, Value in pairs(T) do
				if not Value.disconnected then
					i(...)
				end
			end
		end
	}
end