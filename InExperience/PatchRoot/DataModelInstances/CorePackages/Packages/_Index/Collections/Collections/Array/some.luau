-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script.Parent.Parent.Parent.ES7Types)

return function(List, Callback, p1): boolean
	if typeof(List) ~= "table" then
		error(string.format("Array.some called on %s", (typeof(List))))
	end
	if typeof(Callback) ~= "function" then
		error("callback is not a function")
	end
	for i, Value in List do
		if p1 == nil then
			if Value ~= nil and Callback(Value, i, List) then
				return true
			end
		elseif Value ~= nil and Callback(p1, Value, i, List) then
			return true
		end
	end
	return false
end