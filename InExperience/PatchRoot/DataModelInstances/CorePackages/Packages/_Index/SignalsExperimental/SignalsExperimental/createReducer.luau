-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local CreateComputedFunction = require(script.Parent.Parent.Signals).createComputed

return function(Callback1, Callback)
	-- upvalues: CreateComputedFunction (copy)
	local Flag = false
	local v1 = nil
	
	local function ensureInitialized() --[[ Line: 12 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag (ref), v1 (ref), Callback (copy)
		if not Flag then
			Flag = true
			v1 = if typeof(Callback) == "function" then Callback() else Callback
		end
	end
	
	return CreateComputedFunction(function(p1)
		-- upvalues: Flag (ref), v1 (ref), Callback (copy), Callback1 (copy), ensureInitialized (copy)
		ensureInitialized()
		v1 = Callback1(p1, v1)
		
		return v1
	end)
end