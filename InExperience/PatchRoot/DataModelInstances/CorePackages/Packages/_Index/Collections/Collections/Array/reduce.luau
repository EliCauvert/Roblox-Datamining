-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Dev = _G.__DEV__
local _ = require(script.Parent.Parent.Parent.ES7Types)

return function(Entry, Callback, p1)
	-- upvalues: Dev (copy)
	if Dev then
		if typeof(Entry) ~= "table" then
			error(string.format("Array.reduce called on %s", (typeof(Entry))))
		end
		if typeof(Callback) ~= "function" then
			error("callback is not a function")
		end
	end
	local CountEntry = #Entry
	local A = 1
	local v1 = nil
	
	if p1 == nil then
		A = 2
		
		if CountEntry == 0 then
			error("reduce of empty array with no initial value")
		end
		v1 = Entry[1]
	else
		v1 = p1
	end
	for i = A, CountEntry do
		v1 = Callback(v1, Entry[i], i, Entry)
	end
	return v1
end