-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Dev = _G.__DEV__
local _ = require(script.Parent.Parent.Parent.ES7Types)

return function(p1, Callback, p2)
	-- upvalues: Dev (copy)
	if Dev then
		if typeof(p1) ~= "table" then
			error(string.format("Array.map called on %s", (typeof(p1))))
		end
		if typeof(Callback) ~= "function" then
			error("callback is not a function")
		end
	end
	local CountP0 = #p1
	local T = {}
	local Index = 1
	while Index <= CountP0 do
		local v1 = p1[Index]
		
		if v1 ~= nil then
			T[Index] = if p2 == nil then Callback(v1, Index, p1) else Callback(p2, v1, Index, p1)
		end
		Index += 1
	end
	return T
end