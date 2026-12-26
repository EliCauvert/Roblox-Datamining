-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function(p1, p2, Callback)
	local Module = {}
	Module.__index = Module
	
	function Module.__tostring(p3)
		-- upvalues: p1 (copy)
		return getmetatable(p1).__tostring(p3)
	end
	
	local T = {}
	
	function Module.new(...)
		-- upvalues: Callback (copy), Module (copy)
		local T = {}
		Callback(T, ...)
		
		return (setmetatable(T, Module))
	end
	
	if typeof((getmetatable(p1))) == "table" and getmetatable(p1).__call then
		function T:__call(...)
			-- upvalues: Module (copy)
			return Module.new(...)
		end
	end
	T.__index = p1
	
	function T.__tostring(p3)
		-- upvalues: Module (copy), p2 (copy), p1 (copy)
		if p3 == Module then
			return (tostring(p2))
		else
			return getmetatable(p1).__tostring(p3)
		end
	end
	
	setmetatable(Module, T)
	
	return Module
end