-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.Types)

return function(List, Callback)
	local List1 = {}
	
	for i, Value in List do
		if Callback(Value, i) then
			table.insert(List1, Value)
		end
	end
	return List1
end