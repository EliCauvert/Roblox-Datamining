-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script.Parent.Parent.Types)

return function(p1)
	if type(p1) ~= "table" then
		return nil, nil
	end
	local Key, Value = next(p1)
	
	if type(Key) == "string" and Value ~= nil and next(p1, Key) == nil then
		return Key, Value
	else
		return nil, nil
	end
end