-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Dev = _G.__DEV__
local _ = require(script.Parent.Parent.Parent.ES7Types)

return function(p1, Callback, p2)
	-- upvalues: Dev (copy)
	if Dev then
		if typeof(p1) ~= "table" then
			error(string.format("Array.filter called on %s", (typeof(p1))))
		end
		if typeof(Callback) ~= "function" then
			error("callback is not a function")
		end
	end
	local CountP0 = #p1
	local T = {}
	local Index = 1
	
	if p2 == nil then
		for i = 1, CountP0 do
			local v1 = p1[i]
			
			if v1 ~= nil and Callback(v1, i, p1) then
				T[Index] = v1
				Index += 1
			end
		end
		return T
	else
		for i1 = 1, CountP0 do
			local v2 = p1[i1]
			
			if v2 ~= nil and Callback(p2, v2, i1, p1) then
				T[Index] = v2
				Index += 1
			end
		end
		return T
	end
end