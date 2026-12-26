-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Module = {}

function Module.new(DefaultConfig)
	-- upvalues: Module (copy)
	local Data = { defaultConfig = DefaultConfig, defaultConfigKeys = {} }
	
	for i in pairs(DefaultConfig) do
		table.insert(Data.defaultConfigKeys, i)
	end
	Data._currentConfig = setmetatable({}, {
		__index = function(_, p1)
			-- upvalues: Data (copy)
			error(("Invalid global configuration key %q. Valid configuration keys are: %s"):format(tostring(p1), table.concat(Data.defaultConfigKeys, ", ")), 3)
		end
	})
	
	function Data.set(...)
		-- upvalues: Module (upval), Data (copy)
		return Module.set(Data, ...)
	end
	
	function Data.get(...)
		-- upvalues: Module (upval), Data (copy)
		return Module.get(Data, ...)
	end
	
	function Data.scoped(...)
		-- upvalues: Module (upval), Data (copy)
		return Module.scoped(Data, ...)
	end
	
	Data.set(DefaultConfig)
	
	return Data
end

function Module.set(p1, List)
	local List1 = {}
	local List2 = {}
	
	for i, Value in pairs(List) do
		if p1.defaultConfig[i] == nil then
			table.insert(List1, i)
		elseif typeof(Value) == "boolean" then
			p1._currentConfig[i] = Value
		else
			table.insert(List2, tostring(i) .. " (type " .. typeof(Value) .. ")")
		end
	end
	if next(List1) ~= nil then
		error(("Invalid global configuration keys %s. Valid configuration keys are: %s"):format(table.concat(List1, ", "), table.concat(p1.defaultConfigKeys, ", ")), 3)
	end
	if next(List2) ~= nil then
		error(("Invalid global configuration types for keys %s. All configuration values must be boolean."):format(table.concat(List2, ", ")), 3)
	end
end

function Module.get(p2)
	return p2._currentConfig
end

return Module