-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Dev = _G.__DEV__
local _ = require(script.Parent.Parent.Parent.ES7Types)

return function(p1, Callback: (any, any, any, any) -> (), p2)
	-- upvalues: Dev (copy)
	if Dev then
		if typeof(p1) ~= "table" then
			error(string.format("Array.forEach called on %s", (typeof(p1))))
		end
		if typeof(Callback) ~= "function" then
			error("callback is not a function")
		end
	end
	local CountP0 = #p1
	local Index = 1
	while Index <= CountP0 do
		local v1 = p1[Index]
		
		if p2 == nil then
			Callback(v1, Index, p1)
		else
			Callback(p2, v1, Index, p1)
		end
		if #p1 < CountP0 then
			CountP0 = #p1
		end
		Index += 1
	end
end