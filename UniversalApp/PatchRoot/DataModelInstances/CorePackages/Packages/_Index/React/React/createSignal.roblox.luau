-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local function createSignal()
	local T = {}
	local Tbl = {}
	local Flag = false
	
	return function(Callback)
		-- upvalues: Flag (ref), T (copy), Tbl (copy)
		assert(typeof(Callback) == "function", "Can only subscribe to signals with a function.")
		local Data = { disconnected = false, callback = Callback }
		
		if Flag and not T[Callback] then
			Tbl[Callback] = Data
		end
		T[Callback] = Data
		
		return function()
			-- upvalues: Data (copy), T (upval), Callback (copy), Tbl (upval)
			assert(not Data.disconnected, "Listeners can only be disconnected once.")
			Data.disconnected = true
			T[Callback] = nil
			Tbl[Callback] = nil
		end
	end, function(...)
		-- upvalues: Flag (ref), T (copy), Tbl (copy)
		Flag = true
		
		for i, Value in T do
			if not Value.disconnected and not Tbl[i] then
				i(...)
			end
		end
		Flag = false
		table.clear(Tbl)
	end
end

local function fireConnections(List, ...)
	for i, Value in List do
		if not Value.disconnected then
			i(...)
		end
	end
	return nil
end

local function createReentrantSafeSignal()
	-- upvalues: fireConnections (copy)
	local T = {}
	local Tbl = {}
	local Count = 0
	
	return function(Callback)
		-- upvalues: Count (ref), T (copy), Tbl (copy)
		assert(typeof(Callback) == "function", "Can only subscribe to signals with a function.")
		local Data = { disconnected = false, callback = Callback }
		
		if Count > 0 and T[Callback] == nil then
			Tbl[Callback] = Data
		else
			T[Callback] = Data
		end
		return function()
			-- upvalues: Data (copy), T (upval), Callback (copy), Tbl (upval)
			assert(not Data.disconnected, "Listeners can only be disconnected once.")
			Data.disconnected = true
			
			if T[Callback] == Data then
				T[Callback] = nil
			end
			if Tbl[Callback] == Data then
				Tbl[Callback] = nil
			end
		end
	end, function(...)
		-- upvalues: Count (ref), fireConnections (upval), T (copy), Tbl (copy)
		Count += 1
		local Success, Result = pcall(fireConnections, T, ...)
		Count -= 1
		
		if Count == 0 and next(Tbl) ~= nil then
			for i, Value in Tbl do
				T[i] = Value
			end
			table.clear(Tbl)
		end
		if not Success then
			error(Result, 0)
		end
	end
end

return if require(script.Parent.Parent.Shared).ReactFeatureFlags.enableReentrantSafeSignals then createReentrantSafeSignal else createSignal