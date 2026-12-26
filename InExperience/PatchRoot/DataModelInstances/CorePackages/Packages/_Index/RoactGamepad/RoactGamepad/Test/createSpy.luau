-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

return function(Callback)
	local Config = { callCount = 0, valuesLength = 0, values = {} }
	
	function Config.value(...)
		-- upvalues: Config (copy), Callback (copy)
		Config.callCount += 1
		Config.values = { ... }
		Config.valuesLength = select("#", ...)
		
		if Callback == nil then return end
		return Callback(...)
	end
	
	function Config:assertCalledWith(...)
		-- upvalues: Config (copy)
		local Selected = select("#", ...)
		
		if Config.valuesLength ~= Selected then
			error(("Expected %d arguments, but was called with %d arguments"):format(Config.valuesLength, Selected), 2)
		end
		for i = 1, Selected do
			local Selected1 = select(i, ...)
			assert(Config.values[i] == Selected1, "value differs; got " .. tostring(Config.values[i]) .. ", expected " .. tostring(Selected1))
		end
	end
	
	function Config:captureValues(...)
		-- upvalues: Config (copy)
		local Selected = select("#", ...)
		local T = {}
		assert(Config.valuesLength == Selected, "length of expected values differs from stored values")
		
		for i = 1, Selected do
			T[select(i, ...)] = Config.values[i]
		end
		return T
	end
	
	setmetatable(Config, {
		__index = function(_, p1)
			error(("%q is not a valid member of spy"):format(p1))
		end
	})
	
	return Config
end